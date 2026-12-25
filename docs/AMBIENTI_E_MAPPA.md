# Ambienti e mappa — La luce latente

## Principio

La cittadina deve essere un piccolo mondo coerente, non una raccolta di schermate. Il giocatore si muove liberamente nello spazio 2D; strade, piazza, ponti, edifici e accessi interni sono fisicamente collegati. La mappa deve essere compatta, leggibile e interessante da attraversare.

## Luoghi

| Luogo | Funzione | Identità sensoriale |
|---|---|---|
| Camera oscura | Meccanica centrale: sviluppare e restaurare immagini | Luce rossa, acqua, timer, carta |
| Piazza e bar | Orientamento e incontri quotidiani | Voci lontane, tazzine, campane |
| Vecchia stazione | Attese, partenze, tracce del passato | Annunci metallici, vento, orologio |
| Casa dimenticata | Esplorazione di oggetti e memoria privata | Legno, polvere, scricchiolii |
| Lungofiume | Dialoghi, pause e riflessione | Acqua, foglie, traffico distante |
| Vecchio cinema | Immagini in movimento e memoria collettiva | Proiettore, sedili, silenzio |

## Geografia prototipale

Il mondo attuale usa una mappa 3200×2200 unità. La piazza è il nodo centrale; la camera oscura è a ovest, la stazione a nord-est, la casa a sud-ovest, il cinema a sud-est e il lungofiume attraversa la parte meridionale. Due ponti attraversano il corso d'acqua. Le strade collegano i punti d'interesse e sono previsti percorsi alternativi.

## Regole di progettazione

- Niente menu di destinazioni come struttura primaria.
- Movimento libero e collisioni su terreno, edifici e acqua.
- Porte e passaggi fisici per accedere agli interni.
- Ogni luogo ha una silhouette, una palette, suoni e dettagli riconoscibili.
- Gli ambienti devono contenere punti d'interazione, ma anche elementi non interattivi che li rendono credibili.
- Evitare backtracking obbligatorio eccessivo; i percorsi devono essere leggibili.
- La telecamera segue il personaggio con movimento morbido.
- UI e controlli devono restare leggibili su Android in orizzontale.

## Evoluzione

I luoghi cambiano con la storia: luci che si accendono, porte che si aprono, personaggi che si spostano, nuovi oggetti e dettagli dopo certe scoperte. Queste variazioni devono essere mirate, non una simulazione complessa.

## Stato del prototipo

Il nuovo prototipo introduce un mondo continuo top-down, movimento libero, telecamera, collisioni, sei punti d'interesse, primi interni raggiungibili tramite interazione e joystick virtuale. La grafica è ancora geometrica/procedurale e serve a verificare la struttura spaziale; non è l'art direction finale. Il codice non è ancora stato eseguito in Godot.
