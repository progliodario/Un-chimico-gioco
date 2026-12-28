# Verifica del prototipo

Questa checklist distingue ciò che è presente nel codice da ciò che è stato eseguito. Una casella non va spuntata sulla base della sola implementazione.

## Presente nel repository

- [x] Progetto Godot 4.x e scena principale Node2D.
- [x] Interazione contestuale da tastiera E/Space per Windows, condivisa con il pulsante touch; run 658 verifica E, Space e l'esclusione del key repeat. Run 675 inietta un singolo evento fisico `E` nel flusso di input Godot e verifica che l'ingresso in camera oscura non attivi anche il tavolo fotografico. Prova headless, non sostituisce la verifica manuale su tastiera reale.
- [x] Apertura/chiusura dell'archivio con J su Windows, tramite lo stesso flusso di stato del pulsante HUD; run 660 verifica entrambi gli stati in headless. Prova manuale su tastiera reale ancora da eseguire.
- [x] Chiusura dell'archivio con Escape; run 670 verifica che il tasto richiami il flusso condiviso e ripristini input e HUD. Prova headless, non sostituisce la verifica manuale su tastiera reale.
- [x] Scelte narrative da tastiera 1/2/3; run 664 verifica le due opzioni della fotografa, gli esiti 2/3 del finale e il rifiuto della terza opzione quando non disponibile. Prova headless, non sostituisce la verifica manuale su tastiera reale.
- [x] Prossimità e interazione NPC limitate allo spazio fisico corretto; run 667 verifica il blocco dall'esterno. Run 674 verifica anche che il percorso effettivo di interazione interno non possa aprire un dialogo con un NPC appartenente a un altro luogo; run 675 copre la regressione completa. Prova headless, non dimostra l'esperienza visiva o la percezione del giocatore.
- [x] Mondo top-down continuo prototipale 3200×2200.
- [x] Player CharacterBody2D, input tastiera/touch, quattro orientamenti e camminata procedurale. Aggiunti respiro idle, piccolo rimbalzo del passo e risposta minima della scala dell'ombra; run 550 verifica l'azzeramento immediato di velocità e input touch durante i dialoghi, non il rendering.
- [x] Camera2D con smoothing.
- [x] Joystick virtuale touch e pulsante contestuale; run 547 verifica raggio nullo, ripristino normalizzato, proprietà esclusiva del dito, isolamento dei tocchi secondari, separazione mouse/touch e reset al cambio di focus. La prova è headless, non verifica il multitouch su hardware.
- [x] HUD adattivo per viewport stretti e landscape: suggerimento separato dai controlli touch, pannelli dialogo e pulsanti ridimensionati; regressione headless run 278. Run 635 verifica anche il polling di prossimità a 10 Hz, mantenendo immediate le chiamate esplicite dopo le interazioni.
- [x] Fondale procedurale con strade, edifici, vegetazione, acqua e ponti.
- [x] Tende da sole con leggero movimento al vento; fase animata verificata dalla regressione headless run 221. Run 635 controlla inoltre che il redraw delle props animate resti entro 30 Hz; la resa grafica resta da verificare in finestra.
- [x] Materiali illustrati iniziali della micro-area: pavimentazione `art/plaza_paving.svg` (880×310), intonaco bar `art/bar_facade_plaster.svg` (360×230), tegole `art/bar_roof_tiles.svg` (384×48), legno porta `art/bar_door_wood.svg` (108×164), vetro `art/bar_window_glass.svg` (48×62), soglia `art/bar_threshold_stone.svg` (140×14) e architrave `art/bar_lintel_stone.svg` (140×20). Run 504 valida piazza e intonaco; run 51930048234 valida tegole; run 51933201419 valida porta; run 51933510091 e run 51933623595 validano vetro, geometria della finestra e soglia; run 536 valida architrave e allineamento al vano porta. La resa in finestra resta da verificare.
- [x] Primo passaggio di dettaglio sulle cinque facciate: tetti stratificati, insegne, finestre con cornici/persiane, porte e soglie; implementato e importato in CI, resa visiva non ancora verificata.
- [x] Increspature e riflessi animati del fiume, implementati con un CanvasItem dedicato; run 635 verifica il budget di redraw a 30 Hz. La resa grafica resta da verificare in finestra.
- [x] Fascio del proiettore del cinema con pulsazione luminosa, pulviscolo animato e bobine in rotazione; run 325 e 332 verificano inizializzazione e avanzamento della fase, run 635 controlla il budget di redraw a 30 Hz, non il rendering in finestra.
- [x] Schermo del cinema con tre stati narrativi (sfocato, allineamento, proiezione della banchina), fori di trascinamento, banda di scansione e breve lampo di cambio fotogramma; run 342 verifica gli stati, run 350 la temporizzazione della transizione, non il rendering in finestra.
- [x] Tabellone della stazione illustrato: corsa 18:10 e scritta marginale che compare dopo la scoperta di `station_clue`; run 361 verifica lo stato, non il rendering.
- [x] Busta e ricevuta illustrate nella casa: la ricevuta emerge dopo `house_memory`; run 361 verifica lo stato, non il rendering.
- [x] Accessori distintivi per barista, fotografa e Marta sovrapposti agli sprite condivisi; run 373 verifica identità e avanzamento della fase, run 635 controlla il budget di redraw a 30 Hz, non la resa visiva.
- [x] Quattro aloni caldi animati attorno ai lampioni principali; run 373 verifica presenza e avanzamento della fase, run 635 controlla il budget di redraw a 30 Hz, non il rendering.
- [x] Collisioni per confini, edifici, arredi e corso d'acqua; run 626 verifica con `test_move()` che entrambi i ponti siano attraversabili e che acqua e argini blocchino i passaggi fuori ponte; run 629 estende il controllo in entrambe le direzioni. Prova headless, non sostituisce il percorso manuale.
- [x] Sei punti d'interesse e primi interni.
- [x] Interazione con NPC negli interni e uscita vincolata al vano porta; run 560 verifica fisicamente centro e stipiti di tutti e cinque gli ingressi e la soglia logica di uscita. Run 565 esercita le transizioni complete ingresso/uscita per i cinque interni e la persistenza dello stato esterno. Run 568 estende `test_move()` all'attraversamento fisico bidirezionale dei cinque vani, con stipiti bloccanti fuori asse. Run 614 ripete la prova sul percorso di transizione end-to-end; run 617 verifica gli stipiti fuori asse in entrambe le direzioni; run 619 verifica che l'azione ESCI sia disponibile soltanto nella fascia centrale compatibile con la capsula del protagonista; run 626 aggiunge attraversabilità dei due ponti e blocco fisico dell'acqua fuori dai ponti. Run 572/576 verificano il ripristino di stanza e posizione interna in una nuova istanza; run 574/578 verificano uscita esplicita E/ESCI e pulsante contestuale. Run 585 aggiunge validazione dei punti di ripresa interna e verifica del corridoio centrale del cinema, lasciato libero da sedute e collisioni. Prove headless, non sostituiscono il percorso manuale.
- [x] Set dressing illustrato della camera oscura e stampa sincronizzata con la sequenza; aggiunte pulsazione della luce di sicurezza, increspature/riflessi dei bagni e particelle di polvere in movimento e orologio fermo sulle 18:10. Run 301 e run 308 verificano l'avanzamento della fase ambientale; run 316 verifica import/parsing e regressione dopo l'aggiunta dell'orologio. Nessuna di queste run verifica il rendering visivo.
- [x] Tre NPC con sprite distinti, idle, ombre di contatto ellittiche e dialoghi multi-battuta; Marta è interagibile nella sala d'attesa. Le fasi idle sono sfalsate; piccoli spostamenti laterali e rotazioni quasi impercettibili aggiungono variazione; run 406/415 verificano la logica, non la resa grafica.
- [x] Ombra ellittica del protagonista e dei tre NPC, con geometria e ordine di disegno controllati dalla regressione headless.
- [x] Quarto movimento narrativo: sblocco condizionale al banco, tre scelte per il destino dell'archivio, scheda illustrata e decisione persistente non ripetibile.
- [x] Le tre scelte finali hanno miniature d'archivio specifiche: stampe selezionate per la condivisione, buste per la restituzione, scatola per la custodia. La run 688 verifica la corrispondenza fra stato e tipo di illustrazione; la run 689 verifica anche che ognuna delle tre scelte aggiorni la relativa traccia fisica sul banco. Entrambe sono prove headless: la resa grafica resta da verificare in finestra.
- [x] Traccia fisica della scelta finale sul banco della camera oscura, sincronizzata con il salvataggio e ripristinata all'avvio; run 261. Il test headless verifica lo stato, non la resa grafica.
- [x] Scelta della fotografa: mostrare o tenere la stampa, appunti e conseguenza testuale persistente.
- [x] Blocco del movimento durante le conversazioni.
- [x] Sequenza fotografica in tre fasi: preparazione, sviluppo, fissaggio.
- [x] Secondo episodio nel cinema: allineamento della pellicola, proiezione, appunto persistente e scheda archivio; test headless superato.
- [x] Terzo episodio al lungofiume, sbloccato dal cinema: lastra ambientale illustrata, recupero e allineamento al riflesso, appunto persistente e scheda archivio; test headless superato. La resa grafica resta da verificare in finestra.
- [x] Tre loop audio originali caricabili, uno per cittadina/camera oscura/cinema; test headless su WAV, sample rate e dimensione superato. Run 639 verifica inoltre che entrambi i player del crossfade si sospendano e riprendano su perdita/ripristino del focus. Ascolto qualitativo e livelli su dispositivi reali ancora da verificare.
- [x] Dialoghi contestuali dopo la bobina del cinema e la lastra del lungofiume, senza chiudere l'interpretazione: run 172, commit `27e0b5fd435ae44e6ccc921e145a3f4f78331468`, completed/success. [Apri il run](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51873668781).
- [x] Archivio fotografico illustrato con schede narrative progressive e appunti consultabili nella stessa interfaccia. Rimossi il contatore globale 0/6, la barra di completamento e le etichette da checklist sulle singole schede; la regressione verifica che non ricompaiano e continua a coprire stati e completezza semantica delle schede. La regressione run 645 verifica modalità lettura e protezione dai conflitti con dialoghi; run 649 aggiunge l'occultamento temporaneo dei controlli, con ripristino alla chiusura; run 651 verifica il pulsante CHIUDI interno; run 653 copre anche la notifica Android Indietro. Sotto 520 px le schede si dispongono in verticale (run 391/655); run 626 verifica lo scroll condiviso per schede e appunti. Le prove sono headless: la leggibilità grafica resta da verificare in finestra.
- [x] Tassonomia epistemica dell'archivio: schede etichettate OSSERVATO, RACCONTATO, ANNOTATO e NON VERIFICATO; la testimonianza della fotografa sul cestino è attribuita come riconoscimento personale e il collegamento tra bobina e riflesso resta esplicitamente non dimostrato. Le note di lavoro distinguono fonti e scelte; i salvataggi legacy ambigui non vengono promossi a fatti e le vecchie note delle due scelte fotografiche non vengono duplicate. GitHub Actions [run 696](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52197302642), completed/success sul commit `d6e17d2aa7e9a25cb459e67cdca474293cacfdb2`. La prova è headless: chiarezza, gerarchia e leggibilità delle etichette restano da verificare in finestra e con giocatori nuovi.
- [x] Completezza e provenienza delle schede: la memoria di Marta conserva sia il ricordo dei due panini sia l'attesa «da quella parte», attribuendoli a lei e non al registro; la stampa in sviluppo menziona anche la figura già visibile nel rivelatore. GitHub Actions [run 698](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52197787509), completed/success sul commit `aa2c5b5c38398efcd8f3e8e18ab5ef92108ed1b9`. Verifica headless: non dimostra chiarezza per il giocatore né resa grafica.
- [x] Semantica della scelta di restituzione: scheda finale, nota d'archivio e reazioni di barista, Marta e fotografa descrivono buste preparate per destinatari attendibili, senza affermare che le fotografie siano già state spedite o consegnate. GitHub Actions [run 702](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52198135239), completed/success sul commit `9dfafbc14436a26c93230b09dc36cacf32ca5ead`. Verifica headless, non sostituisce la prova narrativa con giocatori.
- [x] Epiloghi coerenti con il perimetro delle scelte: la condivisione dichiara una selezione autorizzata o non identificativa; la restituzione distingue i destinatari sostenuti da elementi attendibili dai materiali ancora in custodia. GitHub Actions [run 704](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52198374354), completed/success sul commit `78d61dc2ddb6f946e06f985196ea8b3edc35a854`. Verifica headless: non sostituisce la valutazione di comprensione e tono con giocatori.
- [x] Cadenza del redraw ambientale: schermo del cinema, ricevuta della casa e tabellone della stazione aggiornano lo stato a ogni frame ma accodano il disegno al massimo a 30 Hz; gli aggiornamenti di stato espliciti restano immediati. GitHub Actions [run 710](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52202953317), completed/success sul commit `8ee2a1ff9976223c674b59f4a57555b0dbc596cb`. È una verifica della logica di scheduling, non una misura degli FPS o del costo grafico su Android.
- [x] Catena camera oscura → stazione → casa, con riferimento a Lidia.
- [x] Y-sort e 42 props ambientali separati, in 14 famiglie visive (alberi, panchine, lampioni, fioriere, biciclette, bacheche, cassette postali, casse, cestini, tende, aiuole, staccionate, fili per il bucato e segnaletica). Alberi, fioriere, tende e bucato usano fasi animate deterministiche legate alla posizione; run 415 verifica che le fasi non siano sincronizzate, non il rendering.
- [x] Salvataggio locale ConfigFile e autosave periodico.
- [x] Schema v1, validazione dei dati caricati e protezione da versioni future non supportate; run 600 aggiunge test per stage fuori intervallo, scelte non ammesse, flag con tipo errato, preservazione di schema futuro e file corrotto senza backup; run 604 copre anche schema non intero, identificativo stanza non testuale e flag dialogo non booleani; run 607 verifica che gli appunti non testuali vengano scartati; run 609 verifica che uno schema salvato come stringa blocchi le scritture e resti intatto; run 612 verifica i limiti di 100 appunti e 2.000 caratteri. Run 611 ha fallito una volta sul test preesistente di ripristino posizione interna; run 612 è passata dopo l'aggiunta di diagnostica, senza una causa certa per il primo fallimento.
- [x] Salvataggio immediato su sospensione app, perdita focus, chiusura finestra e richiesta Android di ritorno/uscita; test headless di tutte e quattro le notifiche.
- [x] Scrittura temporanea, copia `.bak`, recupero da salvataggio corrotto e conservazione del backup dopo una nuova scrittura: test headless superato nella run 132. Run 598 verifica inoltre che uno schema futuro non venga sovrascritto e run 600 che un file corrotto senza backup resti intatto.
- [x] Workflow GitHub Actions con Godot 4.4.1.
- [x] Test headless per controller, joystick, dialoghi, progressione, scelte e persistenza.

## Verifiche effettivamente eseguite

- [x] Pipeline headless completa rieseguita sullo snapshot documentale `a1bb6e1ea36d7490408913a009e4e8089ea9b2bf`: GitHub Actions [run 680](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52184644415), completed/success. Import/parsing Godot 4.4.1, smoke test di avvio e regressione sequenza fotografica/salvataggi completati. Il commit non modificava codice di gioco; il risultato conferma la validità della pipeline esistente, non aggiunge una nuova prova visiva o hardware.
- [x] La stessa pipeline era stata completata sul precedente snapshot narrativo `a657da5cfc7836d8669667871624afb3580a7206` (run 679); la nuova run 680 include le specifiche meccaniche riallineate.

- [x] Coerenza tra spazio NPC e callback d'interazione: GitHub Actions [run 675](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52175660228), completed/success sul commit `b32ac62ab7a986e09bc8194135318dac66d09238`. Il test colloca intenzionalmente un NPC fuori dal proprio ambiente e verifica che non parta un dialogo; poi inietta un singolo evento `E` con `Input.parse_input_event()` e controlla che l'ingresso in camera oscura non avanzi anche la sequenza fotografica. Run 674 ([dettaglio](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52175429495)) ha validato per prima la correzione NPC. Prove headless, non verificano il feeling su tastiera reale o la resa in finestra.

- [x] Collisioni fisiche, ripresa interna e corridoio cinema: GitHub Actions [run 596](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51985279185), completed/success sul commit `3a2d2ca421ef88898812a2f9ad55b773a34315e0`. Import/parsing Godot 4.4.1, smoke test e regressione gameplay superati. Oltre a NPC, confine occidentale e cinque vani attraversabili in entrambe le direzioni, la regressione verifica che un salvataggio con stanza interna e posizione esterna venga recuperato al punto d'ingresso del locale; controlla inoltre che il corridoio centrale del cinema sia libero da collisioni. Prova headless del motore fisico, non percorso manuale in finestra.

- [x] Transizioni complete dei cinque interni: GitHub Actions [run 565](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51950687066), completed/success sul commit `ade7fe778fa16f62f68fc153003d829327cc3386`. La regressione entra in camera oscura, bar, stazione, casa e cinema tramite hotspot, verifica `current_room` e la posizione interna, simula il raggiungimento dell'uscita e controlla posizione esterna e persistenza di `current_room` vuoto. Run 568 aggiunge il test fisico bidirezionale dei cinque vani. Prove headless, non percorso manuale in finestra.

- [x] Blocco del movimento durante i dialoghi e struttura collisioni NPC: GitHub Actions [run 550](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51943219706), completed/success sul commit `627613018843fa2c654414c243be88f407a4a3f8`. Import/parsing Godot 4.4.1, smoke test e regressione gameplay superati. Verificati collision shape circolari da raggio 12 sul layer del mondo, maschera collisioni del protagonista, azzeramento immediato della velocità e rifiuto dei nuovi input touch mentre il dialogo è attivo. Verifica headless/strutturale, non prova fisica in finestra.

- [x] Proprietà del puntatore nel joystick virtuale: GitHub Actions [run 547](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51935657078), completed/success sul commit `051e6302509ce22a5e8c3af02f4997a3522ce605`. Import/parsing Godot 4.4.1, smoke test e regressione gameplay superati; testati dito proprietario, input secondario, rilascio, conflitto mouse/touch e perdita focus. Verifica headless, non prova su dispositivo.

- [x] Robustezza del joystick virtuale durante il layout iniziale: GitHub Actions [run 542](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51935141181), commit `75210edd6871f9bc8331ef0d9126165ec2ee06d7`, completed/success. Import/parsing Godot 4.4.1, smoke test e regressione gameplay superati; il test controlla il caso a dimensione zero e la normalizzazione dopo il layout. Verifica headless, non prova multitouch su dispositivo.

- [x] Geometria della soglia del bar centralizzata in `_building_door_threshold_rect()`: run 539, commit `9ec560aa73a96f2c068fda89e3ef80304b32807e`, completed/success. Il test controlla posizione, dimensioni 70×7 e rapporto d'aspetto 10:1 della texture 140×14. Import/parsing, smoke test e regressione gameplay superati; verifica headless, non visiva.


- [x] Architrave in pietra della porta del bar: GitHub Actions [run 536](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51934125360), commit `7ebc7832025aabaa2cade281d5c6b9043f85fd71`, completed/success. Import/parsing Godot 4.4.1, smoke test e regressione; caricamento SVG 140×20, pixel centrale, allineamento del rettangolo 70×10 sopra il vano porta e rapporto d'aspetto. Verifica headless, non visiva.


- [x] Vetro e soglia in pietra del bar: GitHub Actions [run 533](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51933623595), commit `81d67559acbd71b6e38cb405d674f011dcf8c110`, completed/success. Import/parsing Godot 4.4.1, smoke test e regressione completa; controllati caricamento e pixel centrali delle texture 48×62 e 140×14, geometria 48×62 della finestra e rapporto d'aspetto del vetro. Headless, non prova la resa visiva.
- [x] Vetro invecchiato del bar: GitHub Actions [run 528](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51933510091), commit `c0ba2a17aa923013cf4f0e130e5993829d0afd60`, completed/success. Import/parsing, smoke test e regressione; caricamento, dimensioni e pixel centrali del materiale. Headless, non prova la resa visiva.

- [x] Materiale della porta del bar: import/parsing Godot 4.4.1, smoke test e regressione completa, inclusi caricamento SVG, pixel centrale opaco, rettangolo d'apertura (54×82 in posizione prevista) e rapporto d'aspetto non deformato; GitHub Actions [run 524](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51933201419), commit `4dceba6c4a8a0ea61aa3d6b1bafb52ce7284a310`, completed/success. La prova è headless e non dimostra la resa visiva.

- [x] Import/parsing, smoke test e regressione completa dopo la correzione del nome `draw_ellipse` e l'introduzione di `art/plaza_paving.svg`: GitHub Actions [run 490](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51926221955), commit `47077302b6232fef8dbd5ea248982b4ad3e531dd`, completed/success. Il job ha completato tutti e quattro gli step; la run headless non verifica rendering o hardware.

- [x] Reflow dell'archivio quando il viewport attraversa la soglia 520 px: le schede passano da righe affiancate a disposizione verticale e tornano al layout largo senza perdere fotografia o note. Regressione headless GitHub Actions [run 714](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52207313677), commit `de27e54d33f9265a3647c8f2c830995f0c8c5228`. Verifica il cambio di struttura dei contenitori, non la leggibilità grafica effettiva.
- [x] Breakpoint HUD compatto portato a 760 px e geometrie di titolo/archivio, hint/joystick/azione e pannello dialogo verificate su 14 viewport: GitHub Actions run 473, commit `05876a77c460d37e67a297e880fcb40ca8b4b0df`, completed/success. [Apri la run](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51923677583). La prova controlla geometrie e sovrapposizioni; non verifica rendering, leggibilità tipografica, touch reale o il percorso in finestra.
- [x] Baseline gameplay: GitHub Actions run 452 sul commit `8fd378132642de2460ebb64107a5ab7cf7e58cb0`, completed/success. [Apri la run](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51889896107).
- [x] Revisione documentale della roadmap e handoff, con nuova regressione completa: GitHub Actions run 464 sul commit `9632e102622e34321aa3d251ee21a8060bee9900`, completed/success. [Apri la run](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51890493745).
- [x] Import/parsing, smoke test e regressione completa sul commit documentale `f7c250b1d36f91c20f2519e04f465964db099086`: GitHub Actions run 421, completed/success. La run verifica il contenuto della repository a quel commit, non aggiunge una prova visiva o hardware. [Apri la run](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51888538684).
- [x] Micro-gesti idle NPC e fasi deterministiche non sincronizzate dei props ambientali: GitHub Actions run 415, commit `d9acba8430b373a6ce96a65950b304904d5fac0f`, completed/success. [Apri la run](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51888398088). La verifica controlla logica e fasi, non il rendering.
- [x] Crossfade soundscape a due player: import/parsing, smoke test e regressione gameplay GitHub Actions run 289, commit `d28820b06661978d549708663daf360eb97f4c0b`, completed/success. [Apri la run](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51881231810). Il test headless non verifica l'ascolto o il mix.
- [x] Import/parsing Godot 4.4.1 in CI.
- [x] Layout HUD compatto e landscape: test delle distanze tra titolo/archivio e suggerimento/controlli touch; GitHub Actions run 278, commit `02b72d6a0a8154b3c189679fc2af2b34d9a88c7d`, completed/success. [Apri la run](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51880985457). La run 277 precedente è fallita per un difetto introdotto nel refactoring, poi corretto.
- [x] Quarto movimento: gating, flusso dialogo, tre esiti, scheda archivio, persistenza e blocco della ripetizione; GitHub Actions run 235, commit `3477747c601f1aa119606b4a7e7f8ae5e78261df`, completed/success. [Apri la run](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51879889964).
- [x] Reazioni contestuali di barista, Marta e fotografa a ciascuno dei tre esiti finali: nove combinazioni verificate nella GitHub Actions run 248, commit `2481cc18ff228d8f6131b6563de143de7c8ffdd2`, completed/success. [Apri la run](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51880141554).
- [x] Sincronizzazione della traccia fisica sul banco con la scelta persistente: GitHub Actions run 261, commit `d1589e98a9a220f084dcf721fdd54071ca0da47f`, completed/success. [Apri la run](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51880325955). La resa grafica resta da verificare in finestra.
- [x] Fase animata delle tende da sole e regressione gameplay: GitHub Actions run 221, commit `d412661e4e154ea7bf8440d0beeb81e7cc507682`, completed/success. [Apri la run](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51879516236).
- [x] Geometria della pavimentazione della piazza e presenza del passaggio di disegno: GitHub Actions run 195, commit `31ea1d526bef66e6b0ac048789cf314e2623eb31`, completed/success. [Apri la run](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51876128683).
- [x] Smoke test headless di avvio per 5 frame.
- [x] Test automatico headless della sequenza fotografica e dei dati salvati. La run 647 isola il fixture di ripresa da stanza interna senza posizione dal primo tick fisico, verificando il fallback prima dell'eventuale movimento.
- [x] Test controller direzionale, idle/camminata, diagonale e quattro orientamenti.
- [x] Test joystick: dito proprietario, multitouch, rilascio e perdita focus.
- [x] Test Y-sort, conteggio esatto dei 42 props e presenza delle 11 nuove tipologie ambientali; run 185, commit `5e94262846f09f5c681d4e99473402d20987a1f5`, completed/success. [Apri il run](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51875004776).
- [x] Test di inizializzazione e avanzamento della fase delle increspature animate; run 187, commit `aaaf961a79c3e287fddbeed7bc01ae4567350fbf`, completed/success. Il test headless non verifica il rendering delle onde. [Apri il run](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51875217994).
- [x] Test archivio, indizi stazione/casa, Marta, dialoghi catalogati e persistenza.
- [x] Test dialoghi multi-battuta, blocco/sblocco movimento, NPC interni e progressione del dialogo di Marta.
- [x] Test entrambe le scelte della fotografa, appunti, persistenza e conseguenza nella stazione.
- [x] GitHub Actions run 138: commit `864709d766ddde9d9f64370666764e908da5a53b`, stato completed/success, workflow Godot 4.4.1, inclusi i test delle schede archivio. [Apri il run](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51869623773).
- [x] Ombre di contatto: geometria a 12 vertici e ordine di disegno sotto gli sprite verificati nella GitHub Actions run 215, commit `4ccc4fc16756f0c6531b89cd477a77d132260404`, completed/success. [Apri la run](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51879409077). La resa resta da osservare in finestra.
- [x] Spritesheet protagonista/NPC, caricamento, animazione direzionale e sprite distinti: GitHub Actions run 139, commit `b6fa3d880e9a9f9a65c7b4cbe9f38dd7978e5d99`, completed/success. [Apri il run](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51869793108).
- [x] Marta: interazione nella stazione, dialogo che cambia dopo la scoperta nella casa, scheda archivio e persistenza: run 143, commit `e2e6ae652ceac355b2aabd2a58445e166f660df2`, completed/success. [Apri il run](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51870069903).
- [x] Catalogo dialoghi, uscita da porte fisiche e regressione della sequenza fotografica: run 153, commit `9eb291ff95e4cf14ff399ef32bb87c4c6d49692b`, completed/success. [Apri il run](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51871011653).
- [x] Secondo episodio fotografico nel cinema, sblocco archivio e persistenza: run 156, commit `54b8f79cf3e034aa48becc930ae0ad8b8d4cb2ab`, completed/success. [Apri il run](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51871351802).
- [x] Risorse audio ambientali e selezione contestuale: run 159, commit `4e697b559f5fe2054d2035d270df43251006b92e`, completed/success. [Apri il run](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51871681948).
- [x] Ciclo di vita dei soundscape: notifiche reali di pausa/ripresa e perdita/ripristino focus, salvataggio della posizione durante la sospensione e interruzione sicura del crossfade a due player; GitHub Actions run 641 e 642, commit `4c494dec64bca1fd64dbc306fb6169b9908431ed` e `3f867686a5b96c79c8b43ad826c0e81c07336fb4`, entrambe completed/success. La prova headless non sostituisce ascolto, mix o verifica su Android fisico.

## Da verificare manualmente o su hardware

- [ ] Aprire il progetto in finestra grafica e osservare il gameplay.
- [ ] Su Windows, verificare in finestra che una sola pressione fisica di `E` produca una sola interazione e non salti una battuta o una fase.
- [ ] Verificare collisioni percepite, velocità, diagonali e navigazione.
- [ ] Verificare porte, ingressi/uscite e attraversamento dei due ponti.
- [ ] Verificare NPC, distanze di interazione e blocchi di movimento.
- [ ] Verificare layout UI su 16:9, 20:9 e finestre ridimensionate.
- [ ] Verificare joystick e pulsante azione in multitouch su Android fisico.
- [ ] Verificare sospensione/ripresa dell'app e recupero input su Android fisico (la copertura headless delle notifiche non sostituisce questa prova).
- [ ] Verificare salvataggio e ripristino in una sessione reale, inclusi dati assenti/corrotti.
- [ ] Verificare resa visiva della sequenza fotografica e dei dialoghi.
- [ ] Generare ed eseguire una build Windows.
- [ ] Generare, installare ed eseguire una build Android.
- [ ] Misurare prestazioni su un dispositivo Android di fascia media scelto come riferimento.

### Esito dell'ambiente di lavoro — 2026-12-27

Nessuna prova grafica è stata eseguita in questa sessione: nel container non era presente un eseguibile Godot 4.4.1 e il display locale non era raggiungibile. Le run 674–675 sono esclusivamente headless. La casella della verifica in finestra resta quindi non selezionata.

## Non ancora presenti / limiti

- La grammatica fotografica comune ai tre episodi non è ancora approvata con playtest: i gesti attuali sono prototipi e devono essere valutati per comprensibilità, feedback e recuperabilità.
- Il contatore globale e le etichette di completamento dell'archivio sono stati rimossi dal runtime; la regressione impedisce la loro reintroduzione. Le schede distinguono ora fatti osservati, testimonianze attribuite, annotazioni e collegamenti non verificati; la regressione controlla anche la gestione prudente delle note legacy. La condivisione finale esplicita limiti di consenso e identificazione nei dialoghi dei tre personaggi e nella scheda d'archivio; la regressione controlla entrambi i vincoli. Resta aperta la verifica visiva e di usabilità in finestra per valutare se le schede funzionino davvero come oggetto diegetico.
- La durata 2–3 ore, la chiarezza della posta narrativa e la distinzione tra fatto/testimonianza/interpretazione devono essere confermate con playtest; non sono prove tecniche già eseguite.
- Il mondo e gli edifici restano un blockout geometrico/procedurale, non la direzione artistica finale; la pavimentazione della piazza e il nuovo kit di props aumentano la densità e la leggibilità, ma non sostituiscono la produzione di fondali e architetture definitive.
- È presente un primo kit vettoriale originale per protagonista e NPC; scala e resa vanno verificate visivamente.
- L'archivio fotografico ha schede illustrate, ma non è ancora una raccolta di fotografie dipinte definitive.
- Sono presenti tre NPC provvisori, non il cast definitivo.
- La catena 18:10/Lidia, la bobina del cinema e la lastra del lungofiume sono tre episodi prototipali, non la storia completa.
- Non è ancora implementato un arco completo nei sei luoghi; il quarto movimento ha una prima scelta interattiva, ma non una scena finale rifinita.
- Mancano ulteriori puzzle fotografici, archi completi dei personaggi e la storia completa; i tre soundscape originali hanno ora crossfade implementato, ma non sono stati ascoltati/mixati su hardware. Mancano musica, opzioni e rifinitura.
- Non risultano prove visive in finestra, test Android fisico o export Windows/Android.

## Stato della progettazione narrativa

- [x] Proposta preliminare documentata in `BIBLE_NARRATIVA_PRELIMINARE.md`: incarico affidato dalla fotografa, chiusura per fine attività/mancato rinnovo, catalogazione dei materiali e mandato circoscritto sulla destinazione dell'archivio non reclamato.
- [ ] Integrazione dell'incarico nell'apertura e nei dialoghi di gioco.
- [ ] Verifica con nuovi giocatori della comprensione del mandato, della distinzione tra osservato/raccontato/interpretato e dei limiti di condivisione delle fotografie.
- [ ] Revisione delle tre opzioni finali per garantire che non implichino pubblicazione indiscriminata di immagini private.

La prima voce è una decisione di progettazione documentata, non una funzionalità runtime. Le altre restano aperte e non sono verificate.

## Verifica documentale automatizzata

- [x] Prima esecuzione della workflow `.github/workflows/docs-validation.yml`: GitHub Actions [run 2](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52185465902), completed/success.
- [x] Prima esecuzione Godot dopo la separazione: GitHub Actions [run 683](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52185465938), completed/success. La suite ha completato download Godot 4.4.1, import/parsing, smoke test e regressione fotografica/salvataggi.
- [x] Regressione aggiornata sul commit `398d86372c05f23e0e567d6ffd7f6b17edb1c1ad`: GitHub Actions [run 685](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52186716067), completed/success. Verifica assenza del contatore/barra/status checklist e presenza dei limiti di consenso/identificazione nelle reazioni finali.

La verifica documentale controlla collegamenti Markdown locali e immagini; non sostituisce parsing, test headless o prove visive. Le modifiche solo testuali non fanno scaricare Godot; codice, scene, asset e workflow conservano la suite automatica. Entrambe le nuove regole di attivazione sono state verificate dalle run indicate.

## Regola per aggiornare la checklist

Ogni voce verificata deve indicare un'evidenza riproducibile: run CI e commit per headless, procedura e dispositivo per test manuali, nome/versione dell'artefatto per export. Non trasformare una voce in [x] perché il codice sembra corretto. La roadmap e i gate di fase sono in `DIREZIONE_E_ROADMAP_1_0.md`.


## Ultima verifica automatizzata

- GitHub Actions [run 715](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52207409632), completed/success sul commit `2ff68404a23986560fca35569132ce24c645965a`: import/parsing Godot 4.4.1, smoke test headless e regressione fotografica/salvataggi completati. La suite include il nuovo controllo del reflow dell'archivio introdotto nella run 714.
- Nel controller del protagonista è stata rimossa l'invalidazione canvas per-frame (`queue_redraw`) insieme all'override `_draw()` vuoto: animazioni e ombra sono gestite da nodi figli autonomi. La run 715 conferma l'assenza di regressioni nella suite, ma non misura FPS o frame time.
