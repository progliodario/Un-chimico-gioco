# Verifica del prototipo

Questa checklist separa il codice presente dai test effettivamente eseguiti. Le voci non sono considerate verificate finché non vengono provate con Godot o su una build.

## Presente nel repository

- [x] Progetto Godot 4.x con scena principale Node2D.
- [x] Mondo top-down continuo 3200×2200.
- [x] Personaggio CharacterBody2D con movimento libero.
- [x] Camera2D con smoothing e limiti del mondo.
- [x] Input WASD e frecce configurato.
- [x] Joystick virtuale touch e pulsante contestuale.
- [x] Fondale procedurale con strade, edifici, vegetazione, acqua e ponti.
- [x] Collisioni per confini, edifici e corso d'acqua.
- [x] Sei punti d'interesse e primi interni raggiungibili.
- [x] Due NPC con animazione idle e dialoghi contestuali iniziali.
- [x] Sorting Y abilitato per personaggio e NPC.
- [x] Workflow GitHub Actions aggiunto per import/parsing e avvio headless con Godot 4.4.1.
- [x] Salvataggio periodico locale della posizione e dello stato.

## Da verificare nel motore

- [ ] Verificare esito del workflow GitHub Actions Godot 4.4.1 (non risulta ancora alcuna run).
- [ ] Aprire il progetto con una versione stabile di Godot 4.x.
- [ ] Correggere eventuali errori di parsing o warning.
- [ ] Verificare movimento diagonale, collisioni e velocità.
- [ ] Verificare limiti della camera e ridimensionamento.
- [ ] Verificare tutti gli ingressi/uscite degli interni.
- [ ] Verificare che i due ponti siano attraversabili e l'acqua bloccante.
- [ ] Verificare che gli NPC blocchino correttamente il passaggio e che il giocatore possa interagire da vicino.
- [ ] Provare joystick touch su dispositivo Android.
- [ ] Verificare che il joystick supporti correttamente il multitouch con il pulsante azione.
- [ ] Verificare salvataggio e ripristino posizione.
- [ ] Provare viewport 16:9, 20:9 e finestra desktop ridimensionata.
- [ ] Esportare e provare una build Windows.
- [ ] Esportare e provare una build Android fisica.

## Limiti attuali

La grafica è geometrica e procedurale, non la versione artistica finale. Il personaggio ha una rappresentazione e un movimento essenziali, senza spritesheet. Sono presenti due NPC provvisori con battute iniziali e idle procedurale; mancano cast completo, dialoghi ramificati, audio, animazioni ambientali, puzzle integrati nel mondo, inventario/archivio completo e contenuto narrativo definitivo. Il progetto non è stato eseguito con Godot in questa sessione: nessun test runtime o export può essere dichiarato superato.
