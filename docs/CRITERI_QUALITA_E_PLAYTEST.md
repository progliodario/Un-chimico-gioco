# Criteri di qualità e playtest — La luce latente

Questo documento definisce come raccogliere evidenze sul gioco reale. Non sostituisce la roadmap: specifica le prove necessarie per decidere se una feature o una fase è abbastanza chiara e piacevole da essere mantenuta.

## 1. Regola di base

Un test headless dimostra un comportamento del codice, non che una persona lo capisca o lo apprezzi. La qualità va osservata in gioco, con giocatori che non conoscono il progetto e senza guidarli mentre giocano.

Non chiedere «ti è piaciuto?» come unica misura. Osservare che cosa il giocatore fa, capisce, confonde e ricorda.

## 2. Tipi di prova

| Tipo | Che cosa dimostra | Evidenza minima |
|---|---|---|
| Statico/import | File e script caricabili | Log CI e commit |
| Headless | Stato e logica automatizzata | Test, run e commit |
| In finestra | Rendering, leggibilità, movimento e interazioni | Versione Godot, OS, risoluzione, percorso e note |
| Usabilità | Comprensione senza istruzioni esterne | Osservazioni, esitazioni, errori e feedback di tester nuovi |
| Hardware | Touch, focus, sospensione, audio e prestazioni reali | Modello dispositivo, OS, build e procedura |
| Export | Artefatto avviabile | Nome, versione, checksum, installazione e prova |

Non aggregare queste categorie in un generico «testato».

## 3. Prova visiva della Fase 1

Eseguire con Godot 4.4.1:
- una finestra desktop 16:9;
- un viewport Android landscape compatto;
- una finestra ridimensionabile;
- un percorso completo camera oscura → piazza/bar → stazione → casa → lungofiume → cinema → camera oscura.

Per ogni area annotare:
- scala percepita del protagonista rispetto a porte, arredi e props;
- leggibilità di terreno e percorsi;
- collisioni percepite e punti di blocco;
- sorting e sovrapposizioni;
- visibilità di porte e hotspot;
- contrasto fra personaggi, sfondo e oggetti interattivi;
- leggibilità di hint, dialoghi e archivio;
- tempi e ripetizioni del backtracking;
- eventuali artefatti, flicker o elementi fuori schermo.

Verificare inoltre che, ridimensionando la finestra attraverso il breakpoint dell'archivio, la posizione di lettura resti riconoscibile e che il giocatore non perda il punto in cui stava leggendo. Per i dialoghi state-aware, variare l'ordine con cui si scoprono casa, cinema e fiume: una testimonianza deve comparire nell'archivio soltanto dopo essere stata effettivamente pronunciata e completata. Fotografare/salvare screenshot quando il problema è visivo; associare ogni problema a una procedura riproducibile.

## 4. Prova di usabilità della vertical slice

Usare almeno tre persone che non abbiano partecipato allo sviluppo per il test formativo iniziale. Non spiegare i puzzle prima che provino. Chiedere di:
1. avviare e capire il compito;
2. muoversi nella piazza e riconoscere il bar;
3. trovare il personaggio e iniziare una conversazione;
4. entrare nella camera oscura;
5. completare il primo gesto fotografico;
6. capire che cosa la stampa mostra e che cosa non dimostra;
7. consultare l'archivio e tornare nel mondo.

Registrare:
- tempo per trovare il primo obiettivo;
- controlli tentati e controlli sbagliati;
- interazioni perse o attivate per errore;
- momenti in cui il tester chiede aiuto;
- cosa pensa sia accaduto nella fotografia;
- quale informazione distingue come fatto, testimonianza o ipotesi.

Se più persone incontrano lo stesso ostacolo indipendentemente, trattarlo come problema di design e correggerlo prima di espandere il contenuto. I numeri del test formativo sono segnali qualitativi, non statistiche rappresentative.

## 5. Valutazione della grammatica fotografica

Per ogni episodio verificare che il giocatore sappia:
- perché sta intervenendo sul materiale;
- quale parte dell'immagine o dell'oggetto può manipolare;
- quale feedback indica l'esito;
- se può riprovare;
- che cosa è emerso;
- quali limiti mantiene l'immagine.

Un puzzle non è accettato se viene superato soltanto seguendo tentativi casuali o una soluzione esterna. Non usare timer punitivi, precisione al pixel o un unico frame troppo breve per mostrare l'informazione.

## 6. Valutazione narrativa

Dopo una sessione, chiedere al tester di raccontare:
- qual era il compito del protagonista;
- quali fatti ha osservato;
- quali informazioni gli sono state raccontate;
- quali conclusioni sono sue ipotesi;
- perché esiste la scelta finale;
- quali conseguenze si aspetta dalle opzioni.

Non è necessario che due persone abbiano la stessa interpretazione. È necessario che distinguano ciò che il gioco mostra da ciò che immaginano. Se la maggioranza non capisce la posta della scelta, la scrittura o la presentazione vanno chiarite senza eliminare l'ambiguità intenzionale.

## 7. Audio, accessibilità e hardware

- Ascoltare ogni soundscape su speaker e cuffie; verificare loop, livelli, clipping, transizioni e priorità dei dialoghi.
- Provare joystick e azione touch in multitouch, rilascio, perdita focus, sospensione e ripresa su almeno un Android reale identificato.
- Sospensione dell'app e perdita del focus devono cancellare sia la proprietà del puntatore joystick sia il vettore touch già trasferito al protagonista; al ritorno, il movimento riparte soltanto da un nuovo input.
- Verificare testo, contrasto, dimensioni, safe area e pannelli su più viewport.
- Nell'archivio, verificare che intestazione, chiusura, schede e appunti restino raggiungibili su viewport landscape bassi; lo scroll deve adattarsi all'altezza disponibile senza comprimere il testo fino a renderlo illeggibile.
- Verificare che tutti i controlli touch essenziali (ARCHIVIO, OSSERVA/PARLA, AVANTI/CHIUDI e scelte) abbiano bersagli di almeno 44 px per lato e siano raggiungibili senza sovrapposizioni o interferenze con le safe area.
- Durante i dialoghi e le scelte finali, i controlli di esplorazione devono sparire senza coprire il testo; alla chiusura devono tornare nello stato corretto. Verificare il passaggio con touch e tastiera, compresa l'apertura/chiusura dell'archivio.
- Il comando Indietro di Android e Escape su Windows devono poter chiudere un dialogo senza registrare una conversazione incompleta o risolvere una scelta; il dialogo deve poter essere riaperto dall'inizio.
- Se un pannello modale nasconde il joystick mentre un dito è ancora premuto, la proprietà del puntatore e la direzione residua devono essere azzerate; dopo la chiusura un nuovo dito deve poter acquisire il controllo anche se il rilascio precedente non è arrivato al joystick.
- Controllare la safe area effettiva del dispositivo (notch, camera frontale, gesture bar e system bars) e confrontarla con la geometria: i profili simulati in CI sono soltanto regressioni matematiche, non prova dell'integrazione Android/iOS.
- Sui display stretti, verificare che le opzioni dialogo passino a una colonna, restino leggibili e non vengano tagliate dal bordo del pannello.
- Sui viewport landscape molto bassi, verificare che il pannello dialogo resti nell'area sicura, che il contenuto possa scorrere fino a tutte le opzioni e che il suggerimento ambientale non si sovrapponga ai controlli touch; quando manca spazio sufficiente, il suggerimento può essere nascosto senza perdere l'azione contestuale.
- Aprendo più conversazioni consecutive, verificare che ciascuna inizi dalla parte alta del testo; quando compaiono le scelte, controllare che tutti i pulsanti siano effettivamente visibili e raggiungibili senza dover indovinare dove scorrere. Ripetere la prova con testo lungo e viewport compatti.
- Verificare che nessuna informazione dipenda soltanto dal colore.
- Registrare frame time, memoria e caricamento su un Android di fascia media documentato; target 60 fps, nessun calo sostenuto sotto 30 fps.
- Provare salvataggio, chiusura, riapertura e ripresa su una sessione reale.

## 8. Gate finale dei playtest

Prima della release:
- almeno cinque sessioni di test con persone non coinvolte nello sviluppo, con almeno tre prime partite senza guida;
- copertura dei flussi principali e delle tre varianti finali;
- almeno un test Android fisico e uno Windows;
- nessun blocco ripetuto o confusione strutturale non risolta;
- note e problemi archiviati con gravità, riproduzione, versione e risoluzione.

Questo campione resta qualitativo e non rappresenta una validazione statistica. Se una piattaforma o un dispositivo non è disponibile, dichiarare il sotto-gate non verificato: non sostituirlo con una simulazione.

## 9. Modello per registrare un problema

Per ogni problema usare:
- ID e data;
- build/commit e versione Godot;
- piattaforma, dispositivo o viewport;
- luogo e stato narrativo;
- procedura di riproduzione;
- risultato atteso;
- risultato osservato;
- gravità (bloccante, alta, media, bassa);
- screenshot/video o log se disponibili;
- correzione e prova di regressione.

Un problema non è chiuso perché il codice è cambiato: va ripetuta la procedura che lo riproduceva.
