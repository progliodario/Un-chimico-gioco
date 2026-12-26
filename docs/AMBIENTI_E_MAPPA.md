# Ambienti e mappa — La luce latente

## Principio

La cittadina è un piccolo mondo coerente, non una raccolta di schermate. Il giocatore attraversa strade, piazza, ponti e accessi agli edifici in uno spazio continuo. La mappa deve essere compatta, leggibile e interessante da attraversare. Le decisioni di scope e i gate sono in `DIREZIONE_E_ROADMAP_1_0.md`.

## Luoghi e funzione

| Luogo | Funzione di gioco/narrativa | Identità sensoriale |
|---|---|---|
| Camera oscura | Meccanica fotografica centrale e archivio | Luce rossa, acqua, timer, carta; loop ambientale dedicato |
| Piazza e bar | Orientamento e incontri quotidiani | Voci, tazzine, campane |
| Vecchia stazione | Attese, partenze e tracce del passato; Marta conserva registri e ricordi della biglietteria | Annunci metallici, vento, orologio, carta dei registri |
| Casa dimenticata | Oggetti e memoria privata | Legno, polvere, scricchiolii |
| Lungofiume | Pausa, attraversamento e terzo episodio fotografico: una lastra viene allineata al riflesso del ponte | Acqua, foglie, traffico distante; loop cittadino |
| Vecchio cinema | Immagini in movimento e memoria collettiva; secondo episodio fotografico con bobina incompleta | Motore del proiettore, sedili, pellicola che scorre; loop dedicato |

## Geografia prototipale

Il mondo attuale usa una mappa 3200×2200 unità. La piazza è il nodo centrale; la camera oscura è a ovest, la stazione a nord-est, la casa a sud-ovest, il cinema a sud-est e il lungofiume attraversa la parte meridionale. Due ponti attraversano il corso d'acqua.

Questa disposizione è un blockout tecnico. Dimensioni, distanze e percorsi possono essere corretti dopo aver verificato la scala del personaggio e la leggibilità in finestra e su telefono. Non aggiungere superficie per il solo gusto di ingrandire la mappa.

## Regole di progettazione

- Niente menu di destinazioni come struttura primaria.
- Movimento libero e collisioni su terreno, edifici e acqua.
- Porte e passaggi fisici per accedere agli interni.
- Ogni luogo deve avere silhouette, palette, suoni e dettagli riconoscibili.
- Ogni area deve offrire una ragione narrativa o ambientale per essere visitata.
- Percorsi leggibili, backtracking contenuto e orientamento naturale.
- La telecamera segue il personaggio senza ritardi eccessivi.
- UI e controlli leggibili su Android in orizzontale.
- Non tutti gli oggetti devono essere interattivi: i dettagli passivi danno credibilità e ritmo.

## Evoluzione degli ambienti

I luoghi possono cambiare con la storia: luci che si accendono, porte che si aprono, personaggi che si spostano, oggetti che compaiono o vengono rimossi. Preferire variazioni mirate a simulazioni complesse.

## Stato del prototipo

Nel codice sono presenti mondo continuo top-down, sei punti d'interesse, primi interni, ponti, collisioni procedurali, tre NPC e un kit di 42 props originali in 14 famiglie distribuiti tra i quartieri; Marta è interagibile dentro la sala d'attesa. Il vecchio cinema ospita il secondo episodio fotografico con allineamento e proiezione della bobina; il lungofiume ospita il terzo episodio, con una lastra illustrata visibile sul bordo, allineata al riflesso dell'acqua, che restituisce due ombre non identificabili, e un livello separato di increspature animate; i suggerimenti cambiano con la fase e il dialogo della fotografa prevale quando il giocatore le è vicino. La camera oscura dispone di un primo set dressing dedicato, mentre le facciate principali hanno un primo livello di dettaglio (tetti, insegne, cornici, persiane e porte), mentre il resto della grafica resta geometrico/procedurale e non rappresenta l'art direction finale.

La CI headless ha superato import/parsing, smoke test e regressione delle increspature nel run 187 (commit `aaaf961a79c3e287fddbeed7bc01ae4567350fbf`), verificando la fase animata ma non il rendering. Il primo passaggio architettonico è stato importato e sottoposto a smoke test nel run 189 (commit `ba155960642888131691fad45546c9b9fd311843`); non equivale a verifica visiva. Il kit di 42 props è coperto dalla run 185; il terzo episodio e la lastra illustrata sono documentati nelle run 172 e 176. Questo non verifica visivamente la navigazione, la leggibilità della mappa, l'attraversamento percepito dei ponti o la giocabilità su hardware. Consultare `VERIFICA_PROTOTIPO.md` per lo stato delle prove.
