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

Ultimo commit gameplay verificato: `3477747c601f1aa119606b4a7e7f8ae5e78261df` su `main`. GitHub Actions [run 235](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51879889964), commit `3477747c601f1aa119606b4a7e7f8ae5e78261df`, completed/success: import/parsing, smoke test e regressione gameplay, inclusi gating, flusso, tre scelte, scheda illustrata, persistenza e blocco della ripetizione del quarto movimento. All'inizio di ogni nuova sessione verificare comunque il vero HEAD di `main`.

### File attivi

- `project.godot`: progetto Godot e input WASD/frecce.
- `scenes/main.tscn`: root Node2D, script mondo.
- `scripts/world.gd`: mondo continuo 3200×2200, disegno procedurale, pavimentazione illustrata della piazza, facciate con tetti/insegne/finestre/persiane/porte, collisioni, hotspot, interni, NPC, HUD, dialoghi, sequenza fotografica, taccuino, progressione e ConfigFile.
- `scripts/player.gd`: CharacterBody2D, movimento tastiera/touch, camera, pose direzionali, ciclo camminata, ombra di contatto ellittica, blocco input durante dialoghi.
- `scripts/virtual_joystick.gd`: joystick touch, proprietà del dito, rilascio e reset perdita focus.
- `scripts/npc.gd`: NPC con sprite da foglio vettoriale, ombra di contatto ellittica e idle leggero.
- `scripts/dialogue_catalog.gd`: catalogo dialoghi state-aware per barista, fotografa e Marta.
- `scripts/darkroom_art.gd`: set dressing illustrato del laboratorio fotografico, sincronizzato con `photo_stage`.
- `scripts/river_plate_art.gd`: lastra fotografica illustrata nel mondo, sincronizzata con `river_reflection_stage`.
- `scripts/river_water_art.gd`: increspature e riflessi animati nel corso d'acqua, con fase periodica e disegno escluso in headless.
- Il vecchio cinema contiene il secondo episodio fotografico: allineamento e proiezione di una bobina, con stato `visited.cinema_reel_stage` e scheda `cinema_reel` nell'archivio.\n- Il quarto movimento si conclude al banco della camera oscura con una scelta tra condividere, restituire o custodire l'archivio; lo stato `visited.archive_ending_choice` è persistente e sblocca la scheda illustrata `archive_ending`.
- Il lungofiume contiene il terzo episodio fotografico, sbloccato dopo la bobina: recupero e allineamento di una lastra al riflesso dell'acqua, con stato `visited.river_reflection_stage`, appunto persistente e scheda `river_reflection`.
- Tre soundscape originali in `audio/`: cittadina, camera oscura e proiettore del cinema; `world.gd` seleziona il loop in base al locale.
- Dopo la bobina del cinema e la lastra del lungofiume, Marta e la fotografa hanno dialoghi contestuali ulteriori; la regressione verifica le reazioni.
- `scripts/world_prop.gd`: kit di 42 props Y-sortable con 14 famiglie, con animazione discreta per alberi, aiuole, fili e tende da sole: alberi, panchine, lampioni, fioriere, biciclette, bacheche, cassette postali, casse, cestini, tende, aiuole, staccionate, fili per il bucato e segnaletica.
- `scripts/photo_archive.gd`: archivio visuale con schede progressive e appunti.
- `scripts/archive_artwork.gd`: miniature originali disegnate in Godot.
- `art/player_sheet.svg`, `art/npc_sheet.svg`: spritesheet vettoriali originali per personaggi.
- `tests/test_photo_sequence.gd`: test headless integrato.
- `.github/workflows/godot-validation.yml`: import/parsing, smoke test e regressione headless.

### Funzionalità presenti nel codice

- Mondo continuo 3200×2200 con sei punti d'interesse: camera oscura, piazza/bar, stazione, casa, lungofiume, cinema.
- Primi interni e porte; due ponti e collisioni per edifici/acqua/confini.
- 42 props ambientali originali separati e ordinati in profondità, in 14 famiglie; alberi, aiuole, fili e tende hanno un movimento ambientale discreto.
- Protagonista con quattro orientamenti, camminata procedurale e ombra ellittica al punto d'appoggio.
- Tre NPC con ombre di contatto morbide e semi-trasparenti, disegnate sotto gli sprite.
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
- Salvataggio locale `user://world_progress.cfg` con ConfigFile, autosave periodico, schema v1, file temporaneo, backup `.bak`, recupero da file corrotto e validazione dei campi.
- Il mondo forza un salvataggio quando riceve notifiche di sospensione dell'app, perdita del focus, chiusura della finestra o richiesta Android di ritorno/uscita. Il test headless verifica le notifiche di sospensione e perdita del focus.

### Cosa NON è ancora completo

- Il disegno geometrico/procedurale del mondo resta un blockout; la vertical slice artistica completa non è ancora stata realizzata né verificata in finestra.
- Gli spritesheet vettoriali di protagonista e NPC sono un primo kit originale, non asset finali con animazioni e rifinitura definitive.
- L'archivio fotografico illustrato è presente e progressivo, ma le miniature sono illustrazioni di supporto e non fotografie dipinte finali.
- Sono presenti tre NPC provvisori (barista, fotografa, Marta), non ancora il cast e gli archi definitivi.
- La catena 18:10/Lidia, la bobina del cinema e la lastra del lungofiume sono tre episodi prototipali, non la storia completa.
- Mancano la sceneggiatura completa, gli archi definitivi dei personaggi, il quarto movimento narrativo e il finale; gli episodi prototipali vanno ancora rifiniti e integrati nel racconto completo.
- I tre soundscape originali sono implementati e caricabili; mancano ascolto qualitativo su hardware, mix finale e musica.
- Mancano opzioni complete, verifica UI su diversi rapporti d'aspetto, test Android/Windows e build esportate.
- Non è ancora dimostrata l'esperienza visiva in finestra né quella touch su hardware reale.

## Verifica e CI

La tranche delle ombre è stata implementata in player.gd e npc.gd; la regressione controlla poligono a 12 vertici e ordine ombra-prima-dello-sprite. Esito CI da aggiornare dopo il completamento del run relativo al commit di test.


Ultimo run verificato:
- GitHub Actions run [195](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51876128683).
- Commit: `31ea1d526bef66e6b0ac048789cf314e2623eb31`.
- Evento: push su `main`.
- Stato: `completed`, conclusione: `success`.
- Workflow Godot 4.4.1: import/parsing, avvio headless per 5 frame e test `tests/test_photo_sequence.gd`, inclusa la geometria della pavimentazione della piazza.

Il test include controller direzionale, idle/camminata, joystick multitouch e recupero focus, sorting Y e 42 props in 14 famiglie, geometria e presenza del disegno della pavimentazione, spritesheet e animazioni dei personaggi, archivio e sblocco progressivo delle schede, sequenza fotografica, indizi stazione/casa, catalogo dialoghi, Marta dentro la stazione, memoria condizionale, uscita da porte fisiche, episodi del cinema e del lungofiume, gating/replay senza duplicati, scheda archivio, dialoghi contestuali, persistenza, lastra illustrata, suggerimenti dinamici, priorità NPC e avanzamento della fase delle increspature animate. Run 190 superata per import/parsing e regressione gameplay; run 195 copre anche la pavimentazione della piazza; run 215 verifica le ombre dei personaggi. Run 185 verifica il kit di props, run 189 il renderer architettonico e run 178 le quattro notifiche di ciclo di vita. L'audio non è stato ascoltato su dispositivo e la grafica non è stata verificata in finestra.

**Limiti delle evidenze:** CI headless non verifica resa grafica, giocabilità in finestra, collisioni percepite, layout su risoluzioni diverse, touch su dispositivo fisico o export Android/Windows. Non dichiararli verificati.

## Prossimo lavoro raccomandato

Seguire la roadmap in `DIREZIONE_E_ROADMAP_1_0.md`. Ordine:
1. Rendere disponibile un runtime grafico Godot e verificare in finestra il percorso già implementato, annotando problemi visivi e di usabilità.
2. Costruire la vertical slice artistica: tratto esterno + camera oscura + protagonista/NPC + interazione + puzzle + soundscape, con scala e palette coerenti.
3. Rafforzare la UI responsive e le opzioni essenziali per Android e Windows.
4. Rifinire la pavimentazione della piazza e il nuovo kit di props in una micro-area visiva completa, sostituendo progressivamente il blockout e verificando scala/sorting in finestra.
5. Integrare i tre episodi prototipali nella struttura narrativa completa nei sei luoghi, senza ampliare la mappa.
6. Definire gli archi del cast, il quarto movimento e il finale.
7. Ascolto e mix dei tre soundscape, poi musica originale/licenziata.
8. Build Android/Windows e test reali prima della release.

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
