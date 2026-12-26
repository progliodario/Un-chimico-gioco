## 2026-12-26 — HUD adattivo per schermi mobili

- Riorganizzato il layout dell'interfaccia in base alla larghezza del viewport: pannello titolo e archivio non si sovrappongono, i controlli touch mantengono una distanza minima, il suggerimento si sposta sopra joystick e pulsante d'interazione sui viewport stretti, mentre i dialoghi si ridimensionano.
- Aggiunta una regressione headless che esercita viewport 360×640 e 853×480 e verifica la separazione dei pannelli e dei controlli.
- La prima run 277 ha individuato due difetti introdotti nel refactoring (inizializzazione del pannello superiore e rientro del blocco responsive); corretti entrambi. Run 278 sul commit 02b72d6a0a8154b3c189679fc2af2b34d9a88c7d completed/success. [Apri la run 278](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51880985457).
- La verifica headless controlla gli offset e la logica di layout, non l'aspetto finale o la risposta al tocco su un dispositivo fisico.
