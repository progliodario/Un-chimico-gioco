# Direzione artistica 2D

## Obiettivo

Un 2D curato e leggibile, non una raccolta di schermate e non un blocco geometrico lasciato come risultato finale. La cittadina deve sembrare un posto attraversabile, con profondità, dettagli, silhouette riconoscibili e piccole animazioni che la rendono viva.

## Linguaggio visivo

- Prospettiva top-down leggermente inclinata, coerente in tutti gli ambienti.
- Illustrazione 2D dipinta, con texture leggere e bordi morbidi; evitare pixel art casuale o asset di stili incompatibili.
- Palette naturale e contenuta: verdi polverosi, pietra calda, legno, intonaci consumati, acqua grigio-verde.
- Accenti cromatici limitati per guidare lo sguardo: luce rossa della camera oscura, insegne, finestre illuminate.
- Dettagli quotidiani: tende, vasi, panni stesi, cartelli, panchine, biciclette, cavi, foglie, crepe e manifesti. Gli elementi mossi dal vento usano fasi diverse determinate dalla loro posizione, per evitare un ambiente che oscilla all'unisono; run 415 verifica le fasi.
- Ambienti leggibili anche su telefono: forme principali e porte devono essere riconoscibili a distanza.

## Costruzione degli ambienti

Ogni area deve essere composta da più livelli:
1. terreno e texture;
2. strade, marciapiedi e acqua;
3. edifici e architettura;
4. props e arredi;
5. personaggi e oggetti interattivi;
6. elementi in primo piano che possono passare davanti al personaggio.

Usare sorting per asse Y per far passare il personaggio dietro o davanti a alberi, arredi e parti degli edifici. Gli interni devono avere pavimenti, pareti, mobili e porte coerenti con l'esterno.

## Personaggi

- Protagonista con sprite direzionale a 4 direzioni, animazioni idle e camminata.
- NPC con silhouette e palette distinguibili; il foglio vettoriale corrente contiene regioni distinte per barista, fotografa e Marta.
- Ombre di contatto ellittiche, morbide e semi-trasparenti, collocate al punto d'appoggio e disegnate prima degli sprite; non devono coprire piedi o silhouette. La regressione headless verifica geometria a 12 vertici e ordine di disegno delle ombre (run 215), avanzamento della fase delle tende animate (run 221) e sincronizzazione dello stato della traccia fisica sul banco (run 261), non la resa visiva.
- Animazioni contenute ma espressive: respirazione, piccoli gesti, sguardi, attività quotidiane. Le micro-oscillazioni idle dei tre NPC hanno fasi sfalsate e un movimento laterale/rotazionale quasi impercettibile; run 415 verifica la logica, non la resa.
- Ombre leggere per ancorare i personaggi al terreno.

## Animazione ambientale

Non animare tutto. Dare movimento a pochi elementi significativi:
- acqua e riflessi;
- luce del proiettore e pulviscolo nel cinema;
- schermo di proiezione con tre stati visivi legati alla progressione della bobina, banda di scansione e lampo breve di transizione;
- luce rossa, superfici liquide e pulviscolo in sospensione nella camera oscura;
- foglie e rami;
- tende e panni;
- luci delle finestre;
- fumo o vapore;
- piccoli elementi di vita nel paese.

## UI e camera

- Camera che segue il personaggio con smoothing, senza ritardi eccessivi.
- HUD discreto e contestuale.
- Joystick touch e pulsante azione in aree laterali, non sopra il centro dell'azione.
- Testo e pulsanti leggibili su schermi Android piccoli.
- Il mondo deve restare il protagonista: la UI non deve sembrare un menu permanente.

## Regola di produzione

Il primo kit vettoriale originale è ora presente: protagonista a quattro direzioni con cicli di camminata, tre NPC differenziati con ombre di contatto ellittiche e 42 props ambientali in 14 famiglie (alberi, arredi, oggetti quotidiani, vegetazione, tessuti e segnaletica). La camera oscura dispone anche di un set dressing dedicato con pavimento, stampe, banco, ingranditore, vasche e stampa di lavoro; la luce di sicurezza pulsa lievemente, i bagni mostrano riflessi in movimento, particelle di polvere attraversano il fascio luminoso e un orologio analogico fermo sulle 18:10 richiama il motivo ricorrente della storia. La fase animata è verificata in headless (run 301 e 308), ma non il rendering in finestra. Il protagonista ha un lieve respiro idle e un rimbalzo contenuto sul passo; le ombre di contatto reagiscono appena al movimento (run 404 copre la logica). I tre NPC hanno micro-animazioni con fasi sfalsate tra loro (run 406 copre le fasi, non il rendering). I tre NPC hanno accessori illustrati distintivi sovrapposti allo spritesheet condiviso; quattro lampioni hanno piccoli aloni caldi animati (run 373 verifica identità e fase, non la resa in finestra). L'archivio espone una barra di sei tracce narrative e dispone le schede in verticale sotto 520 px; run 383 e 391 verificano conteggi e soglia, non la resa della UI. Le singole schede distinguono visivamente le tracce completate da quelle in corso; run 404 verifica lo stato logico. La stazione ha un tabellone degli orari con stato visivo legato alla scoperta della corsa delle 18:10; la casa mostra una busta e una ricevuta che si apre dopo il ricordo di Lidia (run 361 verifica gli stati, non il rendering). Il vecchio cinema ha un banco di proiezione con bobine in rotazione e un fascio luminoso con pulsazione e pulviscolo animati; lo schermo mostra tre stati narrativi sincronizzati alla bobina (run 342 verifica lo stato, non il rendering); il lungofiume ha una lastra fotografica illustrata che cambia con il puzzle. Entrambi sono placeholder di set dressing e richiedono ancora asset e verifica in finestra. I loop audio per cittadina, camera oscura e cinema sono originali, ma i livelli e il timbro richiedono ascolto su dispositivi reali. I props sono disegni procedurali originali e aumentano la densità dei luoghi, ma restano un primo kit: non sostituiscono fondali, architetture e materiali definitivi. È una base di pipeline, non la vertical slice finale: va osservato in finestra e su telefono, quindi calibrato in scala, ombre, silhouette e leggibilità. Le cinque facciate hanno ricevuto un primo passaggio di dettaglio comune (tetti, insegne, finestre, persiane, porte e soglie), ma sono ancora costruite con primitive procedurali e non sono arte finale. La piazza davanti al bar usa `art/plaza_paving.svg`, una texture vettoriale originale con pietre irregolari, fughe, variazioni tonali, usura, macchie d'umidità e dettagli minuti; `world.gd` la disegna nel perimetro trapezoidale già stabilito, senza cambiare collisioni o percorsi. La porta del bar è completata da un architrave in pietra illustrato `art/bar_lintel_stone.svg` (140×20), collocato sopra il vano esistente tramite `_building_door_lintel_rect()`; run 536 verifica caricamento, pixel, allineamento e proporzioni, senza modificare apertura o collisioni. La facciata del bar usa inoltre `art/bar_facade_plaster.svg`, un materiale originale di intonaco caldo con lavature, grana e abrasioni, applicato soltanto al bar e sovrapposto prima di disegnare finestre, porta e dettagli architettonici. La regressione della run 504 controlla il caricamento e le dimensioni di pavimentazione e intonaco; `art/bar_roof_tiles.svg` (384×48) è stata integrata sul solo tetto e validata dalla run 51930048234. `art/bar_door_wood.svg` (108×164) è applicata alla sola porta del bar; la run 51933201419 verifica caricamento, pixel, geometria dell'apertura e rapporto d'aspetto. `art/bar_window_glass.svg` (48×62) aggiunge vetro verde-grigio invecchiato alle finestre del bar; `art/bar_threshold_stone.svg` (140×14) riveste la soglia senza cambiare l'accesso. Le geometrie di porta e finestra sono centralizzate in helper dedicati e la regressione controlla dimensioni e proporzioni; run 51933510091 e 51933623595 superate. Tutte le prove sono headless: resa in finestra, scala percepita e integrazione con strade/props restano da verificare. Il disegno geometrico/procedurale del mondo resta un blockout tecnico.


## Standard di produzione per la 1.0

La direzione visiva completa, il gate della micro-area verticale e le regole audiovisive comuni sono definiti in `DIREZIONE_E_ROADMAP_1_0.md`. Questo documento specifica come tradurli in asset e ambienti.

Ordine di produzione:
1. fissare scala del personaggio, prospettiva, camera e scala degli oggetti;
2. definire una palette e un piccolo set di materiali riutilizzabili;
3. completare una micro-area con terreno, edificio, interno, props, protagonista, NPC e un'interazione;
4. validare leggibilità e sorting in finestra e su viewport mobile;
5. soltanto dopo produrre varianti e kit per gli altri luoghi.

Ogni asset deve avere una funzione leggibile a distanza e mantenere la stessa prospettiva. Evitare asset decorativi che competono con gli elementi interattivi. I disegni procedurali attuali sono placeholder di blockout: non sono un riferimento di qualità finale. Non produrre in massa sprite o tile prima di aver validato la micro-area.
