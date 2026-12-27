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

**Priorità di prodotto corrente:** Fase 1 — verità visiva e usabilità. È stato corretto il breakpoint dell'HUD per i viewport compatti (hint sopra i controlli sotto 760 px) e la CI verifica ora 14 geometrie di viewport. Restano obbligatorie le prove in finestra del percorso completo, della resa e della leggibilità; il test headless non chiude il gate. Non ampliare la mappa: dopo la Fase 1, realizzare la vertical slice piazza/bar → esterno → camera oscura.

## Stato tecnico rilevato su main

HEAD codice e test su `main`: `35b20c6c6e48aada2347c3a676f7f967ac216dab`. Run 660 completed/success: import/parsing Godot 4.4.1, smoke test e regressione gameplay superati. L'azione `interact` è mappata su E/Space e `_unhandled_input` richiama `_interact()`, ignorando key repeat; run 658 verifica E, repeat e Space. L'azione `journal` è mappata su J e richiama `_toggle_notebook()`, run 660 verifica apertura/chiusura archivio e ripristino dello stato del protagonista. Run 657 copre il breakpoint `COMPACT_ENTRY_BREAKPOINT = 520.0` dell'archivio. Run 651 copre il pulsante interno CHIUDI; run 653 il comando Indietro Android. La Fase 1 resta aperta: le verifiche sono headless e non sostituiscono prova visiva o hardware. L'azione `interact` è mappata su E e Space in `project.godot`; `_unhandled_input` richiama `_interact()` e ignora gli eventi di key repeat. La regressione verifica E, repeat e Space nel dialogo del barista. Run 657 copre il breakpoint `COMPACT_ENTRY_BREAKPOINT = 520.0` dell'archivio, con layout verticale a 360/519 px e orizzontale a 520/521/853 px. Run 651 copre il pulsante interno CHIUDI; run 653 il comando Indietro Android; entrambi verificano ripristino di input e HUD. Run 654/656 verificano gli aggiornamenti documentali precedenti. La regressione verifica il breakpoint dell'archivio `COMPACT_ENTRY_BREAKPOINT = 520.0`: 360 e 519 px verticali, 520, 521 e 853 px orizzontali. Run 651 copre il pulsante interno CHIUDI che emette `close_requested` e passa da `_toggle_notebook`, ripristinando input e HUD. Run 653 copre `NOTIFICATION_WM_GO_BACK_REQUEST`: se l'archivio è aperto lo chiude e ripristina input/HUD; altrimenti salva. La regressione simula la notifica Android. Run 654 valida la documentazione di questi flussi. Run 641 (`4c494dec64bca1fd64dbc306fb6169b9908431ed`) verifica le notifiche effettive di pausa/ripresa e perdita/ripristino del focus, il salvataggio della posizione durante la sospensione e lo stato `stream_paused` dei due player. Run 642 estende la copertura al crossfade interrotto: forza una situazione in cui il player secondario è più forte, cambia ambiente e verifica che la traccia più silenziosa venga riutilizzata per il cinema mantenendo esattamente due player in riproduzione. Le prove sono headless e non dimostrano ascolto qualitativo o comportamento su dispositivo Android fisico. La regressione interroga il motore fisico con `CharacterBody2D.test_move()`: verifica che il protagonista non attraversi il corpo statico del barista né il confine occidentale; controlla inoltre la capsula del protagonista e tutti e cinque i vani porta. Per ogni porta il centro è attraversabile dall'esterno verso l'interno e viceversa, mentre gli stipiti bloccano il movimento fuori asse in entrambe le direzioni; la soglia logica si attiva soltanto nella larghezza utile. La regressione esercita l'ingresso e l'uscita per camera oscura, bar, stazione, casa e cinema, controllando posizione e persistenza dello stato esterno. Run 614 aggiunge attraversamento fisico bidirezionale di tutti i vani; run 617 verifica gli stipiti bloccanti fuori asse in entrambe le direzioni; run 619 allinea il comando ESCI alla fascia centrale realmente attraversabile (24 unità, tenendo conto del raggio della capsula), e verifica che il comando resti disabilitato fuori da tale fascia; una nuova istanza del mondo verifica inoltre che il salvataggio ripristini stanza e posizione interna dopo un riavvio simulato. La prova controlla prima il contenuto del file e sospende l'autosave della prima istanza per evitare interferenze temporali. L'uscita richiede esplicitamente E/ESCI: raggiungere la soglia non trasferisce automaticamente il protagonista all'esterno; il test verifica anche che il pulsante sia abilitato e mostri «ESCI» prima di attivarlo. Il caricamento valida inoltre che una posizione salvata con stanza interna ricada nei limiti attraversabili del locale; se il dato è esterno o non valido, o manca del tutto, il protagonista viene riportato al punto d'ingresso interno; se l'identificativo del locale non è più riconosciuto ma la posizione ricade dentro uno dei cinque interni, viene ripristinata una posizione esterna sicura. Gli stage narrativi fuori intervallo, le scelte non ammesse e i flag con tipo errato vengono scartati; anche `photo_stage` viene accettato soltanto come intero tra 0 e 3. La versione dello schema deve essere un intero supportato, l'identificativo stanza deve essere una stringa e i flag dei dialoghi vengono accettati soltanto come booleani e gli appunti vengono caricati soltanto da stringhe, con limite di lunghezza e numero. Run 600 aggiunge test di sanitizzazione e protezione file; run 604 copre stanza e dialoghi malformati; run 607 copre anche gli appunti non testuali; run 609 verifica il blocco e la preservazione di un file con versione schema di tipo stringa; run 612 verifica i limiti di 100 appunti e 2.000 caratteri per voce; run 614/617 coprono i passaggi fisici dei cinque vani e gli stipiti; run 619 copre la soglia logica di uscita; run 626 verifica entrambi i ponti fisicamente attraversabili e l'acqua/argini bloccanti fuori dai ponti, rende deterministico il controllo delle fasi idle indipendenti degli NPC e verifica che le note dell'archivio siano incluse nella stessa area scorrevole delle schede; run 628 isola la fisica del protagonista della prima istanza durante il test di riavvio, evitando collisioni tra due giocatori simulati; run 629 verifica ponti e barriere in entrambe le direzioni. La regressione ha rivelato che le sedute del cinema occupavano il centro dell'asse porta: è stato lasciato un corridoio centrale libero sia nel disegno sia nelle collisioni. La run 585 verifica che il ripristino resti vicino al punto previsto e che il corridoio sia percorribile; run 590 aggiunge la regressione per identificativi di stanza sconosciuti; run 594 copre anche il salvataggio senza posizione; run 596 conferma la documentazione precedente; run 600 conferma sanitizzazione narrativa e protezione salvataggi; run 604 conferma import/parsing, smoke test e gameplay; run 607 conferma la sanitizzazione degli appunti; run 609 conferma la preservazione di uno schema malformato; run 612 conferma anche i limiti del taccuino sul commit codice/test corrente. La run 611 ha avuto un fallimento transitorio sull'asserzione preesistente del ripristino posizione interna; la run 612, dopo l'aggiunta di diagnostica all'asserzione, è passata. La causa della prima anomalia non è stata isolata e resta da osservare. Sono verifiche headless del motore fisico e della logica, non un test manuale del percorso o della sensazione dei controlli in finestra. L'archivio usa un unico contenitore scorrevole per schede e appunti, così le note lunghe restano consultabili anche su viewport compatti. Il test iniziale dei ponti ha evidenziato una fragilità preesistente nel confronto istantaneo delle pose sinusoidali degli NPC: la regressione ora verifica direttamente i semi di fase indipendenti, mantenendo i controlli di movimento e rotazione già presenti. Il kit originale del bar comprende pavimentazione, intonaco, tegole, porta in legno, vetri invecchiati, soglia e architrave in pietra; la geometria di porta, architrave e soglia è derivata dallo stesso rettangolo porta e coperta da regressione. Nessuna prova grafica in finestra o su Android fisico è stata eseguita. La Fase 1 resta bloccante. Le modifiche sono state applicate direttamente su `main` tramite integrazione GitHub. Ricontrollare sempre HEAD e CI prima di proseguire.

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
- Il quarto movimento si conclude al banco della camera oscura con una scelta tra condividere, restituire o custodire l'archivio; lo stato `visited.archive_ending_choice` è persistente e sblocca la scheda illustrata `archive_ending`. Barista, Marta e fotografa reagiscono poi in modo distinto a ciascun esito.
- Il lungofiume contiene il terzo episodio fotografico, sbloccato dopo la bobina: recupero e allineamento di una lastra al riflesso dell'acqua, con stato `visited.river_reflection_stage`, appunto persistente e scheda `river_reflection`.
- Tre soundscape originali in `audio/`: cittadina, camera oscura e proiettore del cinema; `world.gd` seleziona il loop in base al locale e usa due `AudioStreamPlayer` con crossfade di 1,6 s. Se una transizione viene interrotta, conserva il player più udibile e riutilizza l'altro. Run 289 completed/success, ma il crossfade non è stato ascoltato su hardware.
- Dopo la bobina del cinema e la lastra del lungofiume, Marta e la fotografa hanno dialoghi contestuali ulteriori; la regressione verifica le reazioni.
- `scripts/world_prop.gd`: kit di 42 props Y-sortable in 14 famiglie, con animazione discreta per alberi, aiuole, fili e tende da sole; il disegno ellittico interno usa il nome privato `_draw_ellipse_radii` per non entrare in conflitto con `CanvasItem.draw_ellipse`.
- `scripts/photo_archive.gd`: archivio visuale con schede progressive e appunti. Indicatore a sei tracce narrative con barra di avanzamento, aggiornato a ogni refresh; run 383 copre stati parziali e completamento, non la resa grafica. Le schede adottano una colonna singola sotto 520 px; run 391 verifica la soglia responsive, non il rendering. Ogni scheda espone anche lo stato "traccia completata/in corso"; run 404 verifica il dato.
- `scripts/archive_artwork.gd`: miniature originali disegnate in Godot.
- `art/player_sheet.svg`, `art/npc_sheet.svg`: spritesheet vettoriali originali per personaggi. `art/plaza_paving.svg`: texture vettoriale originale per il pavimento della piazza; `art/bar_facade_plaster.svg`: materiale illustrato per l'intonaco della facciata bar, entrambi caricati da `world.gd` e coperti dalla regressione (la nuova copertura della facciata è in attesa della run 503).
- `tests/test_photo_sequence.gd`: regressione headless integrata; verifica anche le geometrie HUD su 14 viewport, senza sostituire i test in finestra.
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
- Il quarto movimento è presente come prima conclusione interattiva con tre esiti persistenti, scheda d'archivio, traccia fisica e reazioni contestuali dei tre NPC. Mancano ancora la sceneggiatura completa, gli archi definitivi dei personaggi e una scena finale rifinita; gli episodi prototipali vanno integrati nel racconto completo.
- I tre soundscape originali sono implementati e caricabili; mancano ascolto qualitativo su hardware, mix finale e musica.
- Mancano opzioni complete, verifica UI su diversi rapporti d'aspetto, test Android/Windows e build esportate.
- Non è ancora dimostrata l'esperienza visiva in finestra né quella touch su hardware reale.

## Verifica e CI

Ultima verifica automatizzata: GitHub Actions [run 555](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51943648589), completed/success sul commit `0f7b824537eafaf1ccc46d8d8edb05f1f91cfd9a`. La run ha superato import/parsing Godot 4.4.1, smoke test headless e regressione gameplay, compresi controlli sulle collisioni NPC e sul blocco input del protagonista. Il job ha completato import/parsing Godot 4.4.1, smoke test e regressione completa; sono inclusi i controlli su architrave, vetro, finestra e soglia del bar, con geometria della soglia derivata dal rettangolo porta condiviso. La run resta headless e non dimostra resa grafica, giocabilità in finestra, touch Android, ascolto audio o export.

La regressione copre controller e joystick, HUD compatto/landscape, Y-sort e 42 props in 14 famiglie, fasi ambientali, pavimentazione, ombre e pose, spritesheet, archivio e progressione fotografica, dialoghi, NPC interni, porte fisiche, episodi cinema/fiume, salvataggi e recupero backup, tutte e quattro le notifiche di ciclo di vita, sospensione e ripresa dei due player audio, interruzione del crossfade, quarto movimento, tre esiti e reazioni contestuali.

**Limiti delle evidenze:** CI headless non verifica resa grafica, giocabilità in finestra, collisioni percepite, layout su risoluzioni diverse, touch su dispositivo fisico, ascolto qualitativo o export Android/Windows. Non dichiararli verificati.

## Prossimo lavoro raccomandato

Seguire la roadmap in `DIREZIONE_E_ROADMAP_1_0.md`; non duplicare sistemi già presenti e non aggiungere nuovi luoghi o meccaniche.

1. **Fase 1 — Verità visiva e usabilità:** aprire il progetto con Godot 4.4.1 in finestra, percorrere tutti i sei luoghi e annotare problemi di navigazione, collisioni, sorting, scala, leggibilità e UI. Il materiale della porta del bar ha una regressione geometrica headless; il joystick ha prove di raggio nullo, proprietà del puntatore e reset (run 547); il blocco dei dialoghi e le collisioni strutturali sono coperti dalla run 550; le collisioni effettive contro NPC e confine sono interrogate dalla run 555. Nessuna di queste prove sostituisce la verifica visiva o il multitouch reale.
2. Correggere i difetti che impediscono il percorso principale; provare i viewport grafici e, se disponibile, il multitouch/sospensione su Android fisico.
3. **Fase 2 — Vertical slice:** rifinire la sequenza piazza/bar → esterno → camera oscura con un NPC, un dialogo, la fotografia 18:10, il riscontro, l'archivio e un soundscape ascoltato.
4. **Fase 3 — Storia completa:** story bible, matrice delle informazioni, archi del cast, collegamenti tra episodi e scena finale con tre conseguenze contenute.
5. **Fase 4–6:** estendere lo standard ai sei luoghi, rifinire UI/audio/prestazioni, poi esportare e verificare Android e Windows.
6. Aggiornare checklist e changelog con evidenze reali a ogni gate. CI headless non sostituisce test visivi o hardware.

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
