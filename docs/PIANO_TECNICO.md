# Piano tecnico iniziale

## Scelta del motore

Godot 4.x, progetto 2D con GDScript.

Motivazioni:
- esportazione nativa per Android e Windows;
- pipeline 2D adatta a un'avventura narrativa con interfaccia ricca;
- dimensioni e complessità contenute;
- controlli touch e mouse gestibili con le stesse scene;
- licenza open source e assenza di royalty.

La scelta sarà confermata con un prototipo esportato realmente su entrambe le piattaforme, non soltanto con l'avvio nell'editor.

## Piattaforma primaria

Android è il riferimento di progettazione:
- orientamento orizzontale per dare spazio alla fotografia e agli strumenti della camera oscura;
- pulsanti e aree interattive dimensionati per il tocco;
- interfaccia adattiva per diverse proporzioni;
- salvataggi locali affidabili;
- attenzione a memoria, caricamento e prestazioni su dispositivi di fascia media.

Windows riceverà supporto a mouse e tastiera senza introdurre una modalità di gioco separata.

## Architettura prevista

- Scene indipendenti per menu, esplorazione, camera oscura, dialoghi e archivio.
- Dati narrativi separati dalla logica delle scene.
- Sistema di interazione riutilizzabile per oggetti e punti d'interesse.
- Sistema di salvataggio versionato, con progressione e stato degli enigmi.
- Gestione centralizzata di audio, impostazioni e transizioni.
- Localizzazione predisposta fin dall'inizio, anche se inizialmente verrà pubblicata una sola lingua.

## Strategia di sviluppo

1. Prototipo giocabile della camera oscura.
2. Verifica di controlli, leggibilità e risoluzioni su Android e Windows.
3. Vertical slice con una fotografia completa, un personaggio e una breve scena esplorabile.
4. Definizione del ritmo e della durata sulla base del prototipo.
5. Produzione dei contenuti narrativi e degli ambienti.
6. Test di salvataggi, accessibilità, prestazioni ed esportazione.
7. Rifinitura e release.

## Regola di ambito

Non aggiungere sistemi solo perché tecnicamente possibili. Ogni funzione deve migliorare la storia, il piacere degli enigmi o la qualità d'uso. Se un elemento non sostiene questi obiettivi, va semplificato o eliminato.
