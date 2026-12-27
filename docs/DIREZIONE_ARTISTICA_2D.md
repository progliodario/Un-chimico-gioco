# Direzione artistica 2D — standard e produzione

## Obiettivo

Un mondo 2D illustrato e coerente, non una raccolta di schermate né un blockout geometrico lasciato come risultato finale. Deve apparire attraversabile, con profondità, materiali, silhouette e dettagli selettivi. La leggibilità del gioco prevale sulla densità decorativa.

## Linguaggio visivo

- Prospettiva top-down leggermente inclinata, coerente in tutti gli ambienti.
- Illustrazione dipinta con texture leggere, bordi morbidi e forme solide; evitare pixel-art casuale o stili incompatibili.
- Palette naturale e contenuta: verdi polverosi, pietra calda, legno, intonaci consumati e acqua grigio-verde.
- Accenti cromatici rari e funzionali: luce rossa della camera oscura, insegne, finestre e dettagli fotografici.
- Dettagli quotidiani scelti in base al luogo: tende, vasi, panni stesi, cartelli, panchine, biciclette, cavi, foglie, crepe e manifesti.
- Porte, soglie e silhouette leggibili anche a distanza e su telefono.
- La composizione deve orientare il giocatore, non soltanto decorare.

## Gerarchia visiva

1. Terreno, superfici e percorsi: guidano senza rumore.
2. Architettura: volumi, porte e finestre leggibili.
3. Attori: silhouette distinguibili e ombre che li ancorano al suolo.
4. Interazioni: oggetti leggibili senza contorni permanenti invadenti.
5. Atmosfera: luce, acqua, pulviscolo e animazioni discrete.
6. UI: separata dal mondo e mai in competizione col punto focale.

## Costruzione degli ambienti

Usare livelli di profondità coerenti: terreno e texture; strade/acqua; architettura; props; personaggi e oggetti interattivi; elementi in primo piano. Y-sort solo dove serve davvero. Le ombre devono essere coerenti con la luce e non diventare macchie decorative.

Gli interni devono avere pavimento, pareti, mobili e porte coerenti con l'esterno. La transizione dentro/fuori deve essere fisicamente e visivamente leggibile.

## Personaggi

- Protagonista con sprite direzionale a quattro direzioni, idle e camminata.
- NPC con silhouette e palette distinguibili; accessori e postura devono contribuire all'identità, non sostituire una caratterizzazione narrativa.
- Ombre di contatto collocate al punto d'appoggio, morbide e non sovrapposte ai piedi.
- Animazioni contenute ma espressive: respirazione, piccoli gesti, sguardi e attività quotidiane.
- Non aggiungere animazioni decorative che aumentano il carico senza migliorare leggibilità o carattere.

## Movimento ambientale

Animare pochi elementi significativi: acqua e riflessi, luce del proiettore, pulviscolo, luce rossa, tende, panni e foglie. Le fasi devono essere sfalsate e deterministiche. L'animazione non deve attirare più attenzione dell'azione principale né compromettere la leggibilità.

## UI e camera

- Camera che segue il personaggio senza ritardo eccessivo.
- HUD discreto, contestuale e leggibile.
- Joystick a sinistra e pulsante azione a destra sui dispositivi touch; il centro dell'azione resta libero.
- Pannelli, dialoghi e archivio devono mantenere margini sicuri e gerarchia tipografica.
- Testo ad alto contrasto e dimensione regolabile; non affidare informazioni soltanto al colore.
- La UI non deve sembrare un menu permanente né trasformare l'archivio in una checklist.

## Stato degli asset prototipali

Sono presenti sprite vettoriali iniziali per protagonista e NPC, 42 props in 14 famiglie, facciate procedurali, set dressing della camera oscura, acqua animata, elementi del cinema, tabellone, ricevuta, pavimentazione e materiali del bar. La piazza usa art/plaza_paving.svg; il bar ha materiali illustrati per intonaco, tegole, porta, vetro, soglia e architrave.

Questi elementi sono **base di prototipazione**, non prova di una direzione artistica finale. Le run CI ne verificano importazione, geometrie o stati, non la resa visiva. Il blockout non può essere promosso a qualità finale senza osservazione in finestra.

## Standard della vertical slice

La prima area da portare a qualità quasi finale è piazza/bar → breve tratto esterno → ingresso e interno della camera oscura. Deve comprendere:
- terreno, pavimentazione e percorsi leggibili;
- un edificio completo di facciata, soglia e interno;
- protagonista e almeno un NPC coerenti per scala, silhouette e ombre;
- una conversazione contestuale;
- una piccola sequenza fotografica;
- un oggetto che cambia dopo l'interazione;
- luce, un elemento animato e soundscape;
- HUD, dialogo e archivio leggibili nel medesimo flusso.

Prima di estendere lo stile definire e registrare:
1. unità di riferimento e altezza del protagonista;
2. dimensione relativa di porte, arredi e props;
3. regola di prospettiva e direzione delle ombre;
4. palette e valori di contrasto;
5. materiali riutilizzabili e loro limiti;
6. densità massima dei dettagli;
7. gerarchia degli elementi interattivi;
8. formato, risoluzione e pipeline degli asset.

## Regola di produzione

Non produrre in massa sprite, tile o props prima del Gate 2. Ogni asset deve avere una funzione leggibile e mantenere la stessa prospettiva. Un dettaglio che ostacola collisioni, hotspot, silhouette o testo va rimosso, anche se esteticamente riuscito.

Ogni ambiente successivo deve partire dalla style sheet approvata. Gli asset placeholder devono essere elencati e sostituiti prima del Gate 4. La qualità verrà giudicata nel gioco in movimento, non nel singolo file SVG.
