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

Ultimo commit gameplay verificato: `ca841b905e8183ea41f4cd5865a339f1e3b36a54` su `main`. GitHub Actions [run 406](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51887356219) completed/success: import/parsing Godot 4.4.1, smoke test e regressione gameplay con fasi idle indipendenti per i tre NPC. La [run 404](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51887298646) sul commit `f59d657506c404f7d7071cf3a31e985433015ac5` ha superato import/parsing, smoke test e regressione dopo aver corretto un nome locale duplicato introdotto nel test della micro-animazione. La precedente run 403 sul commit `e271b6313b30c5c89de5f7f519bf63243f16a4cc` è fallita per quella duplicazione nel test; non era un errore del codice di gioco, ma ha correttamente bloccato la CI ed è stata corretta prima della run 404. Run 406 verifica il movimento idle e le fasi sfalsate, non la resa visiva in finestra. La run 404 copre respiro del protagonista, rimbalzo della camminata, risposta delle ombre, stato completato/in corso delle schede archivio e regressione gameplay. Le run 391, 383, 382 e 373 documentano rispettivamente layout archivio responsive, conteggio progressi, dettagli della piazza e accessori/aloni NPC. Le run 361, 350, 342, 332/325, 316/308/301, 289, 278 e 261 coprono le rispettive feature già elencate nella cronologia. Verificare sempre il vero HEAD prima di proseguire.

### File attivi

- `project.godot`: progetto Godot e input WASD/frecce.
- `scenes/main.tscn`: root Node2D, script mondo.
- `scripts/world.gd`: mondo continuo 3200×2200, HUD adattivo per viewport stretti e landscape, disegno procedurale, pavimentazione illustrata della piazza, facciate con tetti/insegne/finestre/persiane/porte, collisioni, hotspot, interni, NPC, HUD, dialoghi, sequenza fotografica, taccuino, progressione e ConfigFile.
- `scripts/player.gd`: CharacterBody2D, movimento tastiera/touch, camera, pose direzionali, ciclo camminata, respiro idle e lieve rimbalzo durante il passo, ombra di contatto con risposta sottile al movimento, blocco input durante dialoghi. Run 404 verifica la logica, non il rendering.
- `scripts/virtual_joystick.gd`: joystick touch, proprietà del dito, rilascio e reset perdita focus.
- `scripts/npc.gd`: NPC con sprite da foglio vettoriale, ombra di contatto ellittica e micro-animazioni idle con fasi sfalsate per barista, fotografa e Marta. Run 406 verifica fasi e aggiornamento, non il rendering.
- `scripts/npc_accessory_art.gd`: dettagli sovrapposti allo sprite per distinguere barista, fotografa e Marta; run 373 verifica presenza e fase, non il rendering.
- `scripts/town_lamp_glow_art.gd`: aloni caldi a bassa intensità e pulviscolo minimo attorno ai quattro lampioni principali; run 373 verifica inizializzazione e fase, non il rendering.
- `scripts/dialogue_catalog.gd`: catalogo dialoghi state-aware per barista, fotografa e Marta.
- `scripts/darkroom_art.gd`: set dressing illustrato del laboratorio fotografico, sincronizzato con `photo_stage` e con la traccia fisica della scelta conclusiva; fase ambientale animata per luce rossa, riflessi dei bagni e particelle di polvere, con fase verificata dalle run 301 e 308 (non come resa visiva); orologio a parete fermo sulle 18:10 aggiunto come richiamo ambientale.
- `scripts/cinema_beam_art.gd`: fascio del proiettore del cinema con pulsazione lieve, pulviscolo animato e due bobine in rotazione lenta; la fase è verificata dalle run 325 e 332, non il rendering.
- `scripts/cinema_screen_art.gd`: schermo di proiezione con tre stati sincronizzati a `visited.cinema_reel_stage`, fori di trascinamento, banda di scansione e lampo breve di transizione; run 342 verifica la sincronizzazione, run 350 la temporizzazione della transizione, non il rendering.
- `scripts/station_timetable_art.gd`: tabellone illustrato della stazione, aggiornato da `visited.station_clue`; run 361 verifica inizializzazione e cambio di stato, non il rendering.
- `scripts/house_receipt_art.gd`: busta e ricevuta illustrate nella casa, aggiornate da `visited.house_memory`; run 361 verifica inizializzazione e cambio di stato, non il rendering.
- `scripts/river_plate_art.gd`: lastra fotografica illustrata nel mondo, sincronizzata con `river_reflection_stage`.
- `scripts/river_water_art.gd`: increspature e riflessi animati nel corso d'acqua, con fase periodica e disegno escluso in headless.
- Il vecchio cinema contiene il secondo episodio fotografico: allineamento e proiezione di una bobina, con stato `visited.cinema_reel_stage` e scheda `cinema_reel` nell'archivio.
- Il quarto movimento si conclude al banco della camera oscura con una scelta tra condividere, restituire o custodire l'archivio; lo stato `visited.archive_ending_choice` è persistente e sblocca la scheda illustrata `archive_ending`. Barista, Marta e fotografa reagiscono poi in modo distinto a ciascun esito.
- Il lungofiume contiene il terzo episodio fotografico, sbloccato dopo la bobina: recupero e allineamento di una lastra al riflesso dell'acqua, con stato `visited.river_reflection_stage`, appunto persistente e scheda `river_reflection`.
- Tre soundscape originali in `audio/`: cittadina, camera oscura e proiettore del cinema; `world.gd` seleziona il loop in base al locale e usa due `AudioStreamPlayer` con crossfade di 1,6 s. Se una transizione viene interrotta, conserva il player più udibile e riutilizza l'altro. Run 289 completed/success, ma il crossfade non è stato ascoltato su hardware.
- Dopo la bobina del cinema e la lastra del lungofiume, Marta e la fotografa hanno dialoghi contestuali ulteriori; la regressione verifica le reazioni.
- `scripts/world_prop.gd`: kit di 42 props Y-sortable con 14 famiglie, con animazione discreta per alberi, aiuole, fili e tende da sole: alberi, panchine, lampioni, fioriere, biciclette, bacheche, cassette postali, casse, cestini, tende, aiuole, staccionate, fili per il bucato e segnaletica.
- `scripts/photo_archive.gd`: archivio visuale con schede progressive e appunti. Indicatore a sei tracce narrative con barra di avanzamento, aggiornato a ogni refresh; run 383 copre stati parziali e completamento, non la resa grafica. Le schede adottano una colonna singola sotto 520 px; run 391 verifica la soglia responsive, non il rendering. Ogni scheda espone anche lo stato "traccia completata/in corso"; run 404 verifica il dato.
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

Ultimo commit gameplay verificato: `d1589e98a9a220f084dcf721fdd54071ca0da47f` su `main`. GitHub Actions [run 261](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51880325955), commit `d1589e98a9a220f084dcf721fdd54071ca0da47f`, completed/success: import/parsing, smoke test, regressione gameplay e sincronizzazione della traccia fisica sul banco con la scelta conclusiva. La run 248 verifica le nove reazioni contestuali e la run 235 il gating e le tre scelte persistenti.

La regressione copre controller e joystick, Y-sort e 42 props in 14 famiglie, pavimentazione della piazza, ombre del protagonista e degli NPC, spritesheet, archivio, progressione fotografica, dialoghi contestuali, NPC interni, porte fisiche, bobina del cinema, lastra del lungofiume, tende animate, salvataggi e recupero backup, notifiche di ciclo di vita, quarto movimento, finali alternativi e nove reazioni contestuali dei personaggi (run 248). Run 215 verifica le ombre, run 221 le tende, run 235 il quarto movimento, run 248 le reazioni dei personaggi, run 261 la traccia fisica sul banco e run 278 l'adattamento HUD. Le run 185, 189, 190 e 195 coprono rispettivamente props, facciate, regressione gameplay e pavimentazione.

**Limiti delle evidenze:** CI headless non verifica resa grafica, giocabilità in finestra, collisioni percepite, layout su risoluzioni diverse, touch su dispositivo fisico, ascolto qualitativo o export Android/Windows. Non dichiararli verificati.

## Prossimo lavoro raccomandato

Seguire la roadmap in `DIREZIONE_E_ROADMAP_1_0.md`. Ordine:
1. Rendere disponibile un runtime grafico Godot e verificare in finestra il percorso già implementato, annotando problemi visivi e di usabilità.
2. Costruire la vertical slice artistica: tratto esterno + camera oscura + protagonista/NPC + interazione + puzzle + soundscape, con scala e palette coerenti.
3. Rafforzare la UI responsive e le opzioni essenziali per Android e Windows.
4. Rifinire la pavimentazione della piazza e il nuovo kit di props in una micro-area visiva completa, sostituendo progressivamente il blockout e verificando scala/sorting in finestra.
5. Integrare i tre episodi e la scelta conclusiva in un arco coerente nei sei luoghi, senza ampliare la mappa.
6. Sviluppare gli archi del cast e trasformare il quarto movimento prototipale in una scena finale completa, con conseguenze e ritmo verificati.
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
