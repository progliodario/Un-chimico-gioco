# Direzione di prodotto e roadmap 1.0 — La luce latente

> **Documento guida del progetto.** In caso di indicazioni discordanti, questo documento definisce la direzione di prodotto; `CONTESTO_PER_NUOVE_CHAT.md` fotografa invece lo stato tecnico aggiornato. Le schede specialistiche (arte, narrativa, ambienti, meccaniche e piano tecnico) dettagliano, ma non devono contraddire, questi principi.

## 1. Identità del gioco

**La luce latente** è un'avventura narrativa 2D top-down, in singolo giocatore, ambientata in una cittadina italiana di provincia contemporanea ma sospesa nel tempo. Una camera oscura sta per chiudere. Il protagonista riceve l'incarico temporaneo di riordinare negativi, provini, fotografie e appunti lasciati nell'archivio. Seguendo le immagini e incontrando chi vi è legato, scopre storie parziali, ricordi discordanti e relazioni rimaste in sospeso.

La fantasia centrale è:

> *Posso riportare alla luce un'immagine, ma non posso decidere cosa significhi per chi la guarda.*

Il gioco parla di memoria, assenza, cura, interpretazione e responsabilità nel condividere ciò che sappiamo. La fotografia è sia una pratica concreta sia una metafora: sviluppare un'immagine non equivale a possedere tutta la verità.

### Posizionamento

- Genere: avventura narrativa / esplorazione / puzzle ambientali leggeri.
- Visuale: 2D top-down leggermente inclinata.
- Struttura: cittadina compatta semi-open-world, con continuità fisica tra strade, piazza, rive e interni.
- Piattaforme: Android prioritaria; Windows supportata.
- Durata obiettivo: circa 2–4 ore per una prima partita.
- Motore: Godot 4.x, GDScript.
- Giocatore: una persona, esperienza contemplativa ma con curiosità e progressione costante.

Non è un simulatore fotografico, un gestionale, un walking simulator privo di interazioni o un gioco investigativo poliziesco. Deve esserci un ciclo di gioco chiaro: esplorare, osservare, sperimentare, collegare indizi, parlare, scegliere e vedere il mondo rispondere.

## 2. Pilastri non negoziabili

1. **Un luogo, non un menu.** Il giocatore attraversa una cittadina connessa. Gli edifici si raggiungono da porte e passaggi nel mondo, non da una lista di destinazioni.
2. **La curiosità guida la progressione.** Gli indizi suggeriscono una direzione senza trasformare ogni scoperta in un waypoint obbligatorio. Il taccuino aiuta a ricordare, non gioca al posto del giocatore.
3. **La fotografia è una meccanica significativa.** Ogni puzzle deve far percepire una trasformazione e produrre un'informazione, una domanda o una scelta. Niente minigiochi ripetitivi senza valore narrativo.
4. **Le persone non sono enigmi da risolvere.** I personaggi hanno desideri, contraddizioni e vita quotidiana. Le loro versioni possono divergere senza che una debba essere per forza falsa.
5. **Le scelte sono contenute ma leggibili.** Poche decisioni, preparate e ricordate dal mondo, con conseguenze osservabili. Evitare alberi narrativi ingestibili.
6. **Atmosfera attraverso dettagli.** Luce, suono, animazioni, composizione e oggetti raccontano quanto i dialoghi.
7. **Accessibilità e leggibilità prima dell'effetto.** Controlli, testo e interazioni devono funzionare su schermi Android piccoli e restare comodi su Windows.
8. **Qualità sopra quantità.** Una piccola area rifinita vale più di molti luoghi vuoti.

## 3. Ambito fissato per la 1.0

### Incluso

- Un'unica cittadina compatta, esplorabile liberamente.
- Sei poli già definiti: camera oscura/laboratorio, piazza e bar, vecchia stazione, casa dimenticata, lungofiume e ponti, vecchio cinema.
- Interni essenziali ma realmente attraversabili e coerenti con gli esterni.
- Un protagonista, un cast ristretto di circa 3–5 personaggi ricorrenti.
- Una storia principale completa con inizio, sviluppo, svolta e conclusione.
- Più episodi fotografici, ciascuno con una grammatica comprensibile e un esito narrativo.
- Dialoghi brevi, scelte mirate e conseguenze persistenti ma finite.
- Taccuino/archivio illustrato per fotografie, appunti e connessioni (prima versione implementata e coperta da regressione headless).
- Salvataggio affidabile e ripresa della partita.
- Direzione artistica 2D coerente, animazioni essenziali, soundscape e musica originale o con licenza adeguata.
- UI adattiva e controlli touch e tastiera.

### Escluso, salvo revisione esplicita della direzione

- Combattimento, armi, salute o sistemi di nemici.
- Crafting, raccolta risorse o economia complessa.
- Mondo aperto enorme, generazione procedurale di contenuti o simulazione di una città viva.
- Multiplayer, online, account, cloud save o backend.
- Alberi di dialogo enormi e finali in numero incontrollato.
- Simulazione chimica/fotografica scientificamente rigorosa.
- Quest log pieno di indicatori, mappe con waypoint continui o HUD invasivo.
- Doppiaggio completo come requisito iniziale.
- Meccaniche aggiunte solo perché tecnicamente interessanti.

**Regola anti-espansione:** una nuova idea entra nel perimetro solo se rafforza almeno un pilastro, può essere completata senza compromettere la durata 2–4 ore e non introduce un sistema permanente sproporzionato.

## 4. Struttura dell'esperienza

Il ritmo deve alternare esplorazione libera, incontri, lavoro fotografico e momenti di quiete. Una struttura orientativa, non una sequenza di livelli:

| Movimento | Funzione per il giocatore | Risultato atteso |
|---|---|---|
| I — Il materiale | Conoscere camera oscura, archivio, piazza e prime persone | Capire il gesto fotografico e ricevere una prima domanda |
| II — Le versioni | Esplorare stazione, casa e lungofiume; confrontare tracce e testimonianze | Scoprire che gli stessi ricordi hanno prospettive diverse |
| III — La proiezione | Collegare immagini e persone; usare il vecchio cinema come luogo di memoria condivisa | Rileggere indizi precedenti e affrontare una scelta di condivisione |
| IV — Ciò che resta | Tornare all'archivio e decidere cosa fare delle immagini | Conclusione emotiva coerente con le azioni, senza verità assoluta |

La catena già prototipata (camera oscura → stazione → casa, fotografia della corsa delle 18:10 e riferimento a Lidia) è il primo seme giocabile. Nel vecchio cinema è stato aggiunto un secondo episodio: una bobina viene allineata e proiettata, mostrando una persona che lascia un pacco alla stazione ma non chi lo raccoglie. **Non è ancora la trama definitiva** e non va trattata come prova che l'intero arco narrativo sia implementato.

### Regole per ogni episodio fotografico

Ogni episodio deve avere:
1. un motivo concreto per cercare o sviluppare l'immagine;
2. un gesto fotografico comprensibile e leggibile anche senza conoscenze pregresse;
3. un indizio visivo che emerge in modo percepibile;
4. almeno un riscontro nel mondo o in una conversazione;
5. una domanda umana che resta più ampia dell'enigma;
6. se serve, una scelta che modifica una relazione o il modo in cui l'immagine viene conservata.

Gli errori ordinari non devono bloccare la storia. Il giocatore può riprovare, osservare e comprendere; non deve perdere contenuti per aver sperimentato.

## 5. Direzione del mondo

La mappa deve essere piccola, riconoscibile e densa. La dimensione prototipale attuale è 3200×2200 unità; è un dato tecnico da rivedere con la scala reale, non un obiettivo di contenuto. Ogni luogo ha una funzione narrativa e un'identità sensoriale.

- **Camera oscura:** fulcro meccanico e archivio; luce rossa, acqua, timer, carta, strumenti usati.
- **Piazza/bar:** orientamento, vita quotidiana, conversazioni non sempre legate alla trama; voci, tazzine, campane.
- **Stazione:** attesa, partenze mancate, orari e discrepanze; vento, metallo, orologio.
- **Casa dimenticata:** memoria privata e tracce materiali; legno, polvere, oggetti lasciati a metà.
- **Lungofiume:** pausa, incontro, riflessione e attraversamento; acqua, foglie, ponti, traffico lontano.
- **Vecchio cinema:** memoria collettiva, immagini in sequenza e momento di ricomposizione; proiettore, sedili, buio.

Ogni ambiente deve avere: silhouette leggibile, percorso chiaro, un dettaglio memorabile, una funzione di gameplay e almeno un elemento ambientale che lo distingua. Non riempire la mappa di props inutili.

## 6. Direzione artistica e audiovisiva

### Immagine

- Illustrazione 2D dipinta, top-down leggermente inclinata e coerente.
- Palette di base naturale, desaturata e calda/fredda in equilibrio: verdi polverosi, pietra, intonaco, legno, grigio-verde dell'acqua.
- Accenti rari e funzionali: rosso della camera oscura, finestre, insegne, dettagli fotografici.
- Texture leggere e materiali riconoscibili; evitare sia il realismo fotografico sia il generico stile pixel-art non motivato.
- Silhouette e valori tonali devono restare leggibili su telefono.
- Profondità per livelli: terreno, percorsi/acqua, architettura, props, attori/interazioni, foreground.
- Y-sort per gli elementi che devono passare davanti/dietro al protagonista.
- Ombre leggere, animazioni selettive e illuminazione usata per guidare lo sguardo.

### Personaggi

Prima di produrre asset in quantità, definire un modello visivo coerente per protagonista e NPC: proporzioni, scala, palette, silhouette, orientamenti, idle e camminata. Il protagonista deve essere riconoscibile da quattro direzioni; i personaggi non devono sembrare varianti dello stesso sprite.

### Audio

L'audio deve dare presenza ai luoghi: acqua, passi, carta, ingranditore, timer, stoviglie, vento, proiettore e silenzi. Musica originale o con licenza verificata. Non usare brani o registrazioni protette senza autorizzazione.

### Gate artistico

Prima di rifare l'intera mappa, completare una **micro-area verticale**: un tratto di strada, un edificio/intero, un NPC, un oggetto interattivo, un elemento animato e una piccola scena fotografica. La micro-area fissa scala, palette, line weight/texture, prospettiva, illuminazione e pipeline. Solo dopo si estende il kit agli altri luoghi.

## 7. Interazione, UI e accessibilità

- Android in orizzontale come riferimento primario; Windows deve offrire gli stessi contenuti.
- Joystick virtuale sul lato sinistro e pulsante contestuale sul destro, con aree di tocco ampie e non sovrapposte ai punti d'interesse.
- Tastiera: WASD/frecce per muoversi, E per interagire; mouse per la UI.
- Il giocatore deve capire quando può parlare, osservare, entrare o usare un oggetto.
- Dialoghi in pannello leggibile, con avanzamento chiaro; il movimento è bloccato durante le battute e ripristinato all'uscita.
- Testo con contrasto e dimensione adeguati, senza dipendere solo dal colore per comunicare.
- Taccuino consultabile in qualsiasi momento utile, ma non deve interrompere automaticamente l'esplorazione.
- Nessun input touch deve restare bloccato dopo rilascio, multitouch o perdita di focus.
- Preferenze minime da prevedere: volume generale/musica/ambiente, dimensione testo se tecnicamente sostenibile, rimappatura o alternativa ai controlli principali.

## 8. Direzione tecnica

La struttura attuale è un prototipo Godot 4.x con disegno procedurale e logica concentrata soprattutto in `scripts/world.gd`. Non fare una riscrittura architetturale preventiva. Estrarre sistemi in moduli solo quando la complessità reale lo giustifica e quando i test possono proteggere il comportamento.

Priorità tecniche:
1. stabilità del movimento, collisioni, porte, camera e input;
2. salvataggio/versionamento e ripristino robusto;
3. interazioni e progressione dati-driven dove riduce duplicazioni;
4. UI responsive e accessibile;
5. pipeline asset 2D e audio;
6. prestazioni e build reali per Android/Windows.

Non aggiungere dipendenze o plugin senza una necessità verificabile. Non sacrificare la semplicità del progetto per un'architettura teoricamente elegante.

## 9. Roadmap con gate di completamento

Le fasi sono ordinate per dipendenza, non per calendario. Non saltare il gate perché una feature è stata scritta: serve evidenza.

### Fase A — Consolidamento del prototipo (prossimo lavoro)
- Rivedere input, interazioni, dialoghi, salvataggi e transizioni interno/esterno.
- Identificare bug e duplicazioni reali in `world.gd`; correggere prima di ampliare contenuti.
- Separare stato implementato, coperto da test e verificato visivamente.
- Aggiungere test mirati per regressioni emerse.
**Gate:** CI verde; nessun errore noto bloccante; percorso principale del prototipo ripetibile e stato salvato in modo coerente.

### Fase B — Vertical slice artistica e di gameplay
- Rifinire una sola porzione di mondo con asset 2D coerenti.
- Sostituire almeno protagonista e un NPC provvisorio con sprite/spritesheet coerenti.
- Portare a qualità quasi finale un interno, un breve tratto esterno, una conversazione e un puzzle fotografico.
- Integrare un primo soundscape.
**Gate:** una sequenza breve dall'esplorazione alla scelta è piacevole, leggibile e riconoscibile come il gioco finale; verificata in finestra, non soltanto headless.

### Fase C — Sistemi di contenuto
- Evolvere il taccuino in archivio visuale di immagini, appunti e collegamenti.
- Rendere i dialoghi e le scelte facili da estendere senza moltiplicare condizioni fragili.
- Completare il set minimo di interazioni: osserva, parla, esamina, entra/esci, sviluppa/confronta.
- Aggiungere opzioni essenziali e feedback chiari.
**Gate:** i sistemi sono riutilizzabili e coperti da test; nessuna schermata o meccanica superflua.

### Fase D — Contenuto narrativo completo
- Definire il cast definitivo (3–5 personaggi) e i loro archi.
- Scrivere la storia completa in quattro movimenti e il finale.
- Costruire gli episodi fotografici e i riscontri nei luoghi.
- Rifinire tutti e sei i poli senza espandere la geografia oltre il necessario.
**Gate:** partita completa di 2–4 ore, senza placeholder narrativi, blocchi o contenuti irraggiungibili.

### Fase E — Produzione e rifinitura
- Completare arte, animazioni ambientali, VFX leggeri, musica e soundscape.
- Rifinire leggibilità, feedback, ritmo, salvataggi e gestione delle interruzioni.
- Ottimizzare caricamento, memoria e frame time sui dispositivi obiettivo.
**Gate:** nessun placeholder evidente; prestazioni accettabili su dispositivi Android di fascia media scelti come riferimento e su Windows.

### Fase F — Release candidate e 1.0
- Eseguire regressione completa e test manuale end-to-end.
- Verificare installazione, avvio, salvataggio, ripresa, sospensione e ripartenza su Android.
- Verificare build Windows, input, risoluzioni e salvataggi.
- Preparare icone, schermate, crediti, licenze, privacy se necessaria e istruzioni di installazione.
- Etichettare una release solo dopo aver raccolto le evidenze.
**Gate 1.0:** contenuto completo, nessun bug bloccante noto, export reali verificati, crediti/licenze corretti e checklist release firmata.

## 10. Definition of Done

Una feature è completa soltanto quando:
- rispetta i pilastri e il perimetro;
- è utilizzabile nel flusso reale, non solo presente nel codice;
- gestisce input e stati limite pertinenti;
- ha test mirati se la logica è automatizzabile;
- non rompe salvataggi o progressione;
- è documentata nel posto corretto;
- ha evidenze dichiarate con precisione.

Per ogni tranche si distinguono:
- **Implementato:** codice e contenuto presenti.
- **Verificato staticamente:** parsing/import e controlli statici superati.
- **Verificato headless:** test automatizzati senza interfaccia grafica superati.
- **Verificato visivamente:** eseguito e osservato in finestra.
- **Verificato su dispositivo:** provato su hardware reale.
- **Esportato:** build effettivamente generata e avviata.

Non usare una categoria come sinonimo di un'altra.

## 11. Regole di collaborazione e manutenzione della repository

- Lavorare direttamente su `main`; non creare branch o PR per questo flusso.
- L'assistente ha autonomia sulle scelte tecniche e può implementare senza chiedere approvazione per ogni dettaglio.
- Non inventare output, test, build, prove visive o risultati.
- Usare test mirati per modifiche a basso rischio; suite completa e CI ai gate importanti, prima delle release e per regressioni rischiose.
- Non riscrivere sistemi stabili senza un motivo concreto.
- Aggiornare README, changelog, checklist e contesto canonico quando cambia lo stato.
- Mantenere i documenti coerenti: questo documento guida la direzione; il contesto canonico guida la ripresa tecnica.
- Ogni nuova chat deve iniziare dal contesto canonico e da questo documento, poi verificare il vero stato di `main`.

## 12. Stato corrente della roadmap (2026-12-26)

**Stato:** prototipo tecnico con tre episodi fotografici e una prima conclusione interattiva, non ancora vertical slice artistica e non release candidate. La scelta conclusiva offre tre esiti per il destino dell'archivio e viene salvata in modo persistente; la scena finale, il ritmo narrativo e le conseguenze nei luoghi restano da rifinire.

Sono presenti mondo continuo prototipale 3200×2200, sei luoghi/hotspot, interni e porte fisiche, 42 props in 14 famiglie, protagonista e tre NPC con sprite e ombre, dialoghi contestuali, scelta della fotografa, sequenza camera oscura, bobina del cinema, lastra del lungofiume, archivio progressivo, salvataggi robusti, pavimentazione della piazza, facciate dettagliate, increspature e tende animate.

La prima versione del quarto movimento si sblocca dopo gli episodi e le scelte precedenti. Il giocatore può condividere, restituire o custodire le immagini; la decisione è persistente, compare nell'archivio illustrato, lascia una traccia fisica sul banco e non può essere riaperta. Barista, Marta e fotografa reagiscono a ciascuno dei tre esiti; run 248 verifica tutte le nove combinazioni e run 261 la sincronizzazione della traccia sul banco. La regressione headless copre gating, flusso di dialogo, tre opzioni, persistenza e blocco della ripetizione.

Ultima verifica automatica del repository: GitHub Actions run **434** sul commit `02df2dcb2026cb6f28d7d7ee2195176f5b7cea56`, completed/success; import/parsing Godot 4.4.1, avvio headless e regressione gameplay superati, inclusa la nuova pulizia dei fixture di salvataggio e l'isolamento della directory utente CI. La run **415** sul commit `d9acba8430b373a6ce96a65950b304904d5fac0f` è l'ultima tranche di nuove animazioni gameplay: micro-gestualità NPC e fasi spaziali dei props. La run 421 sul precedente HEAD documentale era completed/success. Le run 406/404 coprono le tranche precedenti di animazioni e archivio; run 391 il layout archivio responsive; run 383 il conteggio progressi; run 278 l'HUD 360×640 e 853×480; run 261 la traccia fisica sul banco; run 248 le nove reazioni contestuali; run 235 gating e tre scelte persistenti. Le verifiche headless non dimostrano resa visiva, giocabilità grafica, audio ascoltato, sospensione reale su Android o export.

Principali divari: vertical slice artistica non realizzata/verificata, mondo ancora in blockout, archi dei personaggi e storia nei sei luoghi incompleti, finale ancora prototipale, UI adattiva di base presente ma ancora da validare visivamente e opzioni da rifinire, crossfade audio implementato ma da ascoltare/mixare su hardware, export Android/Windows e test hardware mancanti. **La prossima priorità è verificare in finestra la micro-area e l'HUD responsive, poi rifinire il movimento IV, senza aggiungere nuovi luoghi o sistemi estesi.**
