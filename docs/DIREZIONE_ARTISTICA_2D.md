# Direzione artistica 2D

## Obiettivo

Un 2D curato e leggibile, non una raccolta di schermate e non un blocco geometrico lasciato come risultato finale. La cittadina deve sembrare un posto attraversabile, con profondità, dettagli, silhouette riconoscibili e piccole animazioni che la rendono viva.

## Linguaggio visivo

- Prospettiva top-down leggermente inclinata, coerente in tutti gli ambienti.
- Illustrazione 2D dipinta, con texture leggere e bordi morbidi; evitare pixel art casuale o asset di stili incompatibili.
- Palette naturale e contenuta: verdi polverosi, pietra calda, legno, intonaci consumati, acqua grigio-verde.
- Accenti cromatici limitati per guidare lo sguardo: luce rossa della camera oscura, insegne, finestre illuminate.
- Dettagli quotidiani: tende, vasi, panni stesi, cartelli, panchine, biciclette, cavi, foglie, crepe e manifesti.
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
- NPC con silhouette e palette distinguibili.
- Animazioni contenute ma espressive: respirazione, piccoli gesti, sguardi, attività quotidiane.
- Ombre leggere per ancorare i personaggi al terreno.

## Animazione ambientale

Non animare tutto. Dare movimento a pochi elementi significativi:
- acqua e riflessi;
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

I disegni geometrici presenti nel primo prototipo sono un blockout tecnico per testare scala, percorsi e collisioni. Non sono l'art direction finale e non devono essere spacciati per asset definitivi. Prima di creare molti asset, realizzare una piccola area verticale completa e coerente, poi riutilizzare il linguaggio visivo.
