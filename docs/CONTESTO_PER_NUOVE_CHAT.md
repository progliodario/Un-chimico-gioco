# Contesto canonico per nuove chat — La luce latente

> Leggere questo documento prima di modificare il progetto. È la fonte rapida e autorevole per riprendere il lavoro senza dover ricostruire tutta la cronologia della repository.

## Istruzioni operative per l'assistente

L'utente ha chiesto autonomia: prendere le decisioni tecniche e progettuali, implementare, verificare e proseguire senza chiedere approvazioni per ogni dettaglio. Non inventare risultati o test. L'utente vuole che ogni modifica aggiorni anche la repository e la documentazione, così una nuova chat possa riprendere senza perdere decisioni o stato.

Prima di lavorare:
1. Leggere questo file e il README.
2. Consultare il documento di design specifico solo quando serve.
3. Controllare lo stato reale del branch main e dei file prima di modificarli.
4. Non reintrodurre la vecchia struttura a schermate/menu come gameplay principale.
5. Dopo ogni incremento significativo aggiornare questo file, `docs/CHANGELOG.md` e la checklist di verifica.
6. Dichiarare separatamente codice scritto, controlli statici, test runtime ed export. Non dire che un test è passato se non è stato eseguito.

Repository: https://github.com/progliodario/Un-chimico-gioco
Branch di lavoro: `main`
Nome progetto: **La luce latente**
Motore scelto: Godot 4.x, GDScript (da validare eseguendo il progetto).
Piattaforme: Android prioritaria, Windows supportata.
Durata obiettivo: 2–4 ore.

## Visione approvata dall'utente

Il gioco deve essere originale, non una trasposizione della canzone "Un chimico" e non una riproduzione della relazione interpretativa fornita dall'utente. La canzone è solo un punto di partenza tematico remoto: trasformazione, memoria, controllo, imprevedibilità e limite della comprensione razionale delle persone. Non usare testi, melodie, personaggi o sequenze narrative dell'opera.

L'utente ha scelto:
- esperienza coinvolgente e rifinita, ma non un progetto eccessivamente ambizioso;
- concept originale;
- tono poetico/malinconico e realistico;
- chimica soprattutto come metafora, non come simulatore scientifico;
- relazioni presenti ma non dominanti;
- finale originale;
- 2–4 ore;
- Android soprattutto, almeno Windows;
- 2D va bene, ma deve essere un vero 2D ben realizzato, non una sequenza di schermate;
- mondo semi-open-world: compatto, esplorabile liberamente, non enorme;
- ogni ambiente deve appartenere a uno spazio continuo, con strade, edifici, passaggi e interni.

## Concept narrativo attuale

In una cittadina italiana di provincia, una camera oscura sta per chiudere. Il protagonista riordina un archivio di negativi, fotografie e bobine dimenticate. Le immagini e gli incontri con poche persone rivelano frammenti di vite e ricordi che non coincidono sempre. Il tema non è risolvere un mistero poliziesco, ma capire cosa può e non può raccontare un'immagine.

La camera oscura è una meccanica centrale, non l'unico ambiente. Il mondo deve essere vissuto camminando, osservando e incontrando persone.

## Forma di gioco e requisiti

- 2D top-down.
- Movimento libero del personaggio.
- Telecamera che segue il personaggio con smoothing.
- Collisioni credibili su edifici, confini e acqua.
- Cittadina compatta con percorsi alternativi, piazza, strade, ponti, cortili e interni.
- Nessun menu di selezione luoghi come struttura primaria.
- Interazioni contestuali quando il giocatore si avvicina agli oggetti/luoghi.
- Android: joystick virtuale e pulsante contestuale, orientamento orizzontale, UI leggibile.
- Windows: WASD/frecce e tasto E; mouse per la UI.
- Puzzle fotografici brevi e accessibili.
- Pochi personaggi ricorrenti e scelte con conseguenze narrative contenute.
- Priorità alla cura visiva 2D, all'atmosfera, alle animazioni e al sound design, non al fotorealismo.
- Nessun combattimento, crafting esteso o mondo enorme.

## Ambienti pianificati

1. Camera oscura / laboratorio fotografico.
2. Piazza e bar.
3. Vecchia stazione.
4. Casa dimenticata.
5. Lungofiume e ponti.
6. Vecchio cinema.

Gli edifici devono essere accessibili e avere piccoli interni esplorabili. Questi sono luoghi dello stesso mondo, non schermate distinte.

## Direzione artistica

Il 2D deve essere illustrato e stratificato, non una raccolta di schermate né un blockout geometrico permanente. La direzione è top-down leggermente inclinata, illustrazione dipinta con texture leggere, palette naturale/malinconica, props quotidiani, sorting Y, livelli di profondità, personaggi con animazioni direzionali e dettagli ambientali animati con parsimonia. Leggere `docs/DIREZIONE_ARTISTICA_2D.md`. Le forme geometriche attuali sono soltanto un blockout per scala, percorsi e collisioni.

## Stato tecnico effettivo nella repository

La precedente implementazione basata su Control, pulsanti e schermate è stata sostituita nella scena principale da un primo prototipo top-down.

File attivi:
- `project.godot`: configurazione Godot, scena principale e azioni input WASD/frecce.
- `scenes/main.tscn`: root Node2D che usa `scripts/world.gd`.
- `scripts/world.gd`: mondo 3200×2200, disegno procedurale di terreno/strade/acqua/edifici/alberi, collisioni, camera/player setup, hotspot, HUD, porte/interiori, sequenza fotografica, dialoghi multi-battuta e scelta narrativa della fotografa con conseguenze persistenti.
- `scripts/player.gd`: CharacterBody2D, movimento keyboard/touch, camera, pose procedurali per quattro direzioni, ciclo di camminata e blocco input durante i dialoghi.
- `scripts/virtual_joystick.gd`: joystick virtuale touch.
- `scripts/npc.gd`: attore NPC con disegno e animazione idle procedurale.
- `scripts/world_prop.gd`: props ambientali autonomi e Y-sortable (alberi, panchine e lampioni).
- `.github/workflows/godot-validation.yml`: workflow CI per import/parsing, smoke test e test headless di gameplay: controller, joystick, sorting, fotografia, taccuino e progressione narrativa con Godot 4.4.1.
- `tests/test_photo_sequence.gd`: test headless per controller direzionale, joystick multitouch e recupero focus, dialoghi multi-battuta, sorting Y, sequenza fotografica, taccuino, catena narrativa e persistenza.
- `docs/AMBIENTI_E_MAPPA.md`: geografia e principi degli ambienti.
- `docs/DIREZIONE_CREATIVA.md`: direzione narrativa e design.
- `docs/PIANO_TECNICO.md`: architettura e piattaforme.
- `docs/VERIFICA_PROTOTIPO.md`: checklist di test.
- `docs/CHANGELOG.md`: cronologia incrementale.

Dimensione del mondo: 3200×2200 unità.
Punti d'interesse: camera oscura, piazza/bar, stazione, casa, lungofiume, cinema.
Il prototipo include movimento, camera, collisioni, fondali geometrici, punti d'interazione, joystick touch, pulsante contestuale, primi interni raggiungibili, due NPC con dialoghi contestuali, 23 props ambientali ordinati in profondità, protagonista con pose direzionali e camminata procedurale e salvataggio periodico locale. Nella camera oscura è presente una prima sequenza giocabile di preparazione, sviluppo e fissaggio; la stampa cambia aspetto a ogni fase e il fissaggio aggiunge un indizio al taccuino consultabile dal pulsante HUD. Anche le prime conversazioni NPC aggiungono appunti. L'indizio fotografico sblocca un riscontro nella sala d'attesa della stazione; questo consente di esaminare una busta nella casa dimenticata, dove una ricevuta e un messaggio per Lidia completano la prima catena narrativa tra tre ambienti. Il test automatico controlla i 23 props Y-sortable, progressione, taccuino, riscontri in stazione e casa, persistenza e prevenzione dei duplicati. GitHub Actions run 64 sul commit `ceed7df` ha superato tutti e tre gli step; run 102 sul commit `39a6c8e` ha superato anche controller, multitouch e recupero dopo perdita di focus. È stato aggiunto un pannello per dialoghi multi-battuta, con test headless superato in CI (run 105, commit `d1ba2ab`). Il vecchio menu a schermate e i suoi script sono stati rimossi dalla struttura attiva.

### Limiti e verifiche mancanti

**Verifica eseguita:** GitHub Actions run 64 (commit `ceed7df`) e run 102 (commit `39a6c8e`) hanno completato con successo import/parsing, avvio headless e regressione gameplay su Godot 4.4.1. La seconda esecuzione include controller direzionale, multitouch e recupero dopo perdita di focus. Il test aggiuntivo dei dialoghi multi-battuta è stato superato in CI (run 105, commit `d1ba2ab`). I test headless non verificano la giocabilità visiva, collisioni percepite, multitouch reale su hardware o export su dispositivi. Il disegno è procedurale/geometrico e non è ancora l'art direction finale.

Mancano:
- test visivi/interattivi in finestra e su dispositivi reali;
- verifica effettiva di porte, collisioni e attraversamento ponti;
- test multitouch su Android;
- export e test su Windows e Android;
- sprite/art originali, animazioni direzionali, profondità e sorting;
- NPC aggiuntivi e una rete più ampia di dialoghi ramificati e comportamenti; sono presenti due NPC con idle, conversazioni multi-battuta e una prima scelta narrativa persistente;
- interni rifiniti e interazioni ambientali;
- ulteriori puzzle fotografici integrati nel mondo;
- audio, musica, opzioni e accessibilità;
- progressione narrativa e finale completo.

## Priorità di sviluppo raccomandate

1. **Validare il progetto nel motore:** aprire con Godot 4.x, correggere sintassi/runtime; provare movement, camera, collisioni, ingressi, ponti e salvataggi.
2. **Consolidare il controller:** movimento fluido, animazioni direzionali, sorting, input touch multipoint e UI che non copra il personaggio.
3. **Vertical slice:** una piccola porzione rifinita della cittadina, ingresso nella camera oscura, un personaggio, un enigma fotografico e una scelta narrativa.
4. **Art direction 2D:** tile/props coerenti, palette, dettagli, illuminazione, animazioni ambientali e sprite del protagonista.
5. **Interazioni e NPC:** parlare, osservare, raccogliere, porte, dialoghi e stato del mondo.
6. **Espandere i sei ambienti** e la storia solo dopo che la vertical slice è divertente e stabile.
7. **Build Android e Windows** e test su dispositivi reali prima di dichiarare release.

## Regole di qualità

- Non trasformare il progetto in un enorme open world.
- Non tornare a un gioco di schermate/menu.
- Ogni area deve essere attraversabile, riconoscibile e avere una ragione narrativa.
- Non usare contenuti della canzone protetti da copyright.
- Preferire pochi sistemi solidi a molti sistemi incompleti.
- Ogni modifica significativa va accompagnata da documentazione aggiornata.
- Non confondere “file scritto su GitHub” con “gioco eseguito e testato”.
