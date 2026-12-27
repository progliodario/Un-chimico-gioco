# Piano tecnico — La luce latente

## Scelte di base

- Motore: Godot 4.x, GDScript; CI attuale Godot 4.4.1.
- Piattaforme: Android prioritaria, Windows supportata.
- Orientamento Android: orizzontale come riferimento.
- Rendering 2D, mondo continuo, Camera2D e CanvasLayer per UI.
- HUD adattivo; breakpoint compatto sotto 760 px, hint sopra i controlli touch. La regressione verifica geometrie su 14 viewport, non la leggibilità visiva.
- Audio attuale: due AudioStreamPlayer e Tween per crossfade tra tre WAV prototipali. Mix e qualità non ancora ascoltati/approvati su hardware.
- Salvataggi locali ConfigFile, schema v1, file temporaneo, backup e validazione; migrazioni future esplicite.
- Branch operativo: main soltanto.

Non aggiornare il motore o aggiungere dipendenze senza un beneficio concreto e verificato. Durante il prototipo stabilizzare Godot 4.4.1; qualunque aggiornamento futuro richiede test di compatibilità e una ragione documentata.

## Architettura attuale

- project.godot: configurazione, scena e input.
- scenes/main.tscn: root Node2D e istanza del mondo.
- scripts/world.gd: concentra mondo, disegno procedurale, collisioni, hotspot, interni, HUD, dialoghi, progressione, archivio e salvataggio.
- scripts/player.gd: CharacterBody2D, movimento, pose, animazione, input lock e Camera2D.
- scripts/virtual_joystick.gd: controllo touch con proprietà del dito, rilascio e recupero focus.
- scripts/npc.gd e scripts/npc_accessory_art.gd: personaggi e dettagli distintivi.
- scripts/world_prop.gd: props ambientali Y-sortable.
- scripts/dialogue_catalog.gd: dialoghi condizionali.
- scripts/photo_archive.gd e scripts/archive_artwork.gd: archivio e miniature.
- scripts/darkroom_art.gd, scripts/river_plate_art.gd, scripts/river_water_art.gd, scripts/cinema_beam_art.gd, scripts/cinema_screen_art.gd: elementi ambientali e fotografici.
- audio/*.wav: tre soundscape prototipali.
- art/*.svg: spritesheet e materiali vettoriali iniziali.
- tests/test_photo_sequence.gd: regressione headless.
- .github/workflows/godot-validation.yml: import/parsing, smoke test e regressione.

**Debito noto:** world.gd è cresciuto e contiene responsabilità diverse. Non dividerlo per estetica. Prima mappare funzioni e dipendenze; estrarre un modulo soltanto quando il confine riduce duplicazione, rischio o costo di test. Non ritardare la vertical slice con un refactor generale.

## Regole tecniche

1. Mantenere una sola simulazione del mondo; interni ed esterni non diventano una sequenza di schermate.
2. Separare stato persistente e presentazione quando si estendono archivio, dialoghi e progressione.
3. Usare identificatori e strutture dati condivise quando evitano condizioni duplicate.
4. Persistere ID, flag, note e posizioni stabili; mai riferimenti ai nodi o dati transitori.
5. Salvare con versione, backup e recupero; testare migrazioni e dati corrotti.
6. Input touch: dito proprietario del joystick, rilascio garantito, reset focus; pulsante azione utilizzabile contemporaneamente.
7. Un'unica fonte di input per azione; non collegare lo stesso tasto a callback che possono produrre due effetti.
8. UI in CanvasLayer, adattiva e indipendente dal sorting del mondo.
9. Collisioni, porte e interazioni devono avere regressioni mirate.
10. Nessuna dipendenza esterna senza motivazione, licenza e compatibilità documentate.
11. Non dichiarare supporto Android/Windows finché export e avvio non sono stati provati.

## Percorso di implementazione

### 1. Stabilità e verità visiva
Correggere difetti riproducibili in input, prossimità, collisioni, transizioni, salvataggi e UI. CI e test headless sono integrativi; la Fase 1 richiede esecuzione grafica e prova manuale.

### 2. Vertical slice
Definire scala, camera, palette, asset, sorting e UI; integrare protagonista, NPC, interno, puzzle, dialogo, riscontro, archivio e soundscape. Verificare in finestra e su viewport mobile.

### 3. Struttura dati e contenuto
Stabilizzare dati per dialoghi, archivio, stati fotografici e scelte. Evitare quest system generico; l'archivio è una memoria diegetica, non una checklist. Le migrazioni salvataggio devono essere esplicite.

### 4. Produzione dei luoghi
Estendere soltanto la pipeline validata; integrare i quattro movimenti e le conseguenze dei tre esiti. Rifattorizzare moduli solo dove il contenuto richiede confini chiari.

### 5. Alpha, QA e release
Playtest, accessibilità, audio, prestazioni, export, installazione, recupero salvataggi, crediti e licenze.

## CI e test

Il workflow usa Godot 4.4.1 e:
1. importa il progetto e analizza gli script;
2. avvia il gioco headless per cinque frame;
3. esegue tests/test_photo_sequence.gd, con regressione di gameplay, input, progressione, salvataggi e geometria HUD.

La run 675 sul commit b32ac62ab7a986e09bc8194135318dac66d09238 ha superato import/parsing, smoke test e regressione, incluse interazione NPC in ambienti diversi e singola pressione E. La run 676 ha verificato il successivo aggiornamento documentale. Queste run non sono prove grafiche o hardware.

Usare test mirati per modifiche isolate e low-risk; eseguire suite completa ai gate, per input/salvataggi/progressione e prima della release. Non lanciare la suite completa a ogni modifica puramente documentale se non necessaria; il workflow repository resta comunque l'evidenza del commit.

## Definition of Done tecnico

- Nessun errore di parsing/import.
- Avvio e test pertinenti superati.
- Casi limite input coperti per la feature.
- Persistenza verificata se cambia la progressione.
- Nessuna regressione nota.
- Documentazione e checklist aggiornate.
- Livello di verifica dichiarato con precisione.
