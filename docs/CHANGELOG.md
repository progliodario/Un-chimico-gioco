# Changelog di sviluppo

Questo registro riassume gli incrementi significativi. Per lo stato completo leggere `docs/CONTESTO_PER_NUOVE_CHAT.md`.

## 2026-12-26 — Direzione 2D semi-open-world e continuità del progetto

- Recepite le indicazioni dell'utente: il gioco deve essere un vero 2D top-down esplorabile, non una successione di schermate.
- Sostituita la scena principale con un mondo continuo 3200×2200.
- Aggiunti controller CharacterBody2D, camera con smoothing, collisioni, controlli WASD/frecce e joystick touch.
- Aggiunti hotspot, pulsante contestuale, porte e primi interni nello stesso spazio.
- Aggiunti due NPC con idle procedurale, collisione e dialoghi contestuali.
- Aggiunto autosalvataggio periodico locale.
- Rimossi gli script del vecchio prototipo a schermate.
- Aggiunto workflow GitHub Actions per import, parsing e smoke test headless con Godot 4.4.1; il workflow è stato eseguito con successo.
- Definita la direzione artistica: illustrazione 2D stratificata; il blockout geometrico è provvisorio.
- Aggiornato il contesto canonico per nuove chat e la checklist.
- GitHub Actions ha superato import/parsing e avvio headless per 5 frame con Godot 4.4.1 (commit `b687676`).
- **Ancora da verificare:** gameplay visivo, input touch su hardware ed export Android/Windows.

## 2026-12-26 — Passaggio al mondo 2D top-down continuo

- Sostituita la scena principale a schermate con un mondo Node2D continuo.
- Aggiunti movimento libero CharacterBody2D, camera con smoothing e limiti del mondo.
- Aggiunti controlli WASD/frecce e joystick virtuale touch.
- Disegnata una prima cittadina procedurale con strade, edifici, alberi, acqua e ponti.
- Aggiunte collisioni di base, hotspot e interazione contestuale.
- Aggiunti primi interni raggiungibili dalle porte degli edifici.
- Aggiunto salvataggio periodico locale di posizione e stato.
- Aggiornati README, direzione creativa, mappa, piano tecnico e checklist.
- Aggiunto contesto canonico per nuove chat.
- **Non verificato:** il progetto non è stato eseguito con Godot; parsing, runtime, collisioni e export restano da testare.

## 2026-12-26 — Inizializzazione concept

- Definito il concept originale "La luce latente".
- Definiti tono poetico/realistico, durata 2–4 ore e piattaforme Android/Windows.
- Iniziato il prototipo di interazione fotografica e la documentazione.
