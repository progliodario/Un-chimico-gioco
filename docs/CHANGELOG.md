## 2026-12-27 — Corrette interazioni NPC e doppia gestione della tastiera

- Allineato il ramo di interazione negli interni al filtro spaziale già usato dall'HUD: un NPC di un altro luogo non può aprire un dialogo solo perché risulta il nodo più vicino.
- Rimosso l'override ridondante `_unhandled_key_input()`: Godot 4.4 propaga i tasti non gestiti a quel callback prima di `_unhandled_input()`; gestendo `E` in entrambi i punti la stessa pressione poteva produrre due interazioni. E e Space restano nell'azione `interact` gestita da un unico callback. [Ordine dei callback documentato da Godot 4.4](https://docs.godotengine.org/en/4.4/classes/class_node.html#class-node-private-method-unhandled-key-input).
- Aggiunta regressione per l'NPC fuori ambiente e per un singolo `InputEventKey` reale del flusso Godot: l'ingresso nella camera oscura non deve avanzare anche la sequenza fotografica.
- GitHub Actions [run 674](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52175429495) e [run 675](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52175660228), entrambe completed/success; ultimo commit codice/test `b32ac62ab7a986e09bc8194135318dac66d09238`.
- Riallineati README, contesto, roadmap, checklist e prompt di avvio; ripulito il paragrafo di stato duplicato nel README. La Fase 1 resta aperta: le prove sono headless e non dimostrano rendering, usabilità in finestra o hardware.

## 2026-12-27 — Prompt di continuità verificato per nuove chat

- Aggiunto `docs/AVVIO_NUOVA_CHAT.md`, prompt completo con mandato, autonomia, repository, workflow, documenti canonici, stato verificato, limiti e primo ciclo operativo.
- Allineati README, contesto e roadmap ai commit reali; collegamento esplicito al prompt dalla pagina iniziale.
- GitHub Actions [run 672](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52174019464), completed/success.

## 2026-12-27 — Handoff e stato repository riallineati

- Allineati README, contesto canonico e roadmap agli ultimi commit reali: codice/test `c12b9e8b9c28a2041ba9b79832eb904db5b33ec3` (run 670, completed/success) e documentazione `686e7749ffd6a2b45724b3612dcaeac236c84b67` (run 671, completed/success).
- Registrati esplicitamente gli ultimi controlli NPC e archivio, le evidenze e i limiti ancora aperti della Fase 1.
- Aggiunta la guida `docs/AVVIO_NUOVA_CHAT.md` con prompt operativo completo per riprendere il progetto senza perdere autonomia, scope, workflow e stato delle prove.

