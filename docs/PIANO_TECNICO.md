# Piano tecnico

## Scelte di base

- Motore: Godot 4.x, GDScript; workflow CI attuale con Godot 4.4.1.
- Piattaforme: Android prioritaria, Windows supportata.
- Orientamento di riferimento Android: orizzontale.
- Rendering: 2D, mondo continuo, Camera2D, CanvasLayer per UI. HUD ridimensionato in base alla larghezza del viewport; breakpoint compatto sotto 760 px, con hint sopra i controlli touch e dialoghi ridotti. La regressione headless verifica le geometrie principali su 14 viewport, incluse le soglie 390/760 px; non sostituisce la verifica visiva.
- Audio ambientale: due AudioStreamPlayer e Tween per crossfade di 1,6 s tra i tre WAV originali; se una transizione viene interrotta, viene riutilizzato il player meno udibile. Verificare ascolto e livelli su hardware prima del gate audio 1.0.
- Salvataggio locale: ConfigFile in `user://world_progress.cfg`, schema v1, scrittura temporanea e copia `user://world_progress.bak`; caricamento con fallback e validazione. Le migrazioni successive devono essere esplicite; schemi futuri non supportati bloccano le scritture per evitare perdita dati.
- Branch operativo: `main` soltanto.

La direzione di prodotto, il perimetro e i gate sono definiti in `DIREZIONE_E_ROADMAP_1_0.md`. Non introdurre tecnologie o sistemi non richiesti dal perimetro.

## Architettura attuale (non ideale per sempre, ma funzionale al prototipo)

- `project.godot`: configurazione, scena e input.
- `scenes/main.tscn`: root Node2D e istanza del mondo.
- `scripts/world.gd`: attualmente concentra mondo, disegno procedurale, facciate dettagliate con primitive, collisioni, hotspot, interni, HUD, dialoghi, progressione, scelta conclusiva dell'archivio, taccuino e salvataggio.
- `scripts/player.gd`: CharacterBody2D, movimento, pose, animazione procedurale, respiro idle, piccolo rimbalzo di camminata, risposta dell'ombra, input lock e Camera2D.
- `scripts/virtual_joystick.gd`: controllo touch con proprietà del dito, rilascio e recupero focus; `_update_direction()` azzera l'input quando il controllo non ha ancora un raggio valido, evitando divisioni per zero durante il layout iniziale. Run 542 verifica il caso limite e il successivo ripristino della direzione normalizzata; il multitouch resta da provare su Android fisico.
- `scripts/npc.gd`: sprite condiviso a regioni, ombra ellittica di contatto e micro-animazioni idle con fasi sfalsate, lievi spostamenti laterali e rotazioni contenute.
- `scripts/npc_accessory_art.gd`: accessori disegnati sopra lo sprite per differenziare visivamente i tre NPC; test headless su identità e fase, non sul rendering.
- `scripts/town_lamp_glow_art.gd`: aloni animati e pulviscolo leggero per quattro lampioni; test headless su inizializzazione e fase.
- `scripts/world_prop.gd`: props ambientali Y-sortable; fase del vento deterministica in base alla posizione per alberi, fioriere, tende e bucato.
- `scripts/photo_archive.gd` e `scripts/archive_artwork.gd`: archivio visuale e miniature originali. L'archivio espone un indicatore a sei tappe calcolato dallo stato narrativo; test headless su progresso parziale e completo. Le schede usano layout verticale sotto 520 px, con test headless della soglia.
- `scripts/dialogue_catalog.gd`: catalogo riutilizzabile dei dialoghi condizionali, comprese le reazioni dei tre NPC alla scelta conclusiva.
- `scripts/darkroom_art.gd`: disegno CanvasItem dell'interno della camera oscura, con pulsazione della luce rossa, riflessi mobili nei bagni, pulviscolo animato e orologio fermo sulle 18:10; il nodo mantiene anche lo stato della traccia fisica del finale. Le regressioni verificano la fase, non il rendering.
- `scripts/river_plate_art.gd`: prop CanvasItem della lastra fotografica sul lungofiume, sincronizzato con `visited.river_reflection_stage`.
- `scripts/river_water_art.gd`: layer CanvasItem con fase animata periodica per increspature e riflessi; il rendering è escluso in headless, mentre la fase è coperta da test.
- `scripts/cinema_beam_art.gd`: layer CanvasItem per il fascio del proiettore, con pulsazione, pulviscolo e bobine in rotazione; fase coperta da regressione, rendering da verificare.
- `scripts/cinema_screen_art.gd`: CanvasItem per il fotogramma proiettato, con stati sincronizzati alla progressione narrativa, banda di scansione, fori di trascinamento e transizione luminosa breve; regressione sulla temporizzazione, non sul rendering.
- `scripts/station_timetable_art.gd`: tabellone della stazione legato a `visited.station_clue`; regressione sullo stato, non sul rendering.
- `scripts/house_receipt_art.gd`: busta e ricevuta legate a `visited.house_memory`; regressione sullo stato, non sul rendering.
- `visited.cinema_reel_stage`: progressione persistente del secondo episodio fotografico, conservata nel dizionario già serializzato.
- `visited.river_reflection_stage`: progressione persistente del terzo episodio, con suggerimenti contestuali e aggiornamento della prop illustrata.
- `visited.archive_ending_choice`: scelta persistente del quarto movimento (condividere, restituire o custodire), con scheda illustrata e blocco della ripetizione.
- `audio/*.wav`: tre loop ambientali originali; `world.gd` seleziona il flusso town/darkroom/cinema in base a `current_room`.
- `art/player_sheet.svg`, `art/npc_sheet.svg`: sprite vettoriali; `player.gd` compone SpriteFrames/AtlasTexture a runtime.
- `tests/test_photo_sequence.gd`: regressione headless.
- `.github/workflows/godot-validation.yml`: import/parsing, smoke test e regressione.

**Debito noto:** `world.gd` è cresciuto e contiene responsabilità diverse. Non dividerlo per estetica: estrarre moduli quando una responsabilità ha confini chiari, riduce duplicazione o consente test più affidabili. Prima mappare funzioni e dipendenze, poi intervenire in piccoli passi.

## Regole tecniche

1. Mantenere un'unica simulazione del mondo; interni e esterni non devono diventare una sequenza di schermate.
2. Separare stato di gioco e presentazione quando si estendono taccuino, dialoghi e progressione.
3. Evitare stringhe di stato fragili e condizioni duplicate; introdurre identificatori e strutture dati solo quando servono a più contenuti.
4. Non salvare riferimenti a nodi o dati transitori; persistere ID, flag, appunti e posizione in forma stabile.
5. Gestire salvataggi corrotti/assenti e prevedere una versione dello schema prima della release.
6. Input touch: un solo dito proprietario per joystick, rilascio sempre garantito, reset su perdita focus; il pulsante azione deve poter essere usato contemporaneamente.
7. UI in CanvasLayer, adattiva, leggibile e separata dal sorting del mondo.
8. Collisioni e interazioni devono essere verificabili con test mirati, senza affidarsi solo alla percezione visiva.
9. Nessuna dipendenza esterna senza motivazione, licenza e compatibilità documentate.
10. Non dichiarare supporto Android/Windows finché export e avvio non sono stati provati.

## Percorso di implementazione

### 1. Stabilità del prototipo
- Audit di `world.gd`, transizioni dentro/fuori, collisioni, input e salvataggi. Prima correzione: uscite degli interni vincolate al vano porta; i dialoghi sono stati estratti in un catalogo, ma `world.gd` mantiene ancora molte responsabilità.
- Individuare bug riproducibili prima di refactor.
- Aggiungere test a ogni regressione.
- Rendere ripetibile il test pulendo o isolando i dati utente.

### 2. Vertical slice
- Definire una micro-area artistica completa.
- Stabilire scala, camera, palette, sprite, sorting e pipeline asset.
- Integrare un personaggio, un interno, un puzzle, un dialogo e una scelta.
- Provare il risultato in finestra grafica e su viewport mobile.

### 3. Sistemi estendibili
- Archivio fotografico e note con dati strutturati.
- Dialoghi e scelte con schema chiaro e conseguenze persistenti.
- Salvataggio con versione, fallback e test di caricamento.
- Opzioni e feedback di interazione.

### 4. Contenuto e produzione
- Espandere i luoghi solo con kit visivo validato.
- Aggiungere puzzle e archi narrativi riutilizzando sistemi già collaudati.
- Audio, animazioni ambientali e ottimizzazione.

### 5. Release
- Export Android e Windows con template e configurazioni documentati.
- Test su dispositivi reali, salvataggio, ripresa, sospensione e risoluzioni.
- Regressione completa, licenze, crediti, build e checklist release.

## CI e test

Il workflow attuale usa Godot 4.4.1, limita i permessi a `contents: read`, annulla le esecuzioni obsolete sullo stesso ref, applica un timeout di 15 minuti e isola `user://` in una directory temporanea CI tramite `XDG_DATA_HOME`. Esegue tre passaggi:
1. import del progetto e parsing script;
2. avvio headless per 5 frame;
3. test headless `tests/test_photo_sequence.gd`, che include regressione gameplay, salvataggi, input e geometria HUD su 14 viewport compatti, landscape e desktop.

Baseline gameplay: GitHub Actions run 452 sul commit `8fd378132642de2460ebb64107a5ab7cf7e58cb0`, completed/success. La revisione della roadmap e dell'handoff è stata nuovamente verificata dalla run 464 sul commit `9632e102622e34321aa3d251ee21a8060bee9900`, completed/success; import/parsing, smoke test e regressione gameplay superati con fixture di salvataggio ripuliti e directory utente CI isolata. La run 473 sul commit `05876a77c460d37e67a297e880fcb40ca8b4b0df` ha verificato anche la matrice geometrica HUD su 14 viewport; il controllo non equivale a osservazione visiva o test hardware. La run 415 sul commit `d9acba8430b373a6ce96a65950b304904d5fac0f` resta l'ultima tranche di nuove animazioni gameplay. La run 421 sul precedente HEAD documentale è completed/success. Le run 406/404 coprono animazioni e archivio; 391 il layout archivio responsive; 383 il conteggio progressi; 278 l'HUD mobile/landscape; 261 la traccia fisica del finale. La CI headless non equivale a test visivo, audio ascoltato, prova su dispositivo o export.

GitHub Actions run 542 sul commit `75210edd6871f9bc8331ef0d9126165ec2ee06d7`, completed/success: import/parsing Godot 4.4.1, smoke test headless e regressione gameplay; aggiunti controlli sul joystick a dimensione zero e sul vettore normalizzato dopo il layout. La prova resta headless e non sostituisce il multitouch reale.

Usare test mirati per modifiche isolate e low-risk; eseguire regressione completa ai gate di fase, per modifiche a input/salvataggi/progressione e prima di release.

## Definition of Done tecnico

- Nessun errore di parsing/import.
- Avvio headless e/o test pertinenti superati.
- Input e stati limite coperti per la feature.
- Persistenza verificata se la feature modifica progressione.
- Nessuna regressione nota in funzionalità già presenti.
- Documentazione e checklist aggiornate.
- Livello di verifica dichiarato con precisione.
