# Changelog di sviluppo

## 2026-12-26 — Salvataggio versionato e recuperabile

- Introdotto schema di progressione v1 con validazione di posizione, conversazioni, note e avanzamento fotografico.
- Scrittura tramite file temporaneo e copia `.bak` del precedente salvataggio valido; ripristino del backup se la sostituzione fallisce.
- Recupero dal backup quando il file principale è corrotto; scritture bloccate se i dati esistenti sono illeggibili o appartengono a uno schema futuro non supportato.
- Estesa la regressione headless per verificare schema v1 e recupero da file corrotto. GitHub Actions run 132 sul commit `3f7cf3015d4650f09ae479919c642d466068c81b`: completed/success, tutti e tre gli step di validazione superati, inclusa la regressione che garantisce la conservazione del backup valido dopo il recupero.
- Corretto il caso limite in cui un autosalvataggio dopo il recupero avrebbe potuto sostituire il backup valido con il file corrotto: il backup recuperato resta protetto fino al completamento di una nuova scrittura.

## 2026-12-26 — Direzione di prodotto e roadmap 1.0

- Eseguito audit documentale della repository: README, direzione creativa e artistica, arco narrativo, ambienti, meccaniche, piano tecnico, checklist, handoff, workflow, scene e script principali.
- Aggiunto `DIREZIONE_E_ROADMAP_1_0.md` come fonte vincolante per identità, pilastri, perimetro, non-obiettivi, struttura dell'esperienza, direzione audiovisiva, fasi e gate di release.
- Riscritti README, contesto canonico, piano tecnico e checklist per eliminare riferimenti CI superati e separare implementazione da verifiche reali.
- Confermato lo stato CI: run 128 sul commit `ccb23c95ba7f0332492cd3bcf52b9a3bcc976205`, completed/success.
- Nessuna modifica al gameplay in questa tranche: intervento focalizzato su coerenza, direzione e handoff; nessuna nuova verifica di gioco è stata eseguita.

## 2026-12-26 — Scelta narrativa e dialoghi senza movimento involontario

- Aggiunta alla seconda conversazione della fotografa una scelta: mostrare la fotografia oppure tenerla per sé.
- Le due opzioni producono appunti differenti, uno stato persistente e una conseguenza leggibile al successivo esame della stazione.
- Il protagonista resta fermo durante le conversazioni; il movimento viene riabilitato alla chiusura del pannello.
- Il test headless copre entrambe le scelte, gli appunti, il salvataggio e il riscontro successivo in stazione. La CI run 123 sul commit `0f2ece9` ha superato import/parsing, smoke test e regressione gameplay.

## 2026-12-26 — Dialoghi contestuali in-world

- Aggiunto pannello conversazione con sequenze multi-battuta per barista e fotografa.
- Il dialogo della fotografa cambia in base al completamento della fotografia.
- Avanzamento tramite pulsante o E; il primo incontro aggiunge un appunto al taccuino.
- Test headless dei dialoghi; run 105 sul commit `d1ba2ab` superata.

## 2026-12-26 — Recupero input dopo perdita di focus

- Il joystick azzera direzione e dito proprietario quando finestra o applicazione perdono il focus.
- Test di multitouch, rilascio e recupero focus; run 102 sul commit `39a6c8e` superata.

## 2026-12-26 — Controller direzionale del protagonista

- Quattro pose leggibili, orientamento stabile in diagonale e ciclo di camminata procedurale.
- Test automatici di direzioni, idle e camminata.

## Nota sulla cronologia

Le run 64, 102, 105 e 123 sono milestone storiche. La verifica più recente registrata al momento dell'aggiornamento documentale è la run 128 sul commit `ccb23c95ba7f0332492cd3bcf52b9a3bcc976205`. Per lo stato attuale consultare sempre GitHub Actions e il commit HEAD di `main`; non dedurre che una run storica verifichi modifiche successive.
