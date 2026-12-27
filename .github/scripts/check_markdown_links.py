#!/usr/bin/env python3
"""Check relative links and image targets in Markdown files without network access."""

from __future__ import annotations

import re
import sys
from pathlib import Path
from urllib.parse import unquote, urlsplit

ROOT = Path(__file__).resolve().parents[2]
LINK_START_PATTERN = re.compile(r"!?\[[^\]]*\]\(")
FENCE_START_PATTERN = re.compile(r"^ {0,3}(\x60{3,}|~{3,})")
FENCE_CLOSE_PATTERN = re.compile(r"^ {0,3}(\x60{3,}|~{3,})[ \t]*$")
INLINE_CODE_PATTERN = re.compile(r"(?<!\x60)\x60+[^\x60\n]*\x60+(?!\x60)")


def markdown_files() -> list[Path]:
    return sorted(path for path in ROOT.rglob("*.md") if ".git" not in path.parts)


def strip_fenced_code(content: str) -> str:
    """Remove fenced blocks while respecting fence character and opening length."""
    kept: list[str] = []
    fence_char = ""
    fence_length = 0
    for line in content.splitlines():
        if not fence_char:
            match = FENCE_START_PATTERN.match(line)
            if match:
                fence = match.group(1)
                fence_char = fence[0]
                fence_length = len(fence)
            else:
                kept.append(line)
            continue

        closing = FENCE_CLOSE_PATTERN.match(line)
        if closing:
            fence = closing.group(1)
            if fence[0] == fence_char and len(fence) >= fence_length:
                fence_char = ""
                fence_length = 0
        # Lines inside a fenced block are deliberately omitted.
    return "\n".join(kept)


def extract_destination(raw: str) -> str:
    raw = raw.strip()
    if raw.startswith("<"):
        closing = raw.find(">")
        if closing > 0:
            return raw[1:closing]
    return raw.split(maxsplit=1)[0] if raw else ""


def markdown_targets(content: str):
    """Yield destinations from inline Markdown links and images."""
    content = strip_fenced_code(content)
    for line in content.splitlines():
        line = INLINE_CODE_PATTERN.sub("", line)
        for start in LINK_START_PATTERN.finditer(line):
            cursor = start.end()
            depth = 1
            escaped = False
            while cursor < len(line) and depth:
                char = line[cursor]
                if escaped:
                    escaped = False
                elif char == "\\":
                    escaped = True
                elif char == "(":
                    depth += 1
                elif char == ")":
                    depth -= 1
                    if depth == 0:
                        yield line[start.end():cursor]
                        break
                cursor += 1


def check_file(path: Path) -> list[str]:
    errors: list[str] = []
    try:
        content = path.read_text(encoding="utf-8")
    except UnicodeDecodeError as exc:
        return [f"{path.relative_to(ROOT)}: invalid UTF-8 ({exc})"]

    for raw in markdown_targets(content):
        target = extract_destination(raw)
        if not target:
            continue
        parsed = urlsplit(target)
        if parsed.scheme or parsed.netloc or not parsed.path:
            continue

        local_path = unquote(parsed.path)
        candidate = (
            ROOT / local_path.lstrip("/")
            if local_path.startswith("/")
            else path.parent / local_path
        )
        resolved = candidate.resolve()
        try:
            resolved.relative_to(ROOT.resolve())
        except ValueError:
            errors.append(
                f"{path.relative_to(ROOT)}: link escapes repository: {target}"
            )
            continue
        if not resolved.exists():
            errors.append(
                f"{path.relative_to(ROOT)}: missing target {target}"
            )
    return errors


def main() -> int:
    files = markdown_files()
    errors = [error for path in files for error in check_file(path)]
    if errors:
        print("Markdown link validation failed:")
        for error in errors:
            print(f" - {error}")
        return 1
    print(f"Markdown link validation passed ({len(files)} files checked).")
    return 0


if __name__ == "__main__":
    sys.exit(main())
