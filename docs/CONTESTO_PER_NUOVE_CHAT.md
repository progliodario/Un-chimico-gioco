# Contesto canonico per nuove chat — La luce latente

> **Handoff operativo.** Questo file descrive lo stato effettivo conosciuto e le regole per riprendere il lavoro. Per la visione di prodotto e le decisioni di scope leggere anche [Direzione e roadmap 1.0](DIREZIONE_E_ROADMAP_1_0.md).

## Istruzioni operative

L'utente ha chiesto di procedere autonomamente e a lungo: scegliere la soluzione tecnica migliore, implementarla, testarla e continuare senza chiedere approvazioni per ogni dettaglio. Non inventare risultati o prove.

- Repository: https://github.com/progliodario/Un-chimico-gioco
- Branch: `main` soltanto. Non creare branch o PR.
- Motore: Godot 4.x, GDScript; CI attuale Godot 4.4.1.
- CI separata: Godot per modifiche non documentali; workflow documentale per i collegamenti Markdown locali. Ultima verifica runtime: [run 52421312767](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52421312767), completed/success sul commit `3ebce0963708a85e0ff1a8fb2085fc185a2448ac`; Godot 4.4.1 ha superato import/parsing, smoke test e regressione completa, inclusa la cancellazione del dito proprietario del joystick quando il dialogo nasconde il controllo e la nuova acquisizione dopo la chiusura. Run 52417346268 copre modalità dialogo/finale; run 52219246201 safe area e conversione display→viewport; run 52217289322 dialoghi stretti e bersagli touch. Ultima verifica documentale registrata: run 52424478968, completed/success sul commit `135382bfd0a769343de9d23733db4269bf8a669e`; precede questo aggiornamento del contesto, quindi la nuova validazione dei collegamenti va verificata sulla run generata dal commit documentale corrente. Controllare sempre lo stato live.
- Piattaforme: Android prioritaria, Windows supportata.
- Durata di riferimento: 2–3 ore per una prima partita attenta; non allungare il gioco con contenuti di riempimento.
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

Perimetro: sei luoghi-ancora già presenti, tre personaggi ricorrenti principali (quarto solo se indispensabile), tre episodi fotografici e una storia completa in quattro movimenti. Obiettivo di durata: 2–3 ore, confermato dai playtest e mai ottenuto con riempitivi. Niente combattimento, crafting esteso, inventario generico, multiplayer, simulazione scientifica complessa, nuovi luoghi o open world enorme. Nessun contenuto protetto della canzone «Un chimico»: opera originale.

**Priorità di prodotto corrente:** Fase 1 — verità visiva e usabilità, ancora bloccante. La [Bible narrativa preliminare](BIBLE_NARRATIVA_PRELIMINARE.md) propone una soluzione all'incarico, alla chiusura del laboratorio e alla responsabilità sul materiale non reclamato; è un documento di progettazione, non una funzionalità già implementata né un content lock. La revisione di prodotto del commit `1948e4f1fb6416338c32de8d49e25c8a60438c56` (run 677, completed/success) ha fissato il target 2–3 ore, tre personaggi principali, sei luoghi senza espansioni e una grammatica fotografica comune. L'archivio globale a sei tracce è stato rimosso dall'interfaccia: il target 1.0 mantiene un archivio diegetico, non una checklist. La verifica headless più recente è la run 52789831645 sul commit `d0b77c791a420b01430a55c4ad56f73836aa558e`: oltre al layout dialoghi/HUD su 17 viewport e sei profili safe-area simulati, verifica il reset dello scroll all'apertura di ogni conversazione e il raggiungimento delle opzioni narrative nel viewport scrollabile. La tranche precedente (run 52786821130) copre i landscape molto bassi (360×220, 360×180 e 389×220), pannello dialogo scrollabile, ridimensionamento joystick e occultamento del suggerimento quando manca spazio. Le regressioni di chiusura/riapertura dialoghi e scelte restano coperte dalla run 52424639990. La run 52424290602 copre la prima regressione di chiusura dialogo; la run 52422818566 copre la cancellazione del puntatore joystick e della direzione touch su sospensione/perdita focus. La run 52422525623 copre la cancellazione su sospensione/perdita focus; la run 52421312767 copre la cancellazione quando il joystick viene nascosto dal dialogo; la run 52417346268 copre la modalità dialogo/finale. Due esecuzioni intermedie della nuova regressione hanno fallito per errori nel fixture di test, corretti prima della run verde. La run 52219246201 copre 14 viewport e sei profili safe-area simulati, più la conversione coordinate display→viewport; la run 52217289322 copre dialoghi stretti e bersagli touch; le run 52216272538 e 52215858669 chiusura touch e scroll adattivo dell'archivio. Le run 714 e 715 restano verifiche storiche di reflow e invalidazione canvas. Nessuna di queste prove dimostra rendering, interazione touch o prestazioni su hardware. Restano obbligatorie le prove in finestra del percorso completo, resa e leggibilità; i test headless non chiudono il gate. Dopo il Gate 1, realizzare la vertical slice piazza/bar → esterno → camera oscura.

## Stato tecnico rilevato su main

**Snapshot runtime verificato al 2026-12-30:** commit `385c55b0cc2504ed9238771048e27ff3971b20de`; GitHub Actions [run 52845594912 Godot](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52845594912), completed/success. La regressione copre layout HUD/dialoghi su 17 viewport complessivi, inclusi tre landscape molto bassi, sei profili safe-area simulati, dialogo scrollabile, ridimensionamento joystick e occultamento del suggerimento quando non c'è spazio. Verifica inoltre il reset dello scroll nei dialoghi e la conservazione della posizione relativa di lettura nell'archivio durante il passaggio fra layout compatto e largo, usando un fixture lungo e controllando entrambe le direzioni. La regressione precedente 52424639990 copre Indietro/Escape, ripristino del movimento, mancata registrazione di dialoghi incompleti e conservazione delle scelte pendenti. Le regressioni touch su sospensione/perdita focus e riacquisizione sono coperte dalla run 52422818566. Il passaggio modale del dialogo del barista resta coperto dalla run 52421312767. I controlli di esplorazione restano nascosti durante dialogo e finale. La safe area reale Android/iOS, il rendering, la leggibilità e la precisione touch restano da verificare su hardware. La run 52219246201 copre 14 viewport, sei profili safe-area simulati e conversione display→viewport; le run 52217289322, 52216272538 e 52215858669 coprono rispettivamente dialoghi stretti, chiusura touch e scroll adattivo dell'archivio. Non fissare qui un HEAD che diventa obsoleto a ogni commit: controllare sempre `main` e le Actions live prima di riprendere il lavoro. La suite Godot ha completato import/parsing 4.4.1, smoke test e regressione fotografica/salvataggi; la regressione include archivio senza checklist, limiti di consenso, miniature e tracce fisiche distinte, quattro etichette epistemiche, attribuzione delle testimonianze, collegamento non verificato bobina/riflesso, migrazione delle note legacy senza duplicazioni, completezza del ricordo di Marta, coerenza della descrizione della stampa in sviluppo, distinzione tra buste preparate e consegne effettive, formulazioni corrette degli epiloghi, cadenza di redraw ambientale a 30 Hz e precisione della reazione del barista alla scelta di restituzione. Le ultime tranche runtime sono `1027876` (tassonomia dell'archivio), `9dfcd6d` (attribuzione e prudenza delle note), `18bff5f` (etichette adattive), `2721db8` (regressione delle testimonianze), `dfbbe31` (migrazione senza duplicazioni), `d6e17d2` (regressione della migrazione) e `5557ab5`/`aa2c5b5` (completezza e coerenza delle schede narrative), `1f16f60`/`b38b7d2`/`623fabf`/`9dfafbc` (restituzione descritta come preparazione delle buste, non come consegna già avvenuta). Prima di ogni nuova modifica controllare comunque HEAD e CI live.

### Funzionalità e regressioni recenti

- **Input Windows:** movimento WASD/frecce, interazione E/Space, archivio J, chiusura archivio Escape, scelte narrative 1/2/3. Le scelte da tastiera sono accettate soltanto quando il pannello opzioni è visibile e l'indice è disponibile (run 664). L'override ridondante `_unhandled_key_input()` è stato rimosso: `E` passa dall'unico `_unhandled_input()`, evitando la doppia attivazione nella stessa propagazione. Run 675 inietta un `InputEventKey` e verifica che l'ingresso in camera oscura non avanzi anche la sequenza fotografica.
- **Archivio:** J, pulsante ARCHIVIO, pulsante interno CHIUDI, comando Indietro Android e Escape usano il flusso condiviso di chiusura; il protagonista viene sbloccato e i controlli HUD ripristinati. Escape è mappato esplicitamente come `archive_close`, non affidato a `ui_cancel`. Run 670 verifica J, Escape, CHIUDI e notifica Android Indietro.
- **NPC e spazio fisico:** barista solo in `square`, Marta solo in `station`, fotografa soltanto all'esterno. `_npc_belongs_to_current_space()` è condiviso da `_update_nearby()` e da entrambi i percorsi interni/esterni di `_interact()`. Run 667 verifica il blocco dall'esterno; run 674 aggiunge una regressione sull'interazione interna fuori ambiente; run 675 valida il set completo.
- **Joystick:** proprietà esclusiva del dito, isolamento input secondario, separazione mouse/touch, gestione dimensione zero e reset focus (run 547). Prova headless, non multitouch su dispositivo.
- **Dialoghi e fisica:** il blocco dialogo azzera subito velocità e input touch; collisioni NPC, confine, ponti, stipiti e cinque vani sono coperti da prove fisiche headless.
- **Salvataggi:** backup, recupero, sanitizzazione progressione e tipi, protezione da schema futuro/corrotto, ripresa in interni sicuri, salvataggio su sospensione.
- **Audio:** tre soundscape originali, crossfade a due player, sospensione/ripresa e crossfade interrotto coperti headless; non è un ascolto qualitativo su hardware.
- **Prestazioni:** polling HUD/prossimità a 10 Hz e redraw ambientali a 30 Hz; sono budget di aggiornamento verificati nel test, non una misura FPS reale.

Run 669 aveva fallito perché il test ha dimostrato che `ui_cancel` non intercettava Escape nel flusso `_unhandled_input`; la mappatura dedicata `archive_close` ha corretto il comportamento e run 670 è passata. Run 666 aveva fallito per un'asserzione invertita nel test di prossimità NPC; la correzione ha portato alla run 667 verde. Questi fallimenti erano nei test appena introdotti, non vanno descritti come difetti ancora aperti.

### Stato prodotto e limiti

La Fase 0 automatizzata è superata. **La Fase 1 — verità visiva e usabilità — resta aperta e bloccante.** Non risultano prove grafiche in finestra, percorso manuale completo, test su Android fisico, ascolto qualitativo audio su hardware o export Android/Windows installati ed eseguiti. CI headless e geometrie di viewport calcolate non dimostrano resa grafica, leggibilità effettiva, comodità dei controlli o prestazioni su dispositivo. Non dichiarare vertical slice artistica, release candidate o 1.0.

### File attivi

- `project.godot`: progetto Godot e input WASD/frecce.
- `scenes/main.tscn`: root Node2D, script mondo.
- `scripts/world.gd`: mondo continuo 3200×2200, HUD adattivo con breakpoint compatto sotto 760 px, hint sopra i controlli touch sui viewport compatti, disegno procedurale, pavimentazione illustrata della piazza, facciate con tetti/insegne/finestre/persiane/porte e architrave del bar, corridoio centrale libero nel cinema, validazione dei punti di ripresa interna con `ROOM_INTERIOR_BOUNDS`, collisioni, hotspot, interni, NPC, dialoghi, sequenza fotografica, taccuino, progressione e ConfigFile.
- `scripts/player.gd`: CharacterBody2D, movimento tastiera/touch, camera, pose direzionali, ciclo camminata, respiro idle e lieve rimbalzo durante il passo, ombra di contatto; il blocco dialogo azzera subito velocità e touch e ignora nuovi input finché resta attivo (run 550).
- `scripts/virtual_joystick.gd`: joystick touch e mouse con proprietà separate, acquisizione esclusiva del dito, isolamento dei tocchi secondari, raggio nullo gestito e reset al cambio di focus (run 547).
- `scripts/npc.gd`: NPC con sprite da foglio vettoriale, ombra di contatto ellittica e micro-animazioni idle con fasi sfalsate, piccolo spostamento laterale e rotazione quasi impercettibile. Run 406/415 verificano fasi e aggiornamento, non il rendering.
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
- Il quarto movimento si conclude al banco della camera oscura con una scelta tra condividere, restituire o custodire l'archivio; lo stato `visited.archive_ending_choice` è persistente e sblocca la scheda illustrata `archive_ending`. Le miniature ora distinguono stampe selezionate, buste e scatola custodita; run 688/689 verificano mappatura e stato della traccia fisica, non il rendering. La restituzione prepara buste soltanto per destinatari sostenuti da elementi attendibili; non dichiara invii non avvenuti (run 702/704). Barista, Marta e fotografa reagiscono poi in modo distinto a ciascun esito.
- Il lungofiume contiene il terzo episodio fotografico, sbloccato dopo la bobina: recupero e allineamento di una lastra al riflesso dell'acqua, con stato `visited.river_reflection_stage`, appunto persistente e scheda `river_reflection`.
- Tre soundscape originali in `audio/`: cittadina, camera oscura e proiettore del cinema; `world.gd` seleziona il loop in base al locale e usa due `AudioStreamPlayer` con crossfade di 1,6 s. Se una transizione viene interrotta, conserva il player più udibile e riutilizza l'altro. Run 289 completed/success, ma il crossfade non è stato ascoltato su hardware.
- Dopo la bobina del cinema e la lastra del lungofiume, Marta e la fotografa hanno dialoghi contestuali ulteriori; la regressione verifica le reazioni.
- `scripts/world_prop.gd`: kit di 42 props Y-sortable in 14 famiglie, con animazione discreta per alberi, aiuole, fili e tende da sole; il disegno ellittico interno usa il nome privato `_draw_ellipse_radii` per non entrare in conflitto con `CanvasItem.draw_ellipse`.
- `scripts/photo_archive.gd`: archivio visuale con schede narrative progressive e note di lavoro. Rimossi contatore globale, barra 0/6 e diciture “traccia completata/in corso”: l'archivio non deve comportarsi da checklist. Ogni scheda espone una classificazione testuale OSSERVATO, RACCONTATO, ANNOTATO o NON VERIFICATO; le note legacy senza provenienza certa restano marcate come appunti da ricontrollare o fonte non specificata. Run 696 copre classificazione, attribuzione, collegamento non verificato e migrazione senza duplicazioni; run 698 verifica anche il testo completo del ricordo di Marta e la descrizione della stampa durante lo sviluppo; run 702 controlla la semantica della restituzione; run 704 verifica gli epiloghi. Le miniature finali restano coperte dalla run 688. Le schede adottano una colonna singola sotto 520 px, run 655 copre la soglia logica.
- `scripts/archive_artwork.gd`: miniature originali disegnate in Godot.
- `art/player_sheet.svg`, `art/npc_sheet.svg`: spritesheet vettoriali originali per personaggi. `art/plaza_paving.svg`: texture vettoriale originale per il pavimento della piazza; `art/bar_facade_plaster.svg`: materiale illustrato per l'intonaco della facciata bar, entrambi caricati da `world.gd` e coperti dalla regressione headless; la resa grafica resta da verificare in finestra.
- `tests/test_photo_sequence.gd`: regressione headless integrata; verifica anche le geometrie HUD su 14 viewport, senza sostituire i test in finestra.
- `docs/CRITERI_QUALITA_E_PLAYTEST.md`: procedure per audit visivo, test con giocatori nuovi, valutazione narrativa, audio e hardware.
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
- Il mondo forza un salvataggio quando riceve notifiche di sospensione dell'app, perdita del focus, chiusura della finestra o richiesta Android di ritorno/uscita. La regressione headless invoca e verifica tutti e quattro i percorsi, senza sostituire la prova su dispositivo reale.

### Cosa NON è ancora completo

- Il disegno geometrico/procedurale del mondo resta in gran parte un blockout; la piazza ha ora una prima texture vettoriale disegnata a mano per il pavimento, ma la vertical slice artistica completa non è ancora stata realizzata né verificata in finestra.
- Gli spritesheet vettoriali di protagonista e NPC sono un primo kit originale, non asset finali con animazioni e rifinitura definitive.
- L'archivio fotografico illustrato è presente e progressivo, ma le miniature sono illustrazioni di supporto e non fotografie dipinte finali.
- Sono presenti tre NPC provvisori (barista, fotografa, Marta), non ancora il cast e gli archi definitivi.
- La catena 18:10/Lidia, la bobina del cinema e la lastra del lungofiume sono tre episodi prototipali, non la storia completa.
- Il quarto movimento è presente come prima conclusione interattiva con tre esiti persistenti, scheda d'archivio, traccia fisica e reazioni contestuali dei tre NPC. La condivisione è ora descritta come selezione circoscritta di immagini autorizzate o non identificative, con provenienza e limiti espliciti. Mancano ancora la sceneggiatura completa, gli archi definitivi dei personaggi e una scena finale rifinita; gli episodi prototipali vanno integrati nel racconto completo.
- I tre soundscape originali sono implementati e caricabili; mancano ascolto qualitativo su hardware, mix finale e musica.
- Mancano opzioni complete, verifica UI su diversi rapporti d'aspetto, test Android/Windows e build esportate.
- Non è ancora dimostrata l'esperienza visiva in finestra né quella touch su hardware reale.

## Verifica e CI

Verifica storica input/NPC: GitHub Actions [run 675](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52175660228), completed/success sul commit `b32ac62ab7a986e09bc8194135318dac66d09238`; aveva verificato interazione NPC interna e una singola pressione `E`. Il suo risultato resta valido per quei casi, ma non è l'ultima verifica del repository. **Ultima verifica runtime attuale: run 715**, riportata nello snapshot sopra, con import/parsing, smoke test e regressione completa. La [run 674](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52175429495) aveva validato per prima la correzione NPC; la run 673 documentale è uno storico precedente.

Evidenze recenti specifiche:
- [Run 667](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52172414022): interazioni NPC vincolate allo spazio corretto.
- [Run 670](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52172710552): J/Escape/CHIUDI/Indietro Android e ripristino stato dell'archivio.
- [Run 671](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52172804693): documentazione e handoff aggiornati e importati nella CI.

**Limiti:** CI headless non verifica resa grafica, giocabilità in finestra, collisioni percepite, layout realmente leggibile, touch su dispositivo fisico, ascolto audio qualitativo, export o prestazioni su hardware. In questa sessione non è stata eseguita una prova grafica: nel container mancava l'eseguibile Godot e il display locale non era raggiungibile. Non dichiarare questi aspetti verificati.

## Prossimo lavoro raccomandato

Seguire la roadmap e i gate in `DIREZIONE_E_ROADMAP_1_0.md`; leggere anche `BIBLE_NARRATIVA_PRELIMINARE.md` prima di intervenire sulla storia. La bible è una proposta da verificare, non contenuto già presente nel gioco. Non duplicare sistemi già presenti e non aggiungere nuovi luoghi o meccaniche.

1. **Fase 1 — Verità visiva e usabilità:** avviare il progetto con Godot 4.4.1 in finestra reale e percorrere i sei luoghi. Registrare collisioni percepite, sorting, scala, leggibilità, input, UI, interazioni e audio. Se la finestra non è disponibile, dichiarare il blocco e non simulare la prova.
2. Correggere i difetti riproducibili che compromettono il percorso; usare test mirati e mantenere il gate visivo aperto.
3. Consolidare la proposta della bible in parallelo alla Fase 1, senza trasformarla in content lock prima della vertical slice e dei playtest.
4. Dopo il Gate 1, realizzare la vertical slice piazza/bar → esterno → camera oscura; usare i playtest per validare il gesto fotografico e la UX dell'archivio.
5. Solo dopo Gate 2 e Gate 3, bloccare la storia completa e produrre gli altri luoghi con lo stile approvato.
6. Completare audio, accessibilità, ritmo e prestazioni con test reali; quindi export e release candidate.
7. Aggiornare checklist, changelog, README e questo handoff con evidenze reali a ogni gate.

## Documenti di riferimento

- `AVVIO_NUOVA_CHAT.md`: prompt operativo pronto da copiare per la prossima sessione.
- `DIREZIONE_E_ROADMAP_1_0.md`: fonte di prodotto, scope, priorità e gate.
- `DIREZIONE_CREATIVA.md`: concept e tono.
- `DIREZIONE_ARTISTICA_2D.md`: linguaggio visivo e produzione asset.
- `BIBLE_NARRATIVA_PRELIMINARE.md`: proposta autoriale su incarico, responsabilità, cast e limiti delle informazioni; non è content lock.
- `ARCO_NARRATIVO.md`: struttura narrativa.
- `AMBIENTI_E_MAPPA.md`: geografia e identità dei luoghi.
- `MECCANICHE.md`: regole di gioco.
- `PIANO_TECNICO.md`: architettura e processo tecnico.
- `VERIFICA_PROTOTIPO.md`: checklist delle evidenze.
- `CHANGELOG.md`: cronologia delle tranche.
