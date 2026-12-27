# Direzione di prodotto e roadmap 1.0 — La luce latente

> **Documento guida e piano di produzione vincolante.** Definisce cosa stiamo costruendo, in quale ordine, con quali criteri di qualità e quali prove servono per dichiarare conclusa una fase. Il documento non è una lista di desideri né una previsione di date. In caso di conflitto, questa direzione governa il perimetro; `CONTESTO_PER_NUOVE_CHAT.md` descrive lo stato tecnico osservato; `VERIFICA_PROTOTIPO.md` registra le evidenze; i documenti specialistici descrivono come realizzare i singoli contenuti.

## 1. Mandato del progetto

**La luce latente** è un'avventura narrativa 2D top-down, single-player, ambientata in una cittadina italiana di provincia contemporanea ma sospesa nel tempo. Una camera oscura sta per chiudere. Il protagonista riceve un incarico temporaneo: riordinare negativi, provini, fotografie e appunti lasciati nell'archivio. Seguendo le immagini e incontrando le persone che vi sono legate, scopre frammenti di vite, ricordi discordanti e relazioni rimaste in sospeso.

> *Posso riportare alla luce un'immagine, ma non posso decidere cosa significhi per chi la guarda.*

La fotografia è una pratica concreta e una metafora. Sviluppare un'immagine non equivale a possedere tutta la verità; ricostruire un evento non autorizza a decidere al posto delle persone coinvolte.

### Promessa al giocatore

Il giocatore deve:
1. abitare e attraversare un luogo piccolo ma coerente;
2. imparare gesti fotografici semplici e significativi;
3. osservare dettagli che cambiano la lettura di immagini già viste;
4. ascoltare persone con ricordi e interessi differenti;
5. collegare indizi senza essere spinto verso una soluzione investigativa unica;
6. compiere poche scelte comprensibili e ritrovarne le conseguenze;
7. concludere una storia compiuta, anche se alcune domande restano aperte.

### Posizionamento e vincoli di prodotto

| Aspetto | Decisione |
|---|---|
| Genere | Avventura narrativa, esplorazione e puzzle ambientali leggeri |
| Visuale | 2D top-down leggermente inclinata |
| Struttura | Cittadina compatta, semi-open-world, con continuità fisica tra esterni e interni |
| Piattaforme | Android prioritario; Windows supportata |
| Orientamento Android | Orizzontale come riferimento primario |
| Durata obiettivo | Circa 2–4 ore per una prima partita |
| Motore | Godot 4.x / GDScript; CI attuale su Godot 4.4.1 |
| Pubblico/tono | Esperienza contemplativa, accessibile, con curiosità e progressione costante |
| Modalità | Singolo giocatore, offline |

Non è un simulatore fotografico, un gestionale, un gioco investigativo poliziesco o un walking simulator privo di interazioni. Il ciclo fondamentale è **esplorare → osservare → sperimentare → collegare → parlare → scegliere → vedere una conseguenza**.

## 2. Pilastri non negoziabili

1. **Un luogo, non un menu.** Si attraversano strade, piazza, rive, ponti e porte fisiche; i luoghi non sono destinazioni selezionate da una lista.
2. **La curiosità guida.** Indizi e taccuino aiutano a ricordare, ma non sostituiscono osservazione e orientamento.
3. **La fotografia produce significato.** Ogni episodio deve avere un gesto riconoscibile e far emergere un'informazione, una domanda o una scelta.
4. **Le persone non sono enigmi.** I personaggi hanno desideri, contraddizioni e vita quotidiana. Ricordi discordanti non implicano automaticamente una menzogna.
5. **Scelte poche, leggibili e ricordate.** Le conseguenze sono percepibili, ma non generano alberi narrativi ingestibili.
6. **L'atmosfera è parte del racconto.** Luce, suono, animazioni, composizione e oggetti hanno funzione narrativa.
7. **Leggibilità e accessibilità prima dell'effetto.** Testo, controlli e interazioni devono essere comodi su schermi piccoli e su Windows.
8. **Qualità sopra quantità.** Una piccola area rifinita vale più di molti luoghi vuoti o di sistemi aggiunti per curiosità tecnica.
9. **Ambiguità intenzionale, non confusione.** Il giocatore può non conoscere la verità, ma deve capire cosa ha fatto, cosa ha scoperto e perché può scegliere.

Ogni nuova feature deve rafforzare almeno un pilastro, restare entro la durata obiettivo e non introdurre manutenzione sproporzionata.

## 3. Perimetro 1.0 e controllo dello scope

### Incluso nella 1.0

- Una cittadina compatta, continua e liberamente esplorabile.
- Sei poli già definiti: camera oscura/laboratorio, piazza e bar, vecchia stazione, casa dimenticata, lungofiume e ponti, vecchio cinema.
- Interni essenziali ma realmente attraversabili e coerenti con gli esterni.
- Un protagonista e un cast ristretto di circa 3–5 personaggi ricorrenti.
- Una storia principale completa in quattro movimenti, con inizio, sviluppo, svolta e conclusione.
- Più episodi fotografici, ciascuno con grammatica comprensibile e risultato narrativo.
- Dialoghi brevi, scelte mirate e conseguenze persistenti ma finite.
- Archivio/taccuino illustrato per immagini, appunti e connessioni.
- Salvataggio affidabile, ripresa e gestione delle interruzioni.
- Direzione artistica 2D coerente, animazioni essenziali, soundscape e musica originale o correttamente licenziata.
- UI adattiva, controlli touch e tastiera, opzioni essenziali.
- Build Android e Windows realmente esportate e provate.

### Escluso, salvo revisione esplicita

- Combattimento, armi, salute, nemici o stealth.
- Crafting, raccolta risorse, inventario generico o economia complessa.
- Mondo aperto enorme, generazione procedurale di contenuti o simulazione di una città viva.
- Multiplayer, online, account, cloud save o backend.
- Alberi di dialogo enormi e finali in numero incontrollato.
- Simulazione chimica/fotografica scientificamente rigorosa.
- Quest log generico, waypoint continui o HUD invasivo.
- Doppiaggio completo come requisito iniziale.
- Nuovi luoghi, collezionabili o sistemi che non risolvano un problema dimostrato.

### Regola per valutare una nuova idea

Una proposta entra nel perimetro soltanto se:
- serve direttamente un pilastro o un requisito di release;
- migliora un'esperienza già prevista, invece di aprire un nuovo filone;
- ha costo e casi limite comprensibili;
- non ritarda un gate critico;
- può essere testata e mantenuta con le risorse del progetto.

In caso contrario si registra come idea futura, senza implementarla nella 1.0.

## 4. Struttura dell'esperienza e arco narrativo

La partita è organizzata in quattro movimenti. Sono funzioni drammaturgiche, non quattro livelli separati.

| Movimento | Spazio e funzione | Trasformazione del giocatore | Stato nel prototipo |
|---|---|---|---|
| I — Il materiale | Camera oscura, piazza e primi incontri | Impara a sviluppare una stampa e capisce che un'immagine contiene indizi ma non una storia completa | Sequenza 18:10/Lidia e primi incontri presenti in forma prototipale |
| II — Le versioni | Stazione, casa, lungofiume | Confronta registri, oggetti e testimonianze; capisce che le versioni possono divergere | Riscontro stazione/casa e lastra del fiume presenti; arco complessivo incompleto |
| III — La proiezione | Vecchio cinema e ritorno ai luoghi precedenti | Ricompone una sequenza senza ottenere una risposta definitiva; mette in relazione memoria privata e collettiva | Bobina del cinema giocabile; collegamenti e ritmo narrativo ancora da scrivere |
| IV — Ciò che resta | Camera oscura, archivio e reazioni nei luoghi | Decide come trattare le immagini e le persone a cui potrebbero appartenere | Prima decisione interattiva a tre esiti presente; scena conclusiva completa non ancora realizzata |

### Vincoli di continuità

- La fotografia delle 18:10 e il riferimento a Lidia sono il primo nucleo narrativo, non la spiegazione dell'intera storia.
- Nel cinema una persona lascia un pacco sotto la panchina della stazione; il fotogramma successivo è bruciato e non mostra chi lo raccolga.
- Al lungofiume una lastra allineata al riflesso mostra due ombre senza volti né direzione leggibile.
- I due frammenti si richiamano ma non provano che siano le stesse persone o che descrivano un unico evento.
- Non introdurre una rivelazione che trasformi retroattivamente l'ambiguità in un semplice enigma con una soluzione ufficiale.
- Le tre scelte del quarto movimento (condividere, restituire, custodire) sono tre posture etiche verso l'archivio, non tre campagne narrative indipendenti.
- Le reazioni dei personaggi devono riflettere la loro relazione con la memoria, non assegnare un punteggio morale al giocatore.

### Regole per ogni episodio fotografico

Ogni episodio completo deve contenere:
1. un motivo concreto per occuparsi dell'immagine;
2. un gesto fotografico comprensibile, insegnato senza manuali esterni;
3. un cambiamento visivo percepibile;
4. un riscontro nel mondo o in una conversazione;
5. una domanda umana che supera il semplice enigma;
6. una conseguenza nell'archivio o in una relazione;
7. recuperabilità dopo un errore ordinario, senza bloccare la partita.

## 5. Mappa e funzione dei sei luoghi

La mappa prototipale misura 3200×2200 unità. È una base tecnica da validare con scala, camera e tempi di percorrenza reali, non un requisito dimensionale.

| Luogo | Funzione primaria | Contenuto già prototipato | Obiettivo 1.0 |
|---|---|---|---|
| Camera oscura | Hub, lavoro fotografico, archivio e decisione conclusiva | Sequenza di sviluppo, set dressing, stampa, banco e traccia dei tre esiti | Interno iconico, leggibile e rifinito; punto di ritorno emotivo |
| Piazza e bar | Orientamento e vita quotidiana | Barista, piazza pavimentata, props e facciate procedurali | Micro-area verticale di riferimento; luogo vivo senza dialoghi espositivi |
| Vecchia stazione | Attesa, partenze e documenti | Tabellone 18:10, Marta, registri e riscontro | Rendere leggibile il rapporto tra orario, pacco e ricordi senza risolvere tutto |
| Casa dimenticata | Memoria privata e tracce materiali | Busta/ricevuta e scoperta collegata a Lidia | Dare peso agli oggetti e al silenzio; evitare un interno vuoto o un deposito di indizi |
| Lungofiume e ponti | Pausa, attraversamento e riflesso | Lastra, puzzle di allineamento, acqua animata | Chiarire navigazione e leggibilità; preservare l'ambiguità delle due ombre |
| Vecchio cinema | Memoria collettiva e immagini in sequenza | Bobina, proiettore, fascio e schermo con stati narrativi | Rendere la proiezione una scena memorabile, non solo un'interazione tecnica |

**Regola geografica:** non ampliare la mappa. Prima correggere scala, percorsi, punti ciechi, distanze e densità. Ogni luogo deve avere silhouette riconoscibile, percorso chiaro, dettaglio memorabile, funzione di gioco e identità sensoriale.

## 6. Direzione artistica e audiovisiva

### Obiettivo visivo

Illustrazione 2D dipinta, top-down leggermente inclinata, con materiali leggibili e una coerenza di scala rigorosa. Palette naturale e desaturata: verdi polverosi, pietra, intonaco, legno e grigio-verde dell'acqua. Accenti rari e funzionali: rosso della camera oscura, finestre, insegne e dettagli fotografici.

Evitare sia il realismo fotografico sia il pixel-art generico non motivato. La leggibilità su telefono prevale sulla decorazione.

### Gerarchia visiva

1. Terreno e percorsi: valori e materiali che orientano senza rumore.
2. Architettura: volumi, porte e finestre leggibili.
3. Attori: protagonista e NPC con silhouette distinguibili.
4. Oggetti interattivi: riconoscibili senza contorni permanenti invadenti.
5. Atmosfera: luce, riflessi, particelle e animazioni discrete.
6. UI: separata dal mondo e mai in competizione con il punto focale.

Usare livelli di profondità coerenti e Y-sort per ciò che deve passare davanti/dietro agli attori. Le ombre ancorano i personaggi al terreno; non devono diventare macchie decorative.

### Micro-area di riferimento

La prima area da portare a qualità quasi finale è il collegamento **piazza/bar → breve tratto esterno → ingresso e interno della camera oscura**. Deve includere:
- terreno e pavimentazione con materiali coerenti;
- un edificio completo di facciata, soglia e interno;
- protagonista e almeno un NPC con silhouette e animazioni coerenti;
- una conversazione contestuale;
- una piccola sequenza fotografica;
- un oggetto/indizio che cambia dopo l'interazione;
- luce, un elemento animato e soundscape;
- HUD, dialogo e archivio leggibili nel medesimo flusso.

La micro-area fissa scala, prospettiva, palette, texture, line weight, illuminazione, densità dei props, gerarchia e pipeline degli asset. Non produrre in massa tile o sprite prima del suo superamento.

### Stato degli asset

Sono già presenti sprite vettoriali iniziali, 42 props in 14 famiglie, facciate procedurali, set dressing della camera oscura, acqua animata, elementi del cinema, tabellone e ricevuta. La piazza usa `art/plaza_paving.svg`; la facciata del bar usa `art/bar_facade_plaster.svg`, `art/bar_roof_tiles.svg`, `art/bar_door_wood.svg`, `art/bar_window_glass.svg`, `art/bar_threshold_stone.svg` e `art/bar_lintel_stone.svg`. Le texture sono integrate e la regressione controlla caricamento e coerenza geometrica: run 504 per piazza/intonaco, run 51930048234 per tegole, run 51933201419 per porta, run 51933510091 e run 51933623595 per vetro, finestra e soglia; run 536 per architrave e allineamento; run 539 per la geometria condivisa della soglia. Questi elementi sono **base di prototipazione**, non prova di una direzione artistica finale. La loro presenza nel codice non autorizza a saltare la validazione in finestra.

### Audio

I tre soundscape originali per cittadina, camera oscura e cinema sono implementati; è presente un crossfade a due player. I WAV e la logica di transizione sono coperti da controlli automatici, ma il mix non è stato ascoltato e validato su hardware.

Ordine audio:
1. bilanciare i tre ambienti e verificare loop, transizioni e livelli;
2. aggiungere suoni funzionali essenziali (passi, carta, vasche, timer, porte, proiettore) solo dove migliorano feedback o atmosfera;
3. definire musica originale o con licenza documentata;
4. controllare che musica e ambiente non coprano dialoghi e segnali importanti.

Nessun brano o campione protetto senza autorizzazione.

## 7. UX, controlli e accessibilità

### Input e navigazione

- Android orizzontale: joystick virtuale a sinistra e azione contestuale a destra, aree ampie e non sovrapposte agli hotspot.
- Windows: WASD/frecce, E per interagire, mouse per UI.
- Il movimento si blocca durante i dialoghi e si ripristina sempre all'uscita.
- Rilascio, multitouch, perdita focus e ripresa devono lasciare input in uno stato valido.
- Porte e hotspot devono essere raggiungibili senza pixel hunting o traiettorie innaturali.

### UI

- Testo ad alto contrasto, dimensione adeguata e gerarchia costante.
- Non affidare informazioni soltanto al colore.
- Suggerimento contestuale, dialoghi, archivio e controlli non devono sovrapporsi.
- L'archivio è consultabile, non deve diventare un quest log con waypoint obbligatori.
- Preferenze minime: volume generale/ambiente/musica e dimensione testo se sostenibile; ogni opzione esposta deve funzionare e persistere.
- Verificare almeno viewport compatto, Android landscape di riferimento e desktop 16:9.

## 8. Stato reale: baseline e classificazione

La situazione è un **prototipo tecnico ricco di sistemi**, non una vertical slice artistica completa e non una release candidate.

| Area | Stato implementativo | Copertura/evidenza | Mancanza che impedisce il gate 1.0 |
|---|---|---|---|
| Mondo e movimento | Presente: mondo continuo, collisioni, porte, camera, joystick e tastiera | Regressioni headless su logica e input | Osservazione in finestra, tuning di movimento e percorsi su hardware |
| Luoghi | Sei poli e primi interni presenti | Regressioni su hotspot, interni e porte | Densità, scala, leggibilità e qualità visiva da validare |
| Fotografia | Tre episodi prototipati: 18:10, bobina, lastra | Progressione e persistenza coperte da CI | Rifinitura dei gesti, ritmo, integrazione nella storia completa |
| Movimento IV | Scelta condividi/restituisci/custodisci, archivio, traccia fisica e reazioni NPC | Gating, persistenza, non ripetibilità e nove reazioni coperte | Scena finale, conseguenze complete, audio e ritmo di una partita intera |
| Cast e dialoghi | Tre NPC provvisori e catalogo condizionale | Stati e reazioni coperti da test | Archi definitivi, voce distinta, dialoghi e scene mancanti |
| Archivio | Schede illustrate progressive e indicatori | Progressione e soglia responsive coperte | Rifinitura visiva, leggibilità e integrazione narrativa |
| Arte | Kit vettoriale/procedurale, props, facciate, pavimentazione e set dressing | Fasi e stati verificati headless | Micro-area non osservata in finestra; asset ancora placeholder |
| UI | HUD adattivo di base, dialoghi e archivio | Alcune geometrie e soglie coperte headless | Test visivo e touch reale; opzioni incomplete |
| Audio | Tre WAV e crossfade implementati | Caricamento e logica coperti | Ascolto, mix, SFX e musica |
| Salvataggi | Schema v1, backup, recupero e flush su eventi di ciclo vita | Regressione headless | Sessioni reali, sospensione/ripresa e compatibilità di release |
| Distribuzione | Workflow CI Godot 4.4.1 | Import/parsing, smoke e regressione | Export e avvio reale Android/Windows non dimostrati |

### Evidenza automatizzata di riferimento

Baseline gameplay verificata prima della revisione documentale: commit `8fd378132642de2460ebb64107a5ab7cf7e58cb0` su `main`. GitHub Actions [run 452](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51889896107), completed/success: import/parsing Godot 4.4.1, smoke test headless e regressione gameplay superati.

La successiva revisione documentale della roadmap e dei documenti di handoff ha superato nuovamente import/parsing, smoke test e regressione nella GitHub Actions [run 464](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51890493745), completed/success sul commit `9632e102622e34321aa3d251ee21a8060bee9900`.

La run 415 sul commit `d9acba8430b373a6ce96a65950b304904d5fac0f` verifica la tranche delle micro-gestualità NPC e delle fasi ambientali non sincronizzate. La verifica automatizzata più recente storicamente registrata prima delle modifiche alla pavimentazione e della correzione parser è la run 479 sul commit documentale precedente, completed/success. La nuova tranche (commit `f0f417a` e successivi) non ha ancora una run associata: la verifica automatizzata va ripetuta prima di considerare la modifica validata. Le run precedenti coprono le rispettive tranche indicate in `VERIFICA_PROTOTIPO.md`.

**La CI headless non prova** resa grafica, giocabilità in finestra, qualità del mix, multitouch su telefono, sospensione/ripresa reale o build esportate. La checklist è la fonte per la cronologia dettagliata delle prove.

## 9. Roadmap esecutiva: ordine, deliverable e gate

Le fasi sono sequenziali per i gate; alcune attività di scrittura e preparazione possono procedere in parallelo se non introducono dipendenze o contenuti da rifare. Non si dichiara una fase conclusa perché il codice è stato scritto: il gate richiede le prove indicate.

### Fase 0 — Baseline tecnica e controllo del perimetro

**Stato fase: COMPLETATA sul piano automatizzato.**

**Scopo:** avere una base ripetibile, salvabile e verificabile prima di investire in contenuti e arte.

**Risultati già presenti**
- Mondo continuo, movimento, collisioni, interni, porte e interazioni.
- Tre episodi fotografici prototipali e prima decisione del movimento IV.
- Archivio progressivo, dialoghi contestuali e salvataggio versionato con backup/recupero.
- Regressione headless e workflow CI Godot 4.4.1.
- Isolamento dei fixture di test e directory utente CI dedicata.

**Gate superato:** import/parsing, smoke test e regressione gameplay verdi nella run 452 sul commit indicato nella baseline. Questo gate attesta stabilità automatizzata del prototipo, non qualità visiva o release.

**Manutenzione residua:** correggere regressioni riproducibili; non riaprire un refactor generale di `world.gd` senza un problema misurabile.

### Fase 1 — Verità visiva e usabilità del prototipo

**Stato fase: IN CORSO — BLOCCANTE (verifiche manuali in finestra e su hardware ancora da eseguire).**

**Scopo:** vedere e provare il gioco reale prima di produrre altra grafica o aggiungere contenuti. La priorità non è aggiungere elementi, ma scoprire cosa non funziona nell'esperienza già implementata.

**Attività, nell'ordine**
1. Aprire il progetto con Godot 4.4.1 in modalità grafica e avviare la scena principale.
2. Percorrere senza scorciatoie il tragitto camera oscura → piazza/bar → stazione → casa → lungofiume → cinema → ritorno alla camera oscura.
3. Verificare movimento, diagonali, collisioni, ponti, porte, distanze degli hotspot, priorità delle interazioni e blocco/ripresa del movimento nei dialoghi.
4. Osservare protagonista, NPC, Y-sort, ombre, props, facciate, acqua, cinema, camera oscura e archivio: registrare artefatti, sovrapposizioni, scala, contrasto e leggibilità.
5. Verificare HUD e pannelli su almeno un viewport Android landscape compatto, uno 16:9 e una finestra desktop ridimensionabile.
6. Se disponibile un dispositivo Android, provare joystick e azione in multitouch, rilascio, perdita focus, sospensione e ripresa. Se il dispositivo non è disponibile, lasciare il sotto-gate hardware esplicitamente aperto.
7. Verificare il flusso di salvataggio in una sessione reale: salva, chiudi, riapri e controlla che posizione e progressione siano coerenti.

**Copertura automatica integrativa, non sostitutiva:** la regressione headless controlla la geometria di titolo, archivio, suggerimento, joystick, azione e dialogo su 14 viewport, compresi Android landscape compatti, soglie del breakpoint, 16:9 e desktop ridimensionato. GitHub Actions run 473 sul commit `05876a77c460d37e67a297e880fcb40ca8b4b0df` è completed/success. Questo controllo rileva sovrapposizioni geometriche, ma non prova rendering, leggibilità tipografica, interazione touch o giocabilità.

**Deliverable**
- Registro dei problemi visivi/funzionali con gravità, riproduzione e file interessati.
- Risoluzione dei difetti bloccanti e dei problemi di navigazione/input.
- Matrice di viewport e prova manuale datata, con dispositivo/versione quando applicabile.
- Checklist aggiornata senza promuovere prove headless a prove visive.

**Gate 1:** il percorso principale è completabile in finestra senza blocchi; UI, hotspot, porte e collisioni sono leggibili; nessun difetto bloccante noto. Il sotto-gate Android resta separato se non è stato possibile usare hardware.

**Non fare in questa fase:** rifare tutta la mappa, aggiungere NPC/luoghi, introdurre inventario o iniziare una produzione massiva di asset.

### Fase 2 — Vertical slice artistica e di gameplay

**Dipendenza:** Fase 1 superata almeno sul percorso e sui viewport grafici.

**Scopo:** definire lo standard qualitativo della 1.0 su un'area piccola ma rappresentativa, poi riutilizzarlo. La slice deve essere una sequenza giocabile, non una singola schermata bella.

**Area scelta:** piazza/bar → breve tratto esterno → ingresso e interno della camera oscura.

**Attività**
1. Bloccare scala del protagonista, dimensione degli oggetti, prospettiva, camera e griglia di riferimento.
2. Definire palette, materiali, texture, contorni, ombre, illuminazione e densità massima dei props.
3. Rifinire terreno, pavimentazione, facciata, soglia, interno e raccordo esterno/interno.
4. Portare protagonista e almeno un NPC a un livello coerente con lo scenario; definire idle, camminata, interazione e silhouette.
5. Rifinire un incontro, il puzzle della stampa 18:10, il riscontro e l'aggiornamento dell'archivio.
6. Integrare un soundscape con livelli bilanciati e feedback sonori minimi.
7. Verificare che elementi decorativi non ostacolino collisioni, hotspot, testo o orientamento.
8. Documentare la pipeline per creare varianti senza perdere coerenza.

**Deliverable**
- Una sequenza continua di circa 10–15 minuti, dall'esplorazione alla scoperta e al riscontro.
- Kit minimo riutilizzabile: terreno/materiali, edificio, props, protagonista, NPC, interazione e UI.
- Scheda di stile con palette, scala, prospettiva, materiali, ombre e regole di sorting.
- Elenco di asset finali, placeholder ancora ammessi e costo delle successive aree.

**Gate 2:** la sequenza è piacevole, leggibile e riconoscibile come il gioco finale; è stata osservata in finestra e provata su viewport Android di riferimento; non presenta collisioni, sorting o UI che impediscano il flusso. Il soundscape è stato ascoltato almeno su speaker e cuffie. Una semplice CI verde non basta.

**Decisione dopo il gate:** solo gli standard approvati della slice possono essere estesi agli altri cinque poli.

### Fase 3 — Bible narrativa e contenuto completo

**Dipendenza:** perimetro e grammatica visiva della slice stabili. La scrittura di outline e matrice delle informazioni può iniziare durante la Fase 2; la produzione di dialoghi finali dipende dal loro consolidamento.

**Scopo:** trasformare i tre episodi e la scelta conclusiva in una storia coerente di 2–4 ore.

**Attività**
1. Definire il cast definitivo (3–5 ricorrenti). Per ogni persona: desiderio, paura, contraddizione, rapporto con la memoria, dettaglio quotidiano, legame con gli altri e cambiamento nei quattro movimenti.
2. Preparare una matrice delle informazioni: cosa sa il giocatore, cosa sa ogni personaggio, cosa è documentato e cosa resta deliberatamente ignoto.
3. Scrivere beat sheet dei quattro movimenti, transizioni, ritmo, ritorni ai luoghi e scena finale.
4. Definire per ogni episodio: motivazione, gesto, indizio, riscontro, dialoghi, stato persistente, conseguenza e recupero dopo errore.
5. Integrare cinema e lungofiume senza dichiarare che pacco e ombre rappresentino necessariamente lo stesso evento.
6. Dare alle tre scelte del movimento IV conseguenze distinte e coerenti nei luoghi, nell'archivio e nelle relazioni, mantenendo contenuto il numero di rami.
7. Scrivere dialoghi definitivi e verificare voce, lunghezza, ripetizioni, informazioni contraddittorie e accessibilità.
8. Preparare una traccia di playtest che misuri comprensione e ritmo senza suggerire la risposta.

**Deliverable**
- Story bible e beat sheet approvati internamente dal documento.
- Schede del cast e matrice delle informazioni.
- Mappa delle dipendenze narrative e dei flag di progressione.
- Script dialoghi e descrizione delle conseguenze per le tre scelte.
- Piano di test per una partita completa.

**Gate 3:** ogni episodio ha motivazione, gesto, riscontro e conseguenza; nessun prerequisito è irraggiungibile; il giocatore capisce la posta emotiva pur senza una soluzione assoluta; una partita completa rientra nell'obiettivo 2–4 ore.

### Fase 4 — Produzione dei sei luoghi e integrazione

**Dipendenza:** Gate 2 (standard artistico) e Gate 3 (contenuto definito). Non produrre asset finali in massa prima di entrambi.

**Scopo:** estendere lo standard della vertical slice e integrare la storia completa senza espandere la mappa.

**Attività**
1. Produrre in ordine di dipendenza gli asset di stazione, casa, lungofiume e cinema; la piazza/bar e la camera oscura sono il riferimento.
2. Dare a ogni luogo una silhouette, un dettaglio memorabile, un elemento sensoriale e una funzione di gameplay.
3. Rifinire le transizioni, i percorsi e i punti di ritorno; mantenere brevi i backtracking non significativi.
4. Integrare tutti i dialoghi, episodi, schede archivio e reazioni nel flusso reale.
5. Completare la scena conclusiva e i tre esiti, senza creare tre campagne separate.
6. Completare animazioni essenziali, VFX discreti, soundscape, SFX e musica.
7. Aggiungere opzioni essenziali e persistenza delle preferenze.
8. Estrarre moduli da `world.gd` soltanto dove la produzione reale mostra confini chiari o duplicazioni pericolose.

**Deliverable**
- Tutti e sei i poli alla qualità coerente con la slice.
- Storia completa, dialoghi e finale integrati.
- Archivio, progressione e salvataggio aggiornati per tutti i contenuti.
- Opzioni e mix audio implementati.
- Regressione di progressione che copra percorsi, scelte, caricamento e stati limite.

**Gate 4:** una partita completa dall'inizio alla fine è giocabile; nessun contenuto obbligatorio è placeholder; tutte le tre scelte producono le conseguenze previste; nessun softlock o perdita di progressione; la qualità visiva e sonora è coerente tra i sei luoghi.

### Fase 5 — Rifinitura, accessibilità e prestazioni

**Dipendenza:** contenuto completo e flusso end-to-end stabile.

**Attività**
1. Bilanciare velocità, collisioni, diagonali, camera, distanze d'interazione e tempi delle animazioni.
2. Verificare UI su rapporti d'aspetto diversi, dimensione testo, contrasto, aree touch e leggibilità.
3. Ascoltare e mixare musica, soundscape e SFX su speaker e cuffie; controllare loop, crossfade, clipping e priorità dei dialoghi.
4. Misurare frame time, memoria, caricamento e stabilità su un dispositivo Android di fascia media scelto e documentato.
5. Verificare focus, sospensione/ripresa, rotazione/orientamento previsto, notifiche e comportamento offline.
6. Eseguire regressioni mirate sui bug corretti e suite completa ai gate.
7. Eliminare placeholder visivi e testuali residui; rimuovere debug, log superflui e contenuti non raggiungibili.
8. Verificare crediti, licenze, attribuzioni e provenienza degli asset.

**Deliverable**
- Registro prestazioni con dispositivo, versione, scena e metodo.
- Matrice di compatibilità UI/input.
- Mix approvato e lista asset/licenze.
- Zero bug bloccanti o perdita dati riproducibile.

**Gate 5:** esperienza stabile e leggibile sul dispositivo Android di riferimento e su Windows; nessun problema critico di input, progressione, audio o prestazioni.

### Fase 6 — Release candidate e 1.0

**Dipendenza:** Gate 5 superato.

**Attività**
1. Congelare contenuti e funzionalità; soltanto correzioni di bug e blocchi di release.
2. Incrementare e migrare lo schema salvataggi se necessario; provare salvataggi nuovi e preesistenti.
3. Eseguire la regressione completa e una partita end-to-end per ogni percorso conclusivo.
4. Esportare Android e Windows con template e configurazioni documentati.
5. Installare e avviare gli artefatti reali; verificare salvataggio, chiusura, riapertura, sospensione e ripresa su Android.
6. Verificare input, risoluzioni, audio, crediti, licenze, icone, schermate e istruzioni di installazione.
7. Preparare note di rilascio, versione, checksum/artefatti e checklist firmata.
8. Taggare la release soltanto dopo aver archiviato tutte le evidenze.

**Gate 1.0**
- storia completa di 2–4 ore;
- sei luoghi coerenti e senza placeholder evidenti;
- tutti i flussi obbligatori e tre esiti conclusivi verificati;
- nessun bug bloccante noto e nessuna perdita dati;
- CI completa verde sul commit di release;
- build Android e Windows generate, installate/avviate e provate;
- crediti, licenze e istruzioni completi;
- checklist release aggiornata e collegata alle evidenze.

## 10. Priorità operative e regole decisionali

### Priorità attuale

| Priorità | Lavoro | Perché viene prima | Condizione di chiusura |
|---|---|---|---|
| P0 | Aprire e provare il prototipo in finestra | Oggi la maggiore incertezza è la qualità dell'esperienza reale, non la quantità di codice | Percorso completo osservato, problemi registrati e blocchi corretti |
| P0 | Validare HUD, input, porte, sorting e scala | Sono fondamenta per arte e produzione di contenuti | Matrice grafica/manuale e gate 1 superato |
| P1 | Realizzare la micro-area piazza/bar–camera oscura | Fissa lo standard per tutta la produzione visiva | Gate 2 superato |
| P1 | Completare story bible e scena finale | Il prototipo ha episodi e scelta, ma non un arco completo | Gate 3 superato |
| P2 | Estendere arte e contenuti agli altri luoghi | Evita di moltiplicare asset non validati | Gate 4 superato |
| P2 | Audio, accessibilità, prestazioni e opzioni | Porta la qualità alla soglia di distribuzione | Gate 5 superato |
| P3 | Export, test reali e preparazione release | Necessari per dichiarare 1.0 | Gate 1.0 superato |

### Regole di scelta

- Se una prova visiva trova un difetto che altera movimento, leggibilità o progressione, correggerlo prima di aggiungere contenuto.
- Se un sistema è già presente e coperto da test, non ricostruirlo: rifinirlo o colmare la verifica mancante.
- Se un refactor non riduce un rischio concreto, rinviarlo.
- Se un nuovo contenuto richiede un nuovo sistema, cercare prima di riusare i sistemi esistenti.
- Se un'attività dipende da hardware non disponibile, documentare il blocco e proseguire soltanto con attività indipendenti; non dichiarare superato il relativo gate.
- Ogni fase deve produrre un artefatto osservabile: build, sequenza giocabile, documento, test o registro di prova.

## 11. Definition of Done e livelli di evidenza

Una feature è completa quando rispetta il perimetro, funziona nel flusso reale, gestisce i casi limite, non rompe progressione/salvataggi, ha test appropriati, è documentata e dispone di evidenze proporzionate.

Usare queste etichette senza confonderle:
- **Specificato:** requisito e comportamento atteso descritti.
- **Implementato:** codice o contenuto presente.
- **Verificato staticamente:** import/parsing e controlli statici superati.
- **Verificato headless:** test automatizzati senza interfaccia superati.
- **Verificato in finestra:** eseguito e osservato con rendering reale.
- **Verificato su dispositivo:** provato su hardware reale identificato.
- **Esportato:** artefatto generato e installato/avviato.
- **Accettato:** gate di prodotto superato con evidenze registrate.

Una run CI prova soltanto ciò che esegue. Un nodo presente nella scena non dimostra che sia visibile, leggibile o piacevole. Una build generata non dimostra che sia installabile o stabile.

## 12. Rischi e mitigazioni

| Rischio | Effetto | Mitigazione |
|---|---|---|
| Continuare a produrre arte procedurale senza osservare il gioco | Accumulo di dettagli incoerenti e rifacimenti | Fase 1 obbligatoria e micro-area come standard |
| `world.gd` troppo concentrato | Modifiche lente e regressioni | Refactor incrementale soltanto su confini dimostrati; test prima/dopo |
| Storia frammentaria | Episodi belli ma senza arco emotivo | Story bible, matrice informazioni e playthrough completo |
| Ambiguità scambiata per confusione | Il giocatore non capisce la posta | Distinguere fatti osservati, testimonianze e interpretazioni |
| Touch e UI non validati su hardware | Gioco scomodo o input bloccati | Prove multitouch e matrice viewport reali |
| Audio tecnicamente presente ma qualitativamente debole | Atmosfera piatta o dialoghi coperti | Sessione d'ascolto e mix documentato |
| Scope creep | Release che non arriva | Sei luoghi, 3–5 personaggi, 2–4 ore e niente nuovi sistemi senza gate |
| Salvataggi incompatibili in release | Perdita progressi | Migrazioni versionate, backup e test su dati reali |

## 13. Regole di collaborazione e manutenzione

- Lavorare direttamente su `main`; non creare branch o PR per questo flusso.
- Procedere autonomamente con scelte tecniche motivate, implementazione e test senza chiedere approvazioni per ogni dettaglio.
- Non inventare output, test, build, prove visive o risultati.
- Usare controlli mirati per modifiche a basso rischio; suite completa e CI ai gate importanti e prima della release.
- Non riscrivere sistemi stabili senza un problema concreto.
- Aggiornare changelog, checklist, README e contesto canonico quando cambia lo stato.
- Mantenere la distinzione tra direzione (questo documento), stato tecnico (contesto), prove (checklist) e cronologia (changelog).
- Ogni nuova sessione deve leggere questo documento e il contesto canonico, poi verificare HEAD, branch e CI reali prima di modificare.

## 14. Stato e prossimo passo

**Stato al 2026-12-27:** prototipo tecnico con tre episodi fotografici e una prima conclusione interattiva. La Fase 0 automatizzata è superata; la Fase 1 non è ancora superata perché non risultano prove grafiche in finestra né test su hardware. Le Fasi 2–6 sono aperte. Non è vertical slice artistica, non è release candidate e non è 1.0.

**Ultima verifica automatizzata del codice:** commit `b32ac62ab7a986e09bc8194135318dac66d09238` su `main`; GitHub Actions [run 675](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52175660228), completed/success. Il job ha completato checkout, download Godot 4.4.1, import/parsing, smoke test headless e regressione gameplay. La regressione include la coerenza del filtro NPC anche nel ramo interno di `_interact()` e un evento fisico `E` iniettato tramite `Input.parse_input_event()`, verificando che l'ingresso nella camera oscura non faccia avanzare anche il processo fotografico. La correzione iniziale del filtro NPC è stata verificata dalla [run 674](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52175429495). Il commit documentale precedente a questa revisione è `23c0c5ca4803cdc73f9b3a55993ba87fd8a22fdb`, [run 673](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52174111732), completed/success. Queste prove non coprono rendering in finestra, input touch su hardware, ascolto audio, prestazioni reali o export. In questa sessione non è stata possibile una prova grafica perché l'eseguibile Godot non era disponibile nel container e il display locale non era raggiungibile.

### Prossimo incremento operativo

1. Verificare se è possibile eseguire il progetto con Godot 4.4.1 in una finestra grafica reale.
2. Se disponibile, percorrere i sei luoghi e registrare anomalie di navigazione, collisioni, sorting, scala, leggibilità, UI e audio. Se non disponibile, non simulare la prova: dichiarare il limite e massimizzare audit statici/headless.
3. Correggere i difetti riproducibili che compromettono il percorso principale, la leggibilità, l'interazione o i salvataggi.
4. Congelare scala e gerarchia della micro-area piazza/bar–camera oscura attraverso il gate visivo.
5. Soltanto dopo il gate, produrre gli asset quasi finali e completare la storia.

**Non aggiungere nuovi luoghi, nuovi sistemi o grandi quantità di props prima di aver superato la Fase 1 e fissato lo standard con la Fase 2.**
