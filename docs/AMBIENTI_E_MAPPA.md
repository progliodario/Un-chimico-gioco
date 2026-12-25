# Ambienti e mappa — La luce latente

## Principio

Il mondo non deve essere grande: deve sembrare abitato. Ogni ambiente ha una funzione narrativa, una palette, un suono riconoscibile e almeno un dettaglio interattivo che aggiunge significato. La varietà viene dalla qualità delle osservazioni, non dalla quantità di metri quadrati.

## Mappa

La cittadina è composta da sei luoghi principali collegati da una rete semplice. Il giocatore può usare la mappa per spostarsi rapidamente e i collegamenti locali per mantenere il senso geografico.

| Luogo | Funzione | Identità sensoriale |
|---|---|---|
| Camera oscura | Meccanica centrale: sviluppare e restaurare immagini | Luce rossa, acqua, timer, carta |
| Piazza | Orientamento e incontri quotidiani | Voci lontane, tazzine, campane |
| Vecchia stazione | Attese, partenze, tracce del passato | Annunci metallici, vento, orologio |
| Casa dimenticata | Esplorazione di oggetti e memoria privata | Legno, polvere, scricchiolii |
| Lungofiume | Dialoghi, pause e riflessione | Acqua, foglie, traffico distante |
| Vecchio cinema | Immagini in movimento e memoria collettiva | Proiettore, sedili, silenzio |

## Regole di progettazione degli ambienti

- Ogni luogo deve contenere almeno due punti d'interazione significativi.
- Gli ambienti devono avere una silhouette e una palette riconoscibili anche su schermi piccoli.
- Le descrizioni sono brevi e concrete; i dettagli importanti emergono attraverso gli oggetti.
- Non tutte le interazioni devono produrre un indizio: alcune servono a dare vita al luogo.
- I luoghi già visitati devono conservare uno stato leggibile.
- Evitare backtracking obbligatorio eccessivo: la mappa permette spostamenti rapidi.
- Il layout deve scorrere su Android e non presupporre un monitor desktop.

## Evoluzione degli ambienti

Gli ambienti non devono restare statici per tutta l'avventura. Dopo alcune scoperte, personaggi o dettagli possono cambiare: una luce si accende nella casa, il barista ricorda un particolare, nella cabina del cinema compare una nuova bobina. Questi cambiamenti vanno usati con parsimonia e solo quando hanno significato.

## Stato del prototipo

La prima implementazione contiene sei luoghi testuali, spostamento tramite mappa e collegamenti, interazioni e taccuino. È una base funzionale di struttura, non ancora la versione artistica definitiva. Mancano ancora illustrazioni originali, collisioni/esplorazione libera, dialoghi ramificati, salvataggi persistenti e test reali nel motore.
