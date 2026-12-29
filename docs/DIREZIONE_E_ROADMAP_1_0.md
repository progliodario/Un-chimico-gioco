# Direzione di prodotto e roadmap 1.0 — La luce latente

> **Documento guida e piano di produzione vincolante.** Definisce l'esperienza da costruire, le decisioni di prodotto, l'ordine di lavoro e le prove necessarie per accettare ogni fase. In caso di conflitto, questo documento governa lo scope e i gate; i documenti specialistici spiegano come realizzarli; il contesto canonico registra lo stato tecnico osservato; la checklist registra le evidenze.

## 1. Mandato del progetto

**La luce latente** è un'avventura narrativa 2D top-down, leggermente inclinata, ambientata in una cittadina italiana di provincia contemporanea ma sospesa nel tempo. Una piccola camera oscura sta per chiudere. Il protagonista riceve un incarico temporaneo: riordinare negativi, provini, fotografie e appunti lasciati nell'archivio. Seguendo le immagini e incontrando le persone che vi sono legate, scopre frammenti di vite e ricordi che non combaciano del tutto.

La fotografia è una pratica concreta e una metafora. Sviluppare un'immagine non equivale a possedere tutta la verità; ricostruire un evento non autorizza a decidere al posto delle persone coinvolte.

**Promessa al giocatore:** esplorare un luogo piccolo ma credibile, riportare alla luce immagini attraverso gesti fotografici comprensibili, ascoltare persone che ricordano diversamente e decidere con cura che cosa fare delle memorie affidate all'archivio.

La domanda umana che tiene insieme l'esperienza è: *che cosa dobbiamo a una persona quando possediamo un'immagine che la riguarda, ma non conosciamo tutta la sua storia?*

## 2. Esperienza desiderata e ciclo fondamentale

Il gioco non è una caccia al colpevole e non è un simulatore fotografico. È un'avventura narrativa esplorativa, con puzzle ambientali leggeri e scelte contenute.

Il ciclo principale è:

1. **Orientarsi:** attraversare la cittadina, riconoscere un luogo o una persona e capire perché vale la pena fermarsi.
2. **Osservare:** notare un dettaglio, un oggetto, una fotografia o una discrepanza.
3. **Agire:** compiere un gesto fotografico o un'interazione contestuale, senza dover indovinare pixel o sequenze arbitrarie.
4. **Vedere:** percepire un cambiamento visivo e capire che cosa l'azione ha prodotto.
5. **Confrontare:** mettere il risultato accanto a una testimonianza o a un altro frammento, senza ricevere una soluzione ufficiale.
6. **Conservare:** consultare l'archivio e annotare ciò che è stato visto, detto o soltanto ipotizzato.
7. **Scegliere:** assumersi una responsabilità limitata e leggibile verso le immagini e le persone.

Ogni episodio deve produrre almeno un cambiamento nel mondo, nell'archivio o in una relazione. Non basta aver premuto un pulsante e aver ricevuto una nuova nota.

### Cosa deve provare il giocatore

- Curiosità, non ansia da completamento.
- Orientamento, non bisogno continuo di waypoint.
- Soddisfazione per aver compreso un gesto, non per aver superato un test di riflessi.
- Empatia verso persone con ricordi incompleti, non il desiderio di smascherare un bugiardo.
- Responsabilità nella scelta finale, senza una risposta morale premiata dal gioco.
- Una conclusione emotivamente compiuta, pur lasciando alcune domande aperte.

## 3. Pilastri non negoziabili

1. **Un luogo, non un menu.** Strade, piazza, rive, ponti e porte fisiche sono parte di uno spazio continuo.
2. **La curiosità guida.** L'archivio aiuta a ricordare, ma non sostituisce osservazione e orientamento.
3. **La fotografia produce significato.** Ogni episodio ha un gesto riconoscibile, un risultato visibile e una domanda umana.
4. **Le persone non sono enigmi.** Desideri, contraddizioni e ricordi non sono indizi di colpevolezza.
5. **Scelte poche e ricordate.** Le conseguenze sono percepibili, finite e coerenti con le relazioni.
6. **L'atmosfera racconta.** Luce, suono, composizione, animazioni e oggetti quotidiani hanno una funzione.
7. **Leggibilità prima dell'effetto.** Controlli, testo e interazioni devono funzionare su schermi piccoli e su Windows.
8. **Qualità sopra quantità.** Una piccola area rifinita vale più di molti luoghi vuoti o sistemi aggiunti per curiosità.
9. **Ambiguità intenzionale, non confusione.** Il giocatore deve capire che cosa ha visto, che cosa gli è stato raccontato e perché può scegliere, anche quando non conosce la verità completa.
10. **Rispetto del tempo del giocatore.** Nessun backtracking, puzzle o dialogo deve esistere soltanto per allungare la durata.

## 4. Decisioni di prodotto: confermate, affinate e cambiate

Queste decisioni sostituiscono le formulazioni più vaghe dei documenti precedenti.

### Confermate

- Avventura narrativa 2D, single-player, offline.
- Godot 4.x / GDScript; CI attuale su Godot 4.4.1.
- Android prioritario in orizzontale; Windows supportata.
- Mondo compatto e fisicamente continuo, con sei luoghi-ancora già presenti nel prototipo.
- Fotografia come meccanica centrale; esplorazione, dialoghi e archivio la sostengono.
- Storia in quattro movimenti e finale con tre posture etiche verso l'archivio.
- Nessun combattimento, crafting, economia, stealth, multiplayer, backend o generazione procedurale di contenuti.

### Affinate

- **Durata:** obiettivo di riferimento 2–3 ore per una prima partita attenta. Le 4 ore sono un limite superiore possibile per chi esplora e legge tutto, non un obiettivo da raggiungere con riempitivi. La durata reale verrà misurata con playtest; se la storia funziona in meno tempo non va allungata artificialmente.
- **Cast:** puntare a 3 personaggi ricorrenti ben scritti; ammettere un quarto soltanto se indispensabile alla storia. Il limite di 5 non è un obiettivo di produzione.
- **Luoghi:** conservare i sei poli attuali, ma non imporre a ciascuno la stessa quantità di contenuto. Se una zona non sostiene una funzione distinta, semplificarla o unirla a un'altra invece di inventare quest per giustificarla.
- **Storia:** mantenere l'ambiguità su identità e intenzioni non dimostrate, ma stabilire una catena di fatti osservabili e una posta emotiva chiara.
- **Fotografia:** i tre episodi devono condividere una grammatica di osservazione, gesto, feedback e interpretazione; non devono sembrare tre minigiochi slegati.
- **Archivio:** deve sembrare un oggetto di lavoro e memoria, non un quest log. Il contatore globale delle sei tracce, la barra e le etichette da checklist sono stati rimossi dal prototipo il 2026-12-28 e non vanno reintrodotti nella UX 1.0. Gli stati di completezza restano interni quando servono a distinguere una stampa latente da una fissata; non mostrare percentuali o barre che spingano a completare tutto.
- **Finale:** una sola scena conclusiva con tre varianti di conseguenza, non tre campagne separate. Le scelte precedenti arricchiscono le reazioni, non generano alberi ingestibili.

### Da non cambiare senza evidenza

- Non ridimensionare la mappa prima di aver misurato scala e tempi in finestra.
- Non introdurre nuovi luoghi, NPC, episodi fotografici o sistemi prima del gate della vertical slice.
- Non aggiornare il motore Godot soltanto per inseguire la versione più recente: mantenere 4.4.1 durante la stabilizzazione, salvo un problema concreto o un requisito di piattaforma documentato.
- Non sostituire i sistemi già testati con refactor generali senza una riduzione di rischio dimostrabile.

## 5. Perimetro della release 1.0

### Incluso

- Una cittadina compatta, continua e liberamente esplorabile.
- Sei luoghi-ancora: camera oscura/laboratorio, piazza e bar, vecchia stazione, casa dimenticata, lungofiume e ponti, vecchio cinema.
- Interni essenziali ma realmente attraversabili, con ingressi e uscite coerenti.
- Un protagonista e tre personaggi ricorrenti principali; un quarto solo se giustificato dalla bible narrativa.
- Storia completa in quattro movimenti, con apertura, progressione, svolta, scelta e scena conclusiva.
- Tre episodi fotografici principali, ciascuno con un gesto leggibile e un risultato narrativo.
- Dialoghi brevi, scelte mirate e conseguenze finite.
- Archivio fotografico illustrato che distingue fatti osservati, testimonianze, annotazioni/interpretazioni e collegamenti non verificati.
- Salvataggio affidabile, ripresa e gestione delle interruzioni.
- Direzione artistica 2D coerente, animazioni essenziali, soundscape, feedback sonori e musica originale o correttamente licenziata.
- UI adattiva, controlli touch e tastiera, opzioni essenziali e accessibilità di base.
- Build Android e Windows realmente esportate, installate/avviate e provate.

### Escluso

- Combattimento, armi, salute, nemici, stealth.
- Crafting, raccolta risorse, inventario generico, economia o gestione della camera oscura.
- Mondo enorme, generazione procedurale di missioni o simulazione di una città viva.
- Multiplayer, account, cloud save, backend o obbligo di connessione.
- Alberi di dialogo enormi, romance system, finali numerosi o scelte con decine di rami.
- Simulazione chimica/fotografica scientificamente rigorosa.
- Quest log generico, waypoint permanenti, percentuali di completamento e HUD invasivo.
- Doppiaggio completo come requisito della 1.0.
- Nuovi luoghi, collezionabili o feature che non risolvano un problema dimostrato.

### Regola di ammissione di una nuova idea

Una proposta entra nella 1.0 soltanto se migliora direttamente un pilastro o un requisito di release, risolve un problema osservato o rende più chiaro un episodio già previsto, non introduce un sistema sproporzionato, ha casi limite e test comprensibili e non ritarda un gate critico. In caso contrario viene registrata come idea futura, senza implementarla.

## 6. Struttura narrativa e verità del racconto

La storia è organizzata in quattro movimenti. Sono funzioni drammaturgiche, non livelli separati.

| Movimento | Luoghi e funzione | Trasformazione | Stato |
|---|---|---|---|
| I — Il materiale | Camera oscura, piazza/bar, primo incontro | Il giocatore impara un gesto fotografico e comprende che una stampa mostra dettagli ma non spiega una vita | Prototipo 18:10 e primi incontri |
| II — Le versioni | Stazione, casa, ritorni alla piazza | Confronta un registro, un oggetto e ricordi differenti; capisce che un documento registra solo ciò che può osservare | Catena stazione/casa presente, arco incompleto |
| III — La proiezione | Cinema, lungofiume e ritorni | Mette in relazione una bobina incompleta e una lastra nel riflesso, senza dichiararle prove dello stesso evento | Due episodi prototipati |
| IV — Ciò che resta | Camera oscura, archivio e reazioni nei luoghi | Decide come trattare le immagini e ne vede le conseguenze nelle relazioni e nello spazio | Prima scelta interattiva presente, finale non rifinito |

### Regola fondamentale sull'ambiguità

Il racconto deve separare esplicitamente tre livelli:

- **Fatto osservato:** un orario, una scritta, un oggetto, un fotogramma, una traccia fisica.
- **Testimonianza:** ciò che una persona ricorda e il modo in cui lo racconta, sempre attribuito alla fonte.
- **Annotazione/interpretazione:** la connessione o la decisione che il giocatore registra come propria lettura, non come fatto.
- **Non verificato:** un collegamento plausibile o suggerito che il materiale disponibile non consente di confermare.

I fatti della catena principale devono essere comprensibili e coerenti. Le testimonianze possono divergere. Le interpretazioni possono restare aperte. Non lasciare invece ambigui i comandi, i prerequisiti, la motivazione immediata del protagonista o il significato della decisione finale.

La fotografia delle 18:10 e il riferimento a Lidia sono il primo nucleo narrativo, non la spiegazione dell'intera storia. Il pacco visto nel cinema e le due ombre del lungofiume si richiamano ma non provano che siano le stesse persone o che descrivano un unico evento. Non introdurre una rivelazione che li trasformi retroattivamente in un enigma con una soluzione ufficiale.

La proposta autoriale per questi punti è raccolta in [Bible narrativa preliminare](BIBLE_NARRATIVA_PRELIMINARE.md): la fotografa è la titolare che chiude il laboratorio per fine attività e mancato rinnovo; ingaggia un assistente temporaneo per inventariare il materiale non ritirato e gli delega il criterio di destinazione del nucleo senza destinatario certo. La proposta non è ancora implementata né content lock: apertura, mandato, privacy delle immagini e comprensione della scelta vanno verificati nella vertical slice e con nuovi giocatori.

### Scelte

La scelta di mostrare o tenere la stampa con la fotografa e la scelta conclusiva condividere/restituire/custodire restano le due decisioni formali principali. Entrambe devono essere comprensibili prima di essere confermate e produrre conseguenze visibili. Nessuna opzione è presentata come moralmente corretta o come soluzione del mistero. Il finale è una scena sola con variazioni contenute, reazioni e dettagli diversi.

## 7. Luoghi, geografia e ritmo

La mappa prototipale è 3200×2200 unità. È una base tecnica da misurare, non una dimensione vincolante.

| Luogo | Funzione primaria | Requisito di qualità |
|---|---|---|
| Camera oscura | Hub, fotografia, archivio e decisione conclusiva | Interno iconico, leggibile e trasformato dalla progressione |
| Piazza e bar | Orientamento e vita quotidiana | Punto di riferimento chiaro, un incontro naturale, niente esposizione artificiale |
| Vecchia stazione | Attesa, documenti e memoria procedurale | Tabellone e registri leggibili, rapporto con il tempo comprensibile |
| Casa dimenticata | Memoria privata e tracce materiali | Spazio intimo con pochi oggetti significativi, non magazzino di indizi |
| Lungofiume e ponti | Pausa, attraversamento e riflesso | Navigazione sicura, riflesso leggibile e ambiguità conservata |
| Vecchio cinema | Memoria collettiva e immagini in sequenza | La proiezione deve sembrare una scena, non un menu tecnico |

Ogni luogo deve avere silhouette riconoscibile, percorso chiaro, un dettaglio memorabile, una funzione di gioco e identità sensoriale. Non tutti i luoghi devono durare uguale. Nessun tratto deve esistere soltanto per aumentare il tempo di percorrenza. I tempi reali saranno misurati dopo aver fissato scala del personaggio, camera e velocità in finestra; non anticipare ridimensionamenti sulla sola base delle coordinate.

## 8. Grammatica degli episodi fotografici

Ogni episodio deve seguire la stessa grammatica di comprensione, pur usando un gesto diverso:

1. **Motivazione:** perché il protagonista si occupa di quel materiale.
2. **Osservazione:** quale dettaglio iniziale invita a intervenire.
3. **Gesto:** che cosa il giocatore manipola, allinea, espone o mette a fuoco.
4. **Feedback:** quale cambiamento visivo indica l'effetto dell'azione.
5. **Lettura:** quale informazione emerge e quali limiti mantiene.
6. **Riscontro umano o ambientale:** che cosa cambia parlando con qualcuno o tornando in un luogo.
7. **Archivio:** che cosa è fatto, testimonianza o interpretazione.
8. **Recupero:** come riprovare dopo un errore ordinario senza softlock.

I tre episodi devono avere manipolazioni riconoscibili e non ridursi a tre sequenze di pressioni sul medesimo pulsante. Le regole si apprendono giocando, non richiedono conoscenze fotografiche e non usano timer punitivi o pixel hunting. La prima sequenza di sviluppo, la bobina del cinema e la lastra del fiume sono prototipi, non standard già approvati.

## 9. Direzione artistica, audio e UI

### Obiettivo visivo

Illustrazione 2D dipinta, top-down leggermente inclinata, con materiali leggibili e scala rigorosa. Palette naturale e desaturata: verdi polverosi, pietra calda, legno, intonaco e acqua grigio-verde. Accenti rari e funzionali: rosso della camera oscura, finestre, insegne e dettagli fotografici.

Evitare sia il realismo fotografico sia il pixel-art generico non motivato. La leggibilità su telefono prevale sulla decorazione. Il blockout geometrico e le primitive procedurali attuali non sono il riferimento qualitativo finale.

### Gerarchia visiva

1. Terreno e percorsi che orientano senza rumore.
2. Architettura, soglie e porte leggibili.
3. Personaggi con silhouette distinguibili e ombre d'appoggio.
4. Oggetti interattivi identificabili senza contorni permanenti invadenti.
5. Atmosfera discreta, non competitiva.
6. UI separata dal mondo e mai sopra il punto focale.

La prima area di riferimento è piazza/bar → breve tratto esterno → ingresso e interno della camera oscura. Non produrre asset finali in massa prima di approvarne scala, prospettiva, palette, texture, sorting, luce, densità e leggibilità.

### Audio

I tre soundscape esistenti sono materiale prototipale. Il mix deve essere ascoltato su speaker e cuffie, con attenzione a loop, transizioni, rumore, livelli e dialoghi. Aggiungere SFX solo quando danno feedback o atmosfera. Musica originale o licenziata con provenienza documentata; nessun campione senza permesso.

### UI e accessibilità

Testo ad alto contrasto, dimensione leggibile, gerarchia stabile, informazioni mai affidate soltanto al colore, aree touch ampie e separate (obiettivo minimo 44×44 px), pannelli che non coprono interazioni. Dialoghi e scelte sono modalità distinte dall'esplorazione: joystick, azione contestuale e hint ambientale si nascondono durante la conversazione e tornano alla chiusura. Su Android/iOS il layout deve rispettare gli inset di safe area reali (notch, bordi e system bars), non soltanto il rettangolo del viewport. Le scelte dialogo devono adattarsi ai viewport stretti senza comprimere o tagliare le etichette: sotto 390 px usare una disposizione verticale. La CI verifica inset simulati, ma non sostituisce una prova su device. Opzioni minime: volume e dimensione testo se sostenibili. Ogni opzione esposta deve funzionare e persistere.

## 10. Input, salvataggi e qualità tecnica

- Android landscape: joystick a sinistra e azione contestuale a destra, senza sovrapposizioni.
- Windows: WASD/frecce, E o Space per interagire/avanzare dove previsto, J archivio, Escape chiusura archivio, mouse per UI.
- Un solo percorso di gestione per ogni azione; evitare callback duplicati e doppie attivazioni.
- Il movimento si blocca nei dialoghi e si ripristina in ogni uscita.
- Rilascio multitouch, perdita focus, sospensione e ripresa devono lasciare input valido. Quando archivio o dialogo nascondono il joystick, il puntatore proprietario e il vettore touch residuo vanno cancellati esplicitamente, senza dipendere dall'arrivo dell'evento di rilascio sul controllo nascosto. Anche le notifiche di sospensione dell'app e perdita focus devono azzerare il puntatore e la direzione touch del protagonista; il rientro richiede un nuovo gesto.
- Salvataggi con versione, backup, recupero e migrazioni esplicite; provare salvataggio, chiusura e ripresa reali.
- Nessun supporto Android/Windows dichiarato prima di export e avvio verificati.

La CI Godot 4.4.1 fornisce import/parsing, smoke test headless e regressione. Prova solo i percorsi eseguiti: non dimostra rendering, comfort dei controlli, audio ascoltato, prestazioni reali o build installabili.

## 11. Roadmap esecutiva e dipendenze

Le fasi sono gate di prodotto. La progettazione narrativa e le attività indipendenti possono procedere in parallelo; la produzione massiva e la dichiarazione di completamento restano subordinate ai gate.

### Fase 0 — Baseline tecnica e controllo dello scope

**Stato: completata sul piano automatizzato.**

Obiettivo: progetto ripetibile, salvataggi e regressioni. Sono presenti mondo continuo, movimento, collisioni, interni, tre episodi fotografici prototipali, prima decisione finale, archivio, dialoghi, schema di salvataggio e CI Godot 4.4.1.

**Gate superato:** import/parsing, smoke test e regressione headless nelle run di baseline. Questo non attesta la qualità di prodotto.

### Fase 1 — Verità visiva e usabilità del prototipo

**Stato: IN CORSO — BLOCCANTE.**

Obiettivo: vedere e provare il gioco reale prima di produrre altra grafica o contenuti.

Ordine:
1. Avviare il progetto con Godot 4.4.1 in una finestra grafica.
2. Percorrere senza scorciatoie camera oscura → piazza/bar → stazione → casa → lungofiume → cinema → ritorno.
3. Verificare movimento, diagonali, collisioni, ponti, porte, distanze hotspot, priorità delle interazioni e blocco/ripresa durante i dialoghi.
4. Osservare protagonista, NPC, Y-sort, ombre, props, facciate, acqua, cinema, camera oscura e archivio.
5. Provare HUD e pannelli su viewport Android landscape compatto, 16:9 e finestra desktop ridimensionata.
6. Provare multitouch, rilascio, perdita focus, sospensione, ripresa e salvataggio su Android se il dispositivo è disponibile; altrimenti lasciare il sotto-gate hardware aperto.
7. Registrare problemi con gravità, procedura di riproduzione, risultato atteso/effettivo e screenshot o video quando possibile.
8. Correggere i difetti bloccanti e ripetere il percorso.

**Copertura automatica integrativa:** test di geometria su 14 viewport e regressioni input/NPC in CI. Non sostituiscono rendering o prova manuale.

**Deliverable:** registro difetti, matrice viewport, procedura manuale ripetibile, evidenze datate e lista dei sotto-gate hardware non eseguiti.

**Gate 1:** il percorso è completabile in finestra senza blocchi; porte, collisioni, hotspot, dialoghi e UI sono comprensibili; non restano difetti bloccanti noti. La prova Android resta distinta se manca l'hardware.

**Non fare:** rifare la mappa, aggiungere NPC o produrre tile/sprite in massa.

### Fase 2 — Vertical slice artistica e di gameplay

**Dipendenza:** almeno percorso e viewport grafici della Fase 1 verificati.

**Area:** piazza/bar → breve tratto esterno → ingresso e interno della camera oscura.

**Obiettivo:** definire lo standard qualitativo e dimostrare il ciclo fondamentale in una sequenza continua di circa 10–15 minuti.

Attività:
1. Bloccare scala del protagonista, oggetti, prospettiva, camera e griglia.
2. Definire palette, materiali, texture, contorni, ombre, luce, sorting e densità massima.
3. Rifinire terreno, pavimentazione, facciata, soglia, interno e raccordo esterno/interno.
4. Portare protagonista e almeno un NPC allo stesso livello qualitativo dello scenario.
5. Rifinire un incontro, il puzzle 18:10, il riscontro e l'archivio.
6. Rendere il gesto fotografico comprensibile e non basato su pressioni ripetitive.
7. Integrare soundscape e feedback sonori; ascoltare su speaker e cuffie.
8. Verificare che arredi e decorazioni non ostacolino collisioni, hotspot o testo.
9. Documentare una pipeline riutilizzabile.

**Deliverable:** sequenza giocabile, kit minimo riutilizzabile, scheda di stile, asset finali/placeholder dichiarati e registro playtest.

**Gate 2:** la sequenza è leggibile, piacevole e coerente con il gioco finale; è osservata in finestra, provata su viewport Android di riferimento e desktop, senza blocchi di movimento, sorting, UI o puzzle; il soundscape è stato ascoltato. Una CI verde non basta.

**Decisione dopo il gate:** soltanto gli standard approvati possono essere estesi agli altri luoghi.

### Fase 3 — Bible narrativa e blocco del contenuto

**Dipendenza:** il prototipo e il tono della slice sono stabili. Outline, matrice delle informazioni e lavoro sui personaggi possono iniziare durante le Fasi 1–2.

Attività:
1. Verificare e consolidare la proposta contenuta in [BIBLE_NARRATIVA_PRELIMINARE.md](BIBLE_NARRATIVA_PRELIMINARE.md): protagonista, incarico, chiusura e responsabilità.
2. Definire il cast definitivo: desiderio, paura, contraddizione, relazione con la memoria, dettaglio quotidiano, voce e cambiamento.
3. Preparare matrice delle informazioni: fatto osservabile, testimonianza, interpretazione, ciò che sa ciascun personaggio e ciò che resta ignoto.
4. Scrivere beat sheet dei quattro movimenti, transizioni, ritmo, ritorni e scena finale.
5. Definire per ogni episodio motivazione, gesto, feedback, indizio, riscontro, conseguenza e recupero.
6. Collegare cinema e lungofiume senza dichiarare identità o causalità non provate.
7. Definire le conseguenze di mostrare/tenere e delle tre opzioni finali; mantenere i rami contenuti.
8. Scrivere dialoghi definitivi e controllare voce, lunghezza, ripetizioni, chiarezza e accessibilità.
9. Preparare una traccia di playtest che misuri comprensione e ritmo senza suggerire la risposta.

**Deliverable:** bible, beat sheet, schede personaggi, matrice informazioni, mappa flag, script e descrizione delle conseguenze.

**Gate 3:** il giocatore capisce la posta emotiva; gli episodi hanno motivazione/gesto/riscontro/conseguenza; non esistono prerequisiti irraggiungibili; l'ambiguità riguarda interpretazioni e non istruzioni. Il target di durata viene confermato dai playtest, non dalla quantità di testo.

### Fase 4 — Produzione e integrazione dei sei luoghi

**Dipendenze:** Gate 2 e Gate 3.

Attività:
1. Estendere lo stile validato a stazione, casa, lungofiume e cinema, mantenendo piazza/bar e camera oscura come riferimento.
2. Dare a ogni luogo silhouette, dettaglio memorabile, funzione e identità sensoriale.
3. Rifinire percorsi, transizioni e backtracking; comprimere o unire zone senza ruolo.
4. Integrare dialoghi, episodi, archivio e reazioni in un flusso completo.
5. Completare scena finale e tre varianti senza campagne separate.
6. Completare animazioni, VFX, soundscape, SFX e musica.
7. Aggiungere opzioni essenziali e persistenza delle preferenze.
8. Estrarre moduli da world.gd soltanto su confini dimostrati o duplicazioni rischiose.

**Gate 4:** la storia dall'inizio alla fine è giocabile; ogni luogo ha una funzione; nessun contenuto obbligatorio è placeholder; tutte le scelte producono conseguenze; nessun softlock o perdita di progressione; la qualità è coerente.

### Fase 5 — Alpha, accessibilità, ritmo e prestazioni

Attività:
1. Playtest con persone che non conoscono il progetto; osservare senza guidare.
2. Correggere orientamento, comprensione dei gesti, affordance, ritmo, dialoghi e backtracking.
3. Verificare contrasto, dimensione testo, aree touch, input e viewport.
4. Ascoltare e mixare musica, soundscape e SFX su speaker e cuffie.
5. Misurare frame time, memoria, caricamento e stabilità su un dispositivo Android di fascia media identificato.
6. Verificare focus, sospensione/ripresa, orientamento, notifiche e comportamento offline.
7. Eseguire regressioni mirate durante il lavoro e suite completa ai gate.
8. Rimuovere placeholder, debug, log superflui e contenuti irraggiungibili.
9. Verificare licenze, attribuzioni e provenienza degli asset.

**Obiettivo prestazionale:** mirare a 60 fps; nessun calo sostenuto sotto 30 fps nelle scene e condizioni di riferimento. Registrare dispositivo, versione, risoluzione e metodo: non dichiarare prestazioni da una prova desktop o headless.

**Gate 5:** una partita completa è comprensibile senza aiuti esterni, l'esperienza è leggibile e stabile su Android di riferimento e Windows, non restano bug bloccanti o perdita dati riproducibile.

### Fase 6 — Release candidate e 1.0

Attività:
1. Congelare contenuti e funzionalità; soltanto correzioni e blocchi di release.
2. Verificare migrazione schema salvataggi e dati preesistenti.
3. Eseguire regressione completa e partita end-to-end per ogni variante conclusiva.
4. Esportare Android e Windows con template e configurazioni documentati.
5. Installare e avviare gli artefatti reali; verificare salvataggio, chiusura, riapertura, sospensione e ripresa su Android.
6. Verificare input, risoluzioni, audio, crediti, licenze, icone, schermate e istruzioni.
7. Preparare note di rilascio, versione, checksum e checklist firmata.
8. Taggare la release soltanto dopo aver archiviato tutte le evidenze.

**Gate 1.0:** storia completa nel target misurato; sei luoghi coerenti; tre episodi fotografici comprensibili; scelte e conclusioni verificate; zero bug bloccanti o perdita dati; CI verde sul commit di release; build Android e Windows installate/avviate e provate; crediti, licenze e istruzioni completi.

## 12. Criteri di qualità e playtest

I playtest non sono un'attività finale cosmetica. Servono a prendere decisioni di design mentre cambiarle costa poco.

- Fare prove formative brevi già sulla vertical slice con persone che non hanno visto il progetto.
- Nelle prove osservare prima di spiegare: dove guardano, che cosa provano, dove si fermano, quale gesto tentano e che cosa credono sia successo.
- Registrare tempo, esitazioni, errori, richieste d'aiuto, interpretazione del contenuto e punto in cui il giocatore si orienta.
- Un ostacolo ripetuto indipendentemente da più tester è un problema di design da indagare, non un errore del giocatore.
- Provare almeno il percorso principale completo, un salvataggio/riavvio e tutte le varianti finali.
- Tenere distinti test tecnici, valutazione visiva, test di usabilità, ascolto e test su hardware.

Il dettaglio operativo è in docs/CRITERI_QUALITA_E_PLAYTEST.md. I suoi criteri integrano, non sostituiscono, i gate di questa roadmap.

## 13. Rischi e regole decisionali

| Rischio | Effetto | Mitigazione |
|---|---|---|
| Aggiungere arte senza vederla in finestra | Asset incoerenti e rifacimenti | Gate Fase 1 e vertical slice prima della produzione |
| Puzzle ridotti a pressioni ripetitive | Interazioni prive di apprendimento e soddisfazione | Gesto manipolabile, feedback visibile, test con nuovi giocatori |
| Ambiguità scambiata per confusione | Il giocatore non capisce la posta | Separare fatti, testimonianze e interpretazioni |
| Archivio trasformato in checklist | La curiosità diventa completismo | Eliminare progress bar e waypoint non necessari |
| Troppo backtracking | Tempo speso senza nuove informazioni | Ogni ritorno deve offrire un cambiamento o una nuova lettura |
| Cast e luoghi che crescono | Scope ingestibile | Tre personaggi principali, sei luoghi esistenti, nessuna espansione automatica |
| world.gd troppo concentrato | Modifiche lente e regressioni | Refactor incrementale solo su confini dimostrati |
| Touch/audio non validati | Prodotto scomodo o atmosfericamente debole | Prove su device e ascolto reale |
| Salvataggi incompatibili | Perdita di progressi | Migrazioni versionate, backup e test con dati reali |

## 14. Definition of Done e livelli di evidenza

Usare queste etichette con precisione:

- **Specificato:** requisito descritto.
- **Implementato:** codice o contenuto presente.
- **Verificato staticamente:** import/parsing e controlli statici superati.
- **Verificato headless:** test automatizzati senza interfaccia superati.
- **Verificato in finestra:** gioco eseguito e osservato con rendering reale.
- **Verificato su dispositivo:** provato su hardware reale identificato.
- **Esportato:** artefatto generato.
- **Installato/avviato:** build reale installata e avviata.
- **Accettato:** gate di prodotto superato con evidenze.

Una run CI prova soltanto ciò che esegue. Un nodo presente nella scena non dimostra che sia visibile, leggibile o piacevole. Una build generata non dimostra che sia installabile o stabile.

## 15. Stato al 2026-12-28 e prossimi passi

**Stato:** prototipo tecnico con tre episodi fotografici prototipali e una prima decisione conclusiva interattiva. Fase 0 automatizzata superata; Fase 1 aperta e bloccante; Fasi 2–6 aperte. Non è vertical slice artistica, release candidate o 1.0.

**Ultimo snapshot runtime verificato:** commit `2ff68404a23986560fca35569132ce24c645965a`, GitHub Actions [run 715 Godot](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52207409632), completed/success. La suite ha superato import/parsing Godot 4.4.1, smoke test headless e regressione fotografica/salvataggi. La run 714 ([dettaglio](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52207313677), commit `de27e54d33f9265a3647c8f2c830995f0c8c5228`) ha aggiunto una regressione per il reflow delle schede dell'archivio tra layout compatto e largo, verificando la conservazione di fotografia e note. La run 715 ha rimosso dal controller del protagonista un'invalidazione canvas vuota e ripetuta a ogni tick fisico; le animazioni restano gestite dai nodi figli. Entrambe sono prove headless: non misurano frame time, FPS o qualità del rendering.

**Stato di prodotto invariato:** la Fase 1 — verità visiva e usabilità — resta aperta e bloccante. Non risultano prove grafiche in finestra, percorso manuale completo nei sei luoghi, test Android fisico, ascolto qualitativo su hardware o export Android/Windows effettivamente installati ed eseguiti. Le nuove regressioni riducono lacune del codice e della UI adattiva, ma non sostituiscono il gate visivo.

### Prossimi passi vincolanti

1. Eseguire la Fase 1 in una finestra grafica con Godot 4.4.1 e registrare il percorso completo, i viewport, i difetti riproducibili e le relative evidenze.
2. Se la finestra o l'hardware non sono disponibili, mantenere il gate aperto e proseguire soltanto con audit statici/headless che abbiano un problema concreto e una regressione utile.
3. Consolidare la proposta della [Bible narrativa preliminare](BIBLE_NARRATIVA_PRELIMINARE.md) in parallelo, senza trasformarla in content lock prima della vertical slice e dei playtest.
4. Non aggiungere luoghi, episodi, personaggi o asset in massa.
5. Superare il Gate 1; quindi realizzare la vertical slice piazza/bar → esterno → camera oscura.
6. Usare playtest reali per approvare o correggere la grammatica fotografica, la UX e la durata.
7. Bloccare contenuti e bible prima di produrre tutte le aree.

---

## Regole di collaborazione e manutenzione

- Lavorare direttamente su main; non creare branch o PR per questo flusso.
- Procedere autonomamente con scelte tecniche motivate e verificabili.
- Non inventare output, test, prove visive, build, prestazioni o accettazioni.
- Usare controlli mirati per modifiche a basso rischio; suite completa e CI ai gate.
- Non riscrivere sistemi stabili senza un problema concreto.
- Aggiornare changelog, checklist, README e contesto canonico a ogni tranche significativa.
- Mantenere distinti visione di prodotto, stato tecnico, evidenze e istruzioni specialistiche.
