# Contesto canonico per nuove chat — La luce latente

> **Handoff operativo.** Questo file descrive lo stato effettivo conosciuto e le regole per riprendere il lavoro. Per la visione di prodotto e le decisioni di scope leggere anche [Direzione e roadmap 1.0](DIREZIONE_E_ROADMAP_1_0.md).

## Istruzioni operative

L'utente ha chiesto di procedere autonomamente e a lungo: scegliere la soluzione tecnica migliore, implementarla, testarla e continuare senza chiedere approvazioni per ogni dettaglio. Non inventare risultati o prove.

- Repository: https://github.com/progliodario/Un-chimico-gioco
- Branch: `main` soltanto. Non creare branch o PR.
- Motore: Godot 4.x, GDScript; CI attuale Godot 4.4.1.
- Piattaforme: Android prioritaria, Windows supportata.
- Durata obiettivo: 2–4 ore.
- Nome: **La luce latente**.

### Procedura obbligatoria per ogni sessione

1. Controllare branch, HEAD, working tree remoto e CI recenti; non assumere che il commit riportato qui sia ancora l'ultimo.
2. Leggere [Direzione e roadmap 1.0](DIREZIONE_E_ROADMAP_1_0.md) prima di proporre nuovi sistemi o contenuti.
3. Leggere il documento specialistico pertinente.
4. Implementare direttamente su `main`, mantenendo le modifiche piccole e coerenti.
5. Eseguire test mirati; usare CI completa ai gate significativi o quando il rischio lo richiede.
6. Aggiornare changelog, checklist e questo handoff per ogni tranche significativa.
7. Dichiarare sempre separatamente implementazione, test statici/headless, verifica visiva, test su hardware ed export.

## Direzione vincolante

Avventura narrativa 2D top-down leggermente inclinata, in una cittadina italiana di provincia. Una camera oscura sta per chiudere; il protagonista riordina un archivio di negativi, fotografie e appunti, incontrando persone e scoprendo ricordi parziali. La fotografia è pratica e metafora: sviluppare una stampa non significa possedere tutta la verità.

Pilastri:
- mondo compatto e fisicamente continuo, non menu di schermate;
- esplorazione curiosa e interazioni contestuali;
- puzzle fotografici brevi, accessibili e narrativamente motivati;
- persone credibili, cast ristretto, dialoghi naturali;
- poche scelte con conseguenze persistenti e leggibili;
- atmosfera attraverso arte, luce, suono e dettagli;
- qualità e densità sopra la quantità.

Perimetro: 5–6 luoghi principali, 3–5 personaggi ricorrenti, storia completa, durata 2–4 ore. Niente combattimento, crafting esteso, multiplayer, simulazione scientifica complessa o open world enorme. Nessun contenuto protetto della canzone «Un chimico»: opera originale.

**Priorità di prodotto corrente:** consolidare il prototipo e poi realizzare una vertical slice artistica di qualità. Non ampliare la mappa prima di aver fissato scala, stile e qualità della micro-area.

## Stato tecnico rilevato su main

Ultimo HEAD verificato: `1c400d8f2fa78952188c3c584eef34f2facecf4f`. Ultimo run CI verificato: run 165, commit `1c400d8f2fa78952188c3c584eef34f2facecf4f`, completed/success; ultimo incremento gameplay coperto: run 164.

### File attivi

- `project.godot`: progetto Godot e input WASD/frecce.
- `scenes/main.tscn`: root Node2D, script mondo.
- `scripts/world.gd`: mondo continuo 3200×2200, disegno procedurale, collisioni, hotspot, interni, NPC, HUD, dialoghi, sequenza fotografica, taccuino, progressione e ConfigFile.
- `scripts/player.gd`: CharacterBody2D, movimento tastiera/touch, camera, pose direzionali, ciclo camminata, blocco input durante dialoghi.
- `scripts/virtual_joystick.gd`: joystick touch, proprietà del dito, rilascio e reset perdita focus.
- `scripts/npc.gd`: NPC con sprite da foglio vettoriale e idle leggero.
- `scripts/dialogue_catalog.gd`: catalogo dialoghi state-aware per barista, fotografa e Marta.
- `scripts/darkroom_art.gd`: set dressing illustrato del laboratorio fotografico, sincronizzato con `photo_stage`.
- Il vecchio cinema contiene il secondo episodio fotografico: allineamento e proiezione di una bobina, con stato `visited.cinema_reel_stage` e scheda `cinema_reel` nell'archivio.
- Tre soundscape originali in `audio/`: cittadina, camera oscura e proiettore del cinema; `world.gd` seleziona il loop in base al locale.
- Dopo la bobina del cinema, Marta e la fotografa hanno dialoghi contestuali ulteriori; la regressione verifica le due reazioni.
- `scripts/world_prop.gd`: alberi, panchine e lampioni come nodi Y-sortable.
- `scripts/photo_archive.gd`: archivio visuale con schede progressive e appunti.
- `scripts/archive_artwork.gd`: miniature originali disegnate in Godot.
- `art/player_sheet.svg`, `art/npc_sheet.svg`: spritesheet vettoriali originali per personaggi.
- `tests/test_photo_sequence.gd`: test headless integrato.
- `.github/workflows/godot-validation.yml`: import/parsing, smoke test e regressione headless.

### Funzionalità presenti nel codice

- Mondo continuo 3200×2200 con sei punti d'interesse: camera oscura, piazza/bar, stazione, casa, lungofiume, cinema.
- Primi interni e porte; due ponti e collisioni per edifici/acqua/confini.
- 23 props ambientali separati e ordinati in profondità.
- Protagonista con quattro orientamenti e camminata procedurale.
- Joystick virtuale con gestione del dito proprietario, multitouch, rilascio e perdita focus.
- Tre NPC: barista, fotografa e Marta (ex addetta alla biglietteria), con dialoghi multi-battuta e stato persistente.
- Movimento bloccato durante conversazioni.
- Secondo incontro con fotografa: mostrare o tenere la fotografia; stato persistente, appunti differenti e conseguenza testuale nella stazione.
- Sequenza camera oscura in tre fasi: preparazione, sviluppo, fissaggio; stampa che cambia e indizio sulla corsa delle 18:10.
- Catena narrativa camera oscura → stazione → casa; riferimento a Lidia.
- Archivio fotografico illustrato con schede progressive per fotografia, stazione, busta e scelta; appunti consultabili nella stessa interfaccia.
- Protagonista con quattro direzioni e cicli di camminata; barista, fotografa e Marta con sprite distinti.
- Marta è interagibile dentro la sala d'attesa; il suo secondo dialogo si apre dopo la scoperta nella casa, aggiunge il ricordo dei due panini e sblocca una scheda archivio persistente.
- I dialoghi sono gestiti da `dialogue_catalog.gd`; gli interni consentono conversazioni e l'uscita avviene solo attraversando il vano porta.
- La camera oscura ha un primo set dressing CanvasItem dedicato, con stampa che segue lo stato fotografico. Il vecchio cinema ha un banco di proiezione e un episodio giocabile; entrambe le rese grafiche non sono state ancora osservate in finestra.
- Salvataggio locale `user://world_progress.cfg` con ConfigFile e autosave periodico; la tranche corrente introduce schema v1, file temporaneo, backup `.bak`, recupero da file corrotto e validazione dei campi. Verificare il run CI del commit corrente.

### Cosa NON è ancora completo

- Il disegno geometrico/procedurale è blockout, non art direction finale.
- Il protagonista e gli NPC non hanno ancora spritesheet artistici definitivi.
- Il taccuino non è ancora archivio fotografico illustrato.
- Sono presenti solo due NPC provvisori e una scelta narrativa; cast e dialoghi definitivi non esistono ancora.
- La catena 18:10/Lidia è una prima sequenza prototipale, non la storia completa.
- Cinema e altri luoghi non hanno ancora contenuto narrativo/meccanico definitivo.
- Mancano puzzle fotografici completi oltre al primo, finale, audio/musica, opzioni e rifinitura.
- Non è ancora dimostrata l'esperienza visiva e touch su hardware reale.

## Verifica e CI

Ultimo run verificato:
- GitHub Actions run [164](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51872118719).
- Commit: `9faea246816a5ee769c593d52c33720dae7c64fd`.
- Evento: push su `main`.
- Stato: `completed`, conclusione: `success`.
- Workflow Godot 4.4.1: import/parsing, avvio headless per 5 frame e test `tests/test_photo_sequence.gd`.

Il test include controller direzionale, idle/camminata, joystick multitouch e recupero focus, sorting Y e 23 props, spritesheet e animazioni dei personaggi, archivio e sblocco progressivo delle schede, sequenza fotografica, indizi stazione/casa, catalogo dialoghi, Marta dentro la stazione, memoria condizionale, uscita da porte fisiche, secondo episodio fotografico nel cinema, caricamento delle tre risorse audio, persistenza di stato, scelte e salvataggi. Run 159 superata; ascolto su dispositivo non eseguito.

**Limiti delle evidenze:** CI headless non verifica resa grafica, giocabilità in finestra, collisioni percepite, layout su risoluzioni diverse, touch su dispositivo fisico o export Android/Windows. Non dichiararli verificati.

## Prossimo lavoro raccomandato

Seguire la roadmap in `DIREZIONE_E_ROADMAP_1_0.md`. Ordine:
1. Audit mirato di `world.gd`: responsabilità, stati, salvataggio, input, transizioni e bug reali. Refactor solo se riduce rischio/complessità, senza riscrittura gratuita.
2. Rafforzare test per i casi limite emersi e mantenere CI verde.
3. Verificare il prototipo in una finestra grafica appena disponibile un runtime Godot utilizzabile.
4. Costruire micro-area verticale artistica: tratto esterno + interno + protagonista/NPC + interazione + puzzle + audio.
5. Solo dopo estendere il kit visivo e i contenuti ai sei luoghi.
6. Sviluppare archivio illustrato, cast definitivo, trama completa, audio e finale.
7. Build Android/Windows e test reali prima della release.

## Documenti di riferimento

- `DIREZIONE_E_ROADMAP_1_0.md`: fonte di prodotto, scope, priorità e gate.
- `DIREZIONE_CREATIVA.md`: concept e tono.
- `DIREZIONE_ARTISTICA_2D.md`: linguaggio visivo e produzione asset.
- `ARCO_NARRATIVO.md`: struttura narrativa.
- `AMBIENTI_E_MAPPA.md`: geografia e identità dei luoghi.
- `MECCANICHE.md`: regole di gioco.
- `PIANO_TECNICO.md`: architettura e processo tecnico.
- `VERIFICA_PROTOTIPO.md`: checklist delle evidenze.
- `CHANGELOG.md`: cronologia delle tranche.
