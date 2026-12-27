# Ambienti e mappa — La luce latente

## Principio

La cittadina è un piccolo mondo coerente, non una raccolta di schermate. Il giocatore attraversa strade, piazza, ponti e accessi agli edifici in uno spazio continuo. La mappa deve essere compatta, leggibile e interessante da attraversare. Il perimetro e i gate sono definiti in DIREZIONE_E_ROADMAP_1_0.md.

## Sei luoghi-ancora

| Luogo | Funzione primaria | Identità sensoriale | Requisito |
|---|---|---|---|
| Camera oscura | Hub fotografico, archivio e conclusione | Luce rossa, acqua, timer, carta | Punto di ritorno emotivo che cambia con la storia |
| Piazza e bar | Orientamento e vita quotidiana | Voci, tazzine, campane | Riconoscibile e attraversabile senza dialoghi espositivi |
| Vecchia stazione | Attesa, partenze e documenti | Annunci metallici, vento, orologio e registri | Il tabellone e i registri devono essere leggibili |
| Casa dimenticata | Memoria privata e tracce materiali | Legno, polvere e silenzio | Pochi oggetti significativi, non un deposito di indizi |
| Lungofiume e ponti | Pausa, attraversamento e riflesso | Acqua, foglie e traffico distante | Orientamento sicuro e puzzle del riflesso comprensibile |
| Vecchio cinema | Memoria collettiva e immagini in sequenza | Motore del proiettore, sedili e pellicola | La proiezione deve essere una scena memorabile |

I sei luoghi sono poli di funzione diversa, non sei livelli della stessa lunghezza. Se un'area non offre una funzione, un'immagine o un cambiamento specifico, va semplificata o unita a un'altra.

## Geografia prototipale

Il mondo attuale usa una mappa 3200×2200 unità. La piazza è il nodo centrale; la camera oscura è a ovest, la stazione a nord-est, la casa a sud-ovest, il cinema a sud-est e il lungofiume attraversa la parte meridionale. Due ponti attraversano il corso d'acqua.

Questa disposizione è un blockout tecnico. Dimensioni, distanze e percorsi possono cambiare dopo la verifica della scala del personaggio e dei tempi di percorrenza reali. Non ridimensionare la mappa sulla base delle coordinate o di un'ipotesi non misurata.

## Regole di progettazione

- La cittadina deve essere esplorabile senza un menu di destinazioni.
- Porte, soglie e passaggi devono corrispondere alle collisioni fisiche.
- Ogni luogo ha una silhouette, un punto di riferimento e un dettaglio memorabile.
- Ogni visita obbligatoria deve avere una ragione narrativa o ambientale.
- Il backtracking è ammesso se una nuova informazione cambia il significato del luogo; altrimenti va ridotto.
- Nessun tratto di cammino deve allungare artificialmente la durata.
- Le indicazioni sono ambientali e contestuali; niente waypoint permanenti.
- Non tutti gli oggetti devono essere interattivi: i dettagli passivi danno credibilità.
- La camera non deve nascondere porte, percorsi o attori.
- La navigazione va provata con controller, touch e finestra reale.

## Misure da raccogliere in Fase 1

Per ogni percorso registrare tempo, esitazioni, collisioni, inversioni e punti in cui il giocatore perde orientamento. Misurare:
- camera oscura ↔ piazza/bar;
- piazza/bar ↔ stazione;
- piazza/bar ↔ casa;
- piazza/bar ↔ lungofiume;
- lungofiume ↔ cinema;
- ingresso e uscita dei cinque interni.

Non fissare target numerici prima di aver osservato la velocità reale e la scala. Dopo il primo audit, stabilire soglie di percorrenza e correggere solo dove i dati mostrano vuoti o backtracking inutile.

## Evoluzione degli ambienti

I luoghi possono cambiare con la storia: luci che si accendono, porte che si aprono, personaggi che cambiano posizione, oggetti che compaiono o vengono rimossi. Preferire variazioni mirate a simulazioni complesse.

## Stato del prototipo

Nel codice sono presenti mondo continuo, sei punti d'interesse, primi interni, ponti, collisioni procedurali, tre NPC e un kit di props. Il cinema ospita l'episodio della bobina; il lungofiume ospita l'episodio della lastra e il riflesso; la camera oscura ha set dressing prototipale. Gran parte degli ambienti e delle facciate resta geometrica/procedurale e non rappresenta l'art direction finale.

La CI headless verifica varie geometrie, stati e transizioni, ma non la navigazione percepita, la leggibilità in finestra, il sorting visto in movimento o l'attraversamento su hardware. La Fase 1 resta aperta.
