# Verifica del prototipo

Questa checklist separa il codice presente dai test effettivamente eseguiti. Le voci non sono considerate verificate finché non vengono provate con Godot o su una build.

## Presente nel repository

- [x] Progetto Godot 4.x con scena principale Node2D.
- [x] Mondo top-down continuo 3200×2200.
- [x] Personaggio CharacterBody2D con movimento libero, orientamento in quattro direzioni e ciclo di camminata procedurale.
- [x] Camera2D con smoothing e limiti del mondo.
- [x] Input WASD e frecce configurato.
- [x] Joystick virtuale touch e pulsante contestuale.
- [x] Fondale procedurale con strade, edifici, vegetazione, acqua e ponti.
- [x] Collisioni per confini, edifici e corso d'acqua.
- [x] Sei punti d'interesse e primi interni raggiungibili.
- [x] Due NPC con animazione idle, pannello conversazione multi-battuta e dialogo contestuale alla progressione fotografica.
- [x] Scelta narrativa della fotografa: mostrare la fotografia oppure tenerla per sé, con appunti e conseguenze persistenti nel successivo esame della stazione.
- [x] Movimento del protagonista sospeso durante i dialoghi e riabilitato alla chiusura.
- [x] Prima sequenza fotografica interattiva in camera oscura: preparazione, sviluppo, fissaggio e indizio persistente.
- [x] Taccuino consultabile in gioco con appunti raccolti da NPC e fotografia.
- [x] Catena narrativa tra camera oscura, stazione e casa, con due riscontri sbloccati in sequenza dall'indizio fotografico.
- [x] Sorting Y abilitato per personaggio, NPC e 23 props ambientali separati (alberi, panchine e lampioni).
- [x] Workflow GitHub Actions aggiunto per import/parsing, avvio headless e test di regressione gameplay con Godot 4.4.1.
- [x] Test automatico scritto per direzioni cardinali, diagonale, idle/camminata e joystick multitouch; verifica sorting Y, 23 props, progressione fotografica, taccuino, indizi tra tre luoghi, persistenza e recupero dopo perdita di focus.
- [x] Salvataggio periodico locale della posizione e dello stato.

## Da verificare nel motore

- [x] Workflow GitHub Actions Godot 4.4.1 completato: import/parsing e avvio headless per 5 frame superati (commit `b687676`).
- [x] Workflow aggiornato: import/parsing, smoke test e regressione gameplay superati (run 64, commit `ceed7df`).
- [x] Workflow controller e joystick: import/parsing, smoke test e regressione gameplay superati (run 102, commit `39a6c8e`).
- [x] Workflow dialoghi e scelte narrative: import/parsing, smoke test e regressione gameplay superati (run 123, commit `0f2ece9`).
- [x] Aprire/importare il progetto con Godot 4.4.1 in modalità headless CI.
- [ ] Provare il gioco in una finestra grafica e verificare visivamente il mondo.
- [ ] Correggere eventuali errori di parsing o warning.
- [ ] Verificare movimento diagonale, collisioni e velocità.
- [ ] Verificare limiti della camera e ridimensionamento.
- [ ] Verificare tutti gli ingressi/uscite degli interni.
- [ ] Verificare che i due ponti siano attraversabili e l'acqua bloccante.
- [ ] Verificare che gli NPC blocchino correttamente il passaggio e che il giocatore possa interagire da vicino.
- [ ] Provare joystick touch su dispositivo Android.
- [ ] Verificare che il joystick supporti correttamente il multitouch con il pulsante azione.
- [ ] Verificare salvataggio e ripristino posizione in una sessione runtime interattiva.
- [ ] Verificare visivamente e con input reale la sequenza fotografica in camera oscura.
- [ ] Provare viewport 16:9, 20:9 e finestra desktop ridimensionata.
- [ ] Esportare e provare una build Windows.
- [ ] Esportare e provare una build Android fisica.

## Limiti attuali

La grafica è geometrica e procedurale, non la versione artistica finale. Il personaggio usa pose direzionali e un ciclo di camminata disegnati proceduralmente; resta da produrre uno spritesheet originale definitivo. Sono presenti due NPC provvisori con battute iniziali e idle procedurale; mancano cast completo, dialoghi ramificati, audio, animazioni ambientali, ulteriori puzzle fotografici, inventario/archivio completo e contenuto narrativo definitivo. Il progetto ha superato import/parsing, smoke test e test automatico di regressione con Godot 4.4.1 nel run 64 sul commit `ceed7df`. Questo non verifica ancora gameplay visivo, collisioni percepite, input touch su hardware o export. Il test automatizzato del controller, del multitouch e del recupero focus è stato superato in CI (run 102, commit `39a6c8e`). Anche il test dei dialoghi multi-battuta è stato superato in CI (run 105, commit `d1ba2ab`); la run 123 (commit `0f2ece9`) ha verificato entrambe le scelte della fotografa, la loro persistenza e l'effetto sul successivo esame della stazione. Non sono ancora stati verificati gameplay visivo, input touch su hardware, collisioni percepite, export o build su dispositivi reali.
