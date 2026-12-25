# La luce latente

Un'avventura narrativa 2D top-down, esplorabile e touch-first, ispirata ai temi della trasformazione, della memoria, del controllo e dell'imprevedibilità umana.

## Visione

Non è un adattamento di "Un chimico" e non ne riprende trama, personaggi o testi. Racconta una storia autonoma in una cittadina italiana di provincia, dove il giocatore riordina l'archivio di una camera oscura e scopre frammenti di vite attraverso fotografie, oggetti e incontri.

La chimica fotografica è una grammatica interattiva, non un esame di scienze. Il tema centrale è il limite tra ciò che possiamo trasformare o controllare e ciò che possiamo soltanto comprendere con attenzione.

## Esperienza e ambito

- Durata obiettivo: 2–4 ore.
- Android è la piattaforma primaria; Windows è supportato.
- Gioco 2D top-down con movimento libero, telecamera che segue il personaggio e luoghi fisicamente collegati.
- Mondo compatto semi-open-world: una cittadina esplorabile senza selezione di schermate tra le aree.
- Interazioni contestuali, enigmi fotografici, pochi personaggi memorabili e scelte narrative contenute.
- Direzione artistica 2D curata, con ambienti leggibili, animazioni, atmosfera e sound design; non si punta al fotorealismo.
- Nessun combattimento, crafting esteso o mondo aperto enorme.

## Ambienti previsti

- Camera oscura e laboratorio fotografico.
- Piazza e bar.
- Vecchia stazione.
- Casa dimenticata.
- Lungofiume e ponti.
- Vecchio cinema.

Gli ambienti sono quartieri e interni dello stesso mondo. Gli edifici devono essere accessibili da porte e passaggi, non rappresentati come destinazioni di un menu.

## Controlli

- Android: joystick virtuale e pulsante contestuale.
- Windows: WASD o frecce per muoversi, E per interagire.
- La stessa esperienza e le stesse regole di gioco su entrambe le piattaforme.

## Stato del progetto

È stato avviato il passaggio dal vecchio prototipo a schermate a un mondo continuo: mappa 2D top-down, movimento del personaggio, camera, collisioni, joystick touch, punti d'interesse, primi interni accessibili e due NPC con dialoghi contestuali. La camera oscura ora contiene una prima sequenza fotografica giocabile in tre passaggi (preparazione, sviluppo e fissaggio), con un indizio narrativo salvato e consultabile nel taccuino di gioco. L'indizio conduce poi a una breve catena di scoperte nella stazione e nella casa dimenticata. Alberi, panchine e lampioni sono ora nodi separati ordinati in profondità rispetto al personaggio e agli NPC. Il protagonista ha pose procedurali distinte nelle quattro direzioni e un primo ciclo di camminata con movimento degli arti e oscillazione del corpo. Il disegno geometrico è ancora un blockout tecnico, non la grafica finale. Il workflow GitHub Actions Godot 4.4.1 aveva superato import/parsing e avvio headless per 5 frame sul commit `b687676`; il workflow aggiornato ha superato import/parsing, avvio headless e test automatico della catena narrativa nel run 64 (commit `ceed7df`); il test del controller, del multitouch e del recupero dopo perdita di focus è superato in CI (run 102); anche i dialoghi multi-battuta sono superati (run 105). La nuova scelta narrativa della fotografa, entrambe le alternative, le conseguenze nella stazione e il blocco del movimento durante le conversazioni sono superati nella run 123 (commit `0f2ece9`). Restano da verificare il gameplay in finestra, i controlli su hardware e le build Android/Windows.

**Per riprendere il lavoro in una nuova chat:** leggere prima [Contesto canonico](docs/CONTESTO_PER_NUOVE_CHAT.md), poi [Changelog](docs/CHANGELOG.md), [Direzione artistica 2D](docs/DIREZIONE_ARTISTICA_2D.md) e [Checklist di verifica](docs/VERIFICA_PROTOTIPO.md).

## Motore

Godot 4.x con GDScript. La scelta è motivata da un progetto 2D contenuto e dalla necessità di esportare su Android e Windows. La compatibilità deve essere dimostrata con test reali prima di dichiarare una build funzionante.

## Regola di sviluppo

Ogni modifica deve aggiornare il codice e la documentazione di progetto, in particolare il contesto per le sessioni future. Non dichiarare test, esportazioni o funzionalità verificate se non sono state realmente eseguite.
