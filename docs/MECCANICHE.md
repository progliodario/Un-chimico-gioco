# Meccaniche di gioco

## Pilastri

1. Osservare prima di agire.
2. Sperimentare senza punire gli errori ordinari.
3. Scoprire dettagli che cambiano il significato di ciò che si è già visto.
4. Muoversi in un mondo piccolo, ma riconoscibile e interconnesso.

## Esplorazione top-down

Il giocatore controlla direttamente il protagonista in una mappa continua. Non si selezionano luoghi da un elenco: si attraversano strade, piazza, ponti e accessi agli edifici.

- Movimento con WASD/frecce su Windows.
- Joystick virtuale e pulsante contestuale su Android.
- Camera che segue il personaggio.
- Collisioni con muri, arredi e acqua.
- Porte e passaggi per entrare e uscire dagli interni; l'uscita è vincolata al vano porta, non al semplice superamento di una coordinata Y.
- Interazioni contestuali a distanza ravvicinata.
- Sorting verticale per collocare personaggi, NPC e props nello spazio.
- Il protagonista aggiorna la direzione verso cui guarda in base al movimento e usa un ciclo di camminata procedurale; il joystick torna allo stato idle al rilascio.

## Personaggi

Gli NPC devono essere incontrati fisicamente nello spazio. Avvicinandosi compare l'azione contestuale per parlare. Le conversazioni sono brevi e specifiche del personaggio; lo stato dei primi incontri viene salvato. Il prototipo ora usa un pannello dedicato con più battute, avanzamento tramite pulsante o tasto E e un appunto aggiunto al taccuino al termine del primo incontro. Il dialogo della fotografa cambia dopo aver sviluppato la prima immagine, collegando il suo consiglio al prossimo luogo da esplorare. In un secondo incontro, dopo aver sviluppato la fotografia, il giocatore può mostrarle la stampa oppure tenerla per sé. La scelta viene salvata, aggiunge un appunto specifico e modifica il testo del successivo esame della stazione. Il protagonista viene fermato durante il dialogo per evitare movimenti involontari.

Nel prototipo sono presenti tre figure provvisorie:
- Il barista, all'interno del bar in piazza.
- La fotografa, vicino al lungofiume.
- Marta, ex addetta alla biglietteria, nella sala d'attesa della stazione.

Gli attori usano sprite vettoriali originali e idle leggero. Marta è interagibile anche dentro l'edificio; il suo dialogo cambia dopo la scoperta nella casa e sblocca un ricordo consultabile nell'archivio. Il cast e gli archi definitivi devono ancora essere scritti.

## Camera oscura: primo puzzle

La prima fotografia introduce una sequenza comprensibile:
1. Preparare ed esporre la carta.
2. Immergerla nel rivelatore e attendere che l'immagine emerga.
3. Fissare l'immagine per renderla stabile.

La sequenza è ora prototipata nella camera oscura: il giocatore raggiunge il banco e usa l'interazione contestuale per preparare la carta, sviluppare l'immagine e fissarla. Ogni passaggio aggiorna il suggerimento; al fissaggio viene registrato un indizio sul retro della fotografia. Dopo il completamento, l'immagine può essere riguardata. Lo stato e la nota sono inclusi nel salvataggio.

La sequenza è volutamente breve. Non vuole simulare un laboratorio professionale: insegna che ogni trasformazione ha condizioni e tempi, e che alcuni passaggi non si possono invertire. Il giocatore deve capire l'ordine osservando i risultati, non consultando un manuale.

## Interazioni e taccuino

Gli oggetti e i luoghi offrono osservazioni contestuali. I dialoghi dei tre personaggi sono definiti in `scripts/dialogue_catalog.gd`, che restituisce battute e disponibilità di scelta in base agli incontri precedenti, alla fotografia sviluppata e ai luoghi scoperti. Il catalogo separa il contenuto testuale dal flusso di presentazione del mondo.

L'archivio si apre dal pulsante ARCHIVIO dell'HUD. Mostra schede illustrate sbloccate con le scoperte: stampa delle 18:10, riscontro sul tabellone, busta della casa, scelta di condividere o trattenere la fotografia, bobina del cinema e lastra del lungofiume. Gli appunti completi restano leggibili nella parte inferiore. Le miniature sono disegni originali realizzati con primitive CanvasItem in Godot; il sistema non assegna punteggi e non dichiara quale interpretazione sia corretta.

## Soundscape ambientale

Tre loop originali accompagnano la cittadina, la camera oscura e il vecchio cinema. Il sistema seleziona il file in base al locale attivo e mantiene il volume contenuto. I file sono WAV mono a 11.025 Hz generati proceduralmente, senza campioni esterni. La regressione ne verifica il caricamento, ma non sostituisce un ascolto qualitativo su speaker e cuffie.

## Vecchio cinema: secondo episodio fotografico

Il cinema introduce una grammatica diversa dalla camera oscura: il giocatore non sviluppa un negativo, ma recupera una bobina incompleta. Nella sala di proiezione può allineare i segni di registro e avviare il proiettore. La sequenza mostra una persona che lascia un pacco sotto la panchina della stazione; il fotogramma successivo è bruciato e non mostra chi lo raccolga. Il completamento aggiunge un appunto e una scheda nell'archivio. Lo stato `visited.cinema_reel_stage` è persistente e usa il dizionario di progressione già salvato.

## Terzo episodio fotografico: il riflesso del lungofiume

Dopo la proiezione della bobina del cinema, il giocatore può esaminare una lastra nascosta tra le pietre del ponte. Il primo passaggio recupera la lastra e riconosce le tacche di registro; il secondo la allinea al riflesso dell'acqua. I suggerimenti contestuali seguono la fase attuale e il dialogo della fotografa mantiene la priorità quando il giocatore le è vicino. L'immagine restituisce due ombre, ma non i volti né la direzione del cammino. L'episodio aggiunge una nota e una scheda illustrata; Marta e la fotografa reagiscono in modo diverso, senza trasformare il riflesso in una prova conclusiva. Lo stato `visited.river_reflection_stage` è persistente e aggiorna anche l'illustrazione della lastra (`scripts/river_plate_art.gd`).

## Quarto movimento: ciò che resta

Dopo il completamento della prima fotografia, il riscontro alla stazione, la memoria nella casa, la bobina del cinema, la lastra del lungofiume e la scelta di mostrare o custodire la stampa con la fotografa, il banco della camera oscura rende disponibile l'ultima decisione. L'interazione apre una breve scena dialogata con tre opzioni:

- **Condividi:** rendere le immagini consultabili nel paese, lasciando accanto anche i dubbi e i limiti delle fotografie.
- **Restituisci:** preparare le immagini che potrebbero avere un destinatario e custodire anonime quelle senza un nome certo.
- **Custodisci:** conservare le stampe senza attribuire loro una storia definitiva.

La decisione viene registrata una sola volta in `visited.archive_ending_choice`, aggiunge un appunto persistente e una scheda illustrata nell'archivio. Il banco mostra poi un richiamo all'esito scelto; non è possibile riaprire la scena per cambiare decisione. Nei dialoghi successivi barista, Marta e fotografa reagiscono in modo distinto all'esito; nessuna reazione trasforma la scelta in una spiegazione definitiva degli eventi. La scelta lascia una traccia fisica sul banco della camera oscura: stampe consultabili, buste preparate o scatola d'archivio. La rappresentazione è ricostruita dal valore salvato e non introduce un nuovo sistema di inventario. La regressione headless verifica la sincronizzazione dello stato, non il disegno su schermo. La regressione copre prerequisiti, tre opzioni, aggiornamento dell'archivio, persistenza e blocco della ripetizione. La struttura narrativa è implementata ma non è ancora una scena finale rifinita: mancano verifica visiva, sound design conclusivo e validazione del ritmo in una partita completa.

## Salvataggio

Il prototipo conserva localmente:
- posizione del personaggio;
- luogo interno corrente, se presente;
- luoghi visitati e conversazioni già avvenute;
- note raccolte;
- avanzamento della prima sequenza fotografica e degli episodi del cinema/lungofiume.

Il salvataggio usa lo schema v1, scrive prima su un file temporaneo e conserva una copia `.bak` dell’ultimo stato valido. Un flush esplicito avviene anche su sospensione dell'app, perdita del focus, chiusura della finestra e richiesta Android di ritorno/uscita. Se il file principale non è leggibile, il caricamento tenta il backup; se entrambi non sono validi, le scritture vengono bloccate per non sovrascrivere dati potenzialmente recuperabili. I valori caricati vengono limitati a intervalli coerenti. Le future modifiche allo schema richiederanno migrazioni esplicite e test dedicati.

## Prossimo incremento di gameplay

La priorità è realizzare e verificare in finestra una vertical slice artistica: micro-area esterna e camera oscura, protagonista e un NPC coerenti, dialogo, puzzle fotografico, riscontro e soundscape. I tre episodi attuali sono prototipi giocabili e non sostituiscono la storia completa.


## Perimetro e priorità

Le meccaniche definitive incluse nella 1.0 e quelle esplicitamente escluse sono elencate in `DIREZIONE_E_ROADMAP_1_0.md`. Questo documento descrive i sistemi attuali e i requisiti di design, non una lista di funzionalità già completate.

La prossima verifica di gameplay deve concentrarsi sulla resa in finestra e sulla vertical slice artistica. L'archivio illustrato è già presente in forma prototipale e va rifinito senza trasformarlo in un quest log generico. Evitare inventario, crafting o quest system generici: introdurli solo se una necessità concreta della storia li richiede.
