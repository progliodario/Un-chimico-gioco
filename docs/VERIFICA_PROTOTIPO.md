# Verifica del prototipo

Questa checklist distingue ciò che è presente nel codice da ciò che è stato eseguito. Una casella non va spuntata sulla base della sola implementazione.

## Presente nel repository

- [x] Progetto Godot 4.x e scena principale Node2D.
- [x] Mondo top-down continuo prototipale 3200×2200.
- [x] Player CharacterBody2D, input tastiera/touch, quattro orientamenti e camminata procedurale.
- [x] Camera2D con smoothing.
- [x] Joystick virtuale touch e pulsante contestuale.
- [x] Fondale procedurale con strade, edifici, vegetazione, acqua e ponti.
- [x] Collisioni per confini, edifici, arredi e corso d'acqua.
- [x] Sei punti d'interesse e primi interni.
- [x] Due NPC con idle e dialoghi multi-battuta.
- [x] Scelta della fotografa: mostrare o tenere la stampa, appunti e conseguenza testuale persistente.
- [x] Blocco del movimento durante le conversazioni.
- [x] Sequenza fotografica in tre fasi: preparazione, sviluppo, fissaggio.
- [x] Taccuino testuale con appunti da fotografia e incontri.
- [x] Catena camera oscura → stazione → casa, con riferimento a Lidia.
- [x] Y-sort e 23 props ambientali separati.
- [x] Salvataggio locale ConfigFile e autosave periodico.
- [x] Schema v1, validazione dei dati caricati e protezione da versioni future non supportate.
- [x] Scrittura temporanea, copia `.bak`, recupero da salvataggio corrotto e conservazione del backup dopo una nuova scrittura: test headless superato nella run 132.
- [x] Workflow GitHub Actions con Godot 4.4.1.
- [x] Test headless per controller, joystick, dialoghi, progressione, scelte e persistenza.

## Verifiche effettivamente eseguite

- [x] Import/parsing Godot 4.4.1 in CI.
- [x] Smoke test headless di avvio per 5 frame.
- [x] Test automatico headless della sequenza fotografica e dei dati salvati.
- [x] Test controller direzionale, idle/camminata, diagonale e quattro orientamenti.
- [x] Test joystick: dito proprietario, multitouch, rilascio e perdita focus.
- [x] Test Y-sort e conteggio 23 props.
- [x] Test taccuino, indizi stazione/casa e persistenza.
- [x] Test dialoghi multi-battuta, blocco/sblocco movimento.
- [x] Test entrambe le scelte della fotografa, appunti, persistenza e conseguenza nella stazione.
- [x] GitHub Actions run 132: commit `3f7cf3015d4650f09ae479919c642d466068c81b`, stato completed/success, workflow Godot 4.4.1, inclusa regressione salvataggi e recupero sicuro del backup. [Apri il run](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51868693626).

## Da verificare manualmente o su hardware

- [ ] Aprire il progetto in finestra grafica e osservare il gameplay.
- [ ] Verificare collisioni percepite, velocità, diagonali e navigazione.
- [ ] Verificare porte, ingressi/uscite e attraversamento dei due ponti.
- [ ] Verificare NPC, distanze di interazione e blocchi di movimento.
- [ ] Verificare layout UI su 16:9, 20:9 e finestre ridimensionate.
- [ ] Verificare joystick e pulsante azione in multitouch su Android fisico.
- [ ] Verificare sospensione/ripresa dell'app e recupero input.
- [ ] Verificare salvataggio e ripristino in una sessione reale, inclusi dati assenti/corrotti.
- [ ] Verificare resa visiva della sequenza fotografica e dei dialoghi.
- [ ] Generare ed eseguire una build Windows.
- [ ] Generare, installare ed eseguire una build Android.
- [ ] Misurare prestazioni su un dispositivo Android di fascia media scelto come riferimento.

## Non ancora presenti / limiti

- La grafica è un blockout geometrico/procedurale, non la direzione artistica finale.
- Protagonista e NPC non hanno spritesheet definitivi.
- Il taccuino è testuale, non un archivio illustrato.
- Sono presenti due NPC provvisori, non il cast definitivo.
- La catena 18:10/Lidia è una prima progressione prototipale, non la storia completa.
- Non è implementato un arco completo nei sei luoghi né il finale.
- Mancano ulteriori puzzle fotografici, contenuti definitivi del cinema, audio/musica, opzioni e rifinitura.
- Non risultano prove visive in finestra, test Android fisico o export Windows/Android.

## Regola per aggiornare la checklist

Ogni voce verificata deve indicare un'evidenza riproducibile: run CI e commit per headless, procedura e dispositivo per test manuali, nome/versione dell'artefatto per export. Non trasformare una voce in [x] perché il codice sembra corretto. La roadmap e i gate di fase sono in `DIREZIONE_E_ROADMAP_1_0.md`.
