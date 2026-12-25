# Changelog di sviluppo

## 2026-12-26 — Scelta narrativa e dialoghi senza movimento involontario

- Aggiunta alla seconda conversazione della fotografa una scelta: mostrare la fotografia oppure tenerla per sé.
- Le due opzioni producono appunti differenti, uno stato persistente e una conseguenza leggibile al successivo esame della stazione.
- Il protagonista resta fermo durante le conversazioni; il movimento viene riabilitato alla chiusura del pannello.
- Il test headless copre entrambe le scelte, gli appunti, il salvataggio e il riscontro successivo in stazione. GitHub Actions run 123 sul commit `0f2ece9` ha superato import/parsing, smoke test e regressione gameplay.

## 2026-12-26 — Dialoghi contestuali in-world

- Sostituita la battuta singola nell'HUD con un pannello conversazione leggibile e sequenze di dialogo multi-battuta per il barista e la fotografa.
- Il dialogo della fotografa cambia in base al completamento della fotografia, così l'incontro richiama la progressione effettiva del giocatore.
- Il giocatore avanza con il pulsante del pannello o con E; l'incontro viene registrato e l'ultima battuta diventa un appunto solo alla chiusura del dialogo.
- Esteso il test headless per apertura, avanzamento, chiusura e persistenza delle conversazioni; la GitHub Actions run 105 sul commit `d1ba2ab` ha superato import/parsing, smoke test e regressione gameplay, inclusi i dialoghi.

## 2026-12-26 — Recupero input dopo perdita di focus

- Il joystick azzera direzione e dito proprietario quando la finestra o l'applicazione perde il focus.
- Il test usa le costanti di notifica qualificate tramite `Control`, come richiesto dal contesto `SceneTree`.
- GitHub Actions run 102 sul commit `39a6c8e` ha superato import/parsing, smoke test e regressione gameplay, inclusi multitouch e recupero dopo perdita di focus.

## 2026-12-26 — Controller direzionale del protagonista

- Aggiornato `scripts/player.gd` con quattro pose leggibili (su, giù, sinistra, destra), orientamento coerente anche in diagonale e ciclo di camminata con arti animati.
- Il controller distingue camminata e idle e azzera correttamente il movimento touch al rilascio.
- Estratta la logica di posa in un metodo deterministico per renderla testabile senza dipendere dal clock fisico del motore.
- Esteso il test headless per le quattro direzioni, le diagonali, il ciclo di camminata e il ritorno idle; il test pulisce anche il file di salvataggio prima dell'esecuzione per essere ripetibile.
- Aggiunta la simulazione di tocchi concorrenti sul joystick: un secondo dito non deve modificare la direzione posseduta dal primo, e il rilascio del dito attivo deve azzerare il movimento.
- Il joystick ora si azzera anche quando la finestra perde il focus, evitando che il protagonista continui a muoversi dopo notifiche, cambi app o interruzioni del sistema operativo. Aggiunto un test dedicato; GitHub Actions run 102 sul commit `39a6c8e` ha superato import/parsing, smoke test e regressione gameplay.

## 2026-12-26 — Prima vertical slice narrativa e profondità ambientale

- Implementata nella camera oscura una sequenza interattiva in tre fasi: preparazione, sviluppo e fissaggio.
- La stampa cambia aspetto durante lo sviluppo; il fissaggio rivela un indizio registrato nel taccuino persistente.
- Aggiunta un'interfaccia TACCUINO per consultare le osservazioni raccolte dagli NPC e dagli oggetti.
- Collegata la fotografia alla stazione: il tabellone offre un riscontro che sblocca una busta nella casa dimenticata; ricevuta e messaggio per Lidia completano la prima catena narrativa tra tre luoghi.
- Spostati alberi, panchine e lampioni in 23 nodi autonomi; il sorting Y li ordina con protagonista e NPC.
- Aggiunto un test headless di regressione per il sorting, le tre fasi, il taccuino, la catena narrativa, i salvataggi e la prevenzione dei duplicati; GitHub Actions run 64 sul commit `ceed7df` ha superato import/parsing, smoke test e test gameplay.
- Aggiornati README, direzione creativa, meccaniche, piano tecnico, checklist e contesto canonico.
- **Ancora da verificare:** resa grafica in finestra, collisioni percepite, input multitouch e test Android/Windows.


Questo registro riassume gli incrementi significativi. Per lo stato completo leggere `docs/CONTESTO_PER_NUOVE_CHAT.md`.

## 2026-12-26 — Direzione 2D semi-open-world e continuità del progetto

- Recepite le indicazioni dell'utente: il gioco deve essere un vero 2D top-down esplorabile, non una successione di schermate.
- Sostituita la scena principale con un mondo continuo 3200×2200.
- Aggiunti controller CharacterBody2D, camera con smoothing, collisioni, controlli WASD/frecce e joystick touch.
- Aggiunti hotspot, pulsante contestuale, porte e primi interni nello stesso spazio.
- Aggiunti due NPC con idle procedurale, collisione e dialoghi contestuali.
- Aggiunto autosalvataggio periodico locale.
- Rimossi gli script del vecchio prototipo a schermate.
- Aggiunto workflow GitHub Actions per import, parsing e smoke test headless con Godot 4.4.1; il workflow è stato eseguito con successo.
- Definita la direzione artistica: illustrazione 2D stratificata; il blockout geometrico è provvisorio.
- Aggiornato il contesto canonico per nuove chat e la checklist.
- GitHub Actions ha superato import/parsing e avvio headless per 5 frame con Godot 4.4.1 (commit `b687676`).
- **Ancora da verificare:** gameplay visivo, input touch su hardware ed export Android/Windows.

## 2026-12-26 — Passaggio al mondo 2D top-down continuo

- Sostituita la scena principale a schermate con un mondo Node2D continuo.
- Aggiunti movimento libero CharacterBody2D, camera con smoothing e limiti del mondo.
- Aggiunti controlli WASD/frecce e joystick virtuale touch.
- Disegnata una prima cittadina procedurale con strade, edifici, alberi, acqua e ponti.
- Aggiunte collisioni di base, hotspot e interazione contestuale.
- Aggiunti primi interni raggiungibili dalle porte degli edifici.
- Aggiunto salvataggio periodico locale di posizione e stato.
- Aggiornati README, direzione creativa, mappa, piano tecnico e checklist.
- Aggiunto contesto canonico per nuove chat.
- **Non verificato:** il progetto non è stato eseguito con Godot; parsing, runtime, collisioni e export restano da testare.

## 2026-12-26 — Inizializzazione concept

- Definito il concept originale "La luce latente".
- Definiti tono poetico/realistico, durata 2–4 ore e piattaforme Android/Windows.
- Iniziato il prototipo di interazione fotografica e la documentazione.
