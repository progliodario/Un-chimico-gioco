# Verifica del prototipo

Questa checklist distingue ciò che è stato implementato da ciò che deve ancora essere verificato nel motore. Non considerare una voce superata finché non è stata provata in Godot o su una build reale.

## Struttura già presente nel codice

- [x] Sei luoghi definiti: camera oscura, piazza, stazione, casa, lungofiume e cinema.
- [x] Mappa con accesso rapido ai luoghi.
- [x] Collegamenti locali tra ambienti.
- [x] Due o più interazioni esplorative per ambiente.
- [x] Sequenza fotografica in tre passaggi: esposizione, sviluppo e fissaggio.
- [x] Taccuino con gli indizi raccolti.
- [x] Fondali procedurali differenti per i sei ambienti.
- [x] Layout con scorrimento verticale per schermi piccoli.
- [x] Salvataggio locale di luogo corrente, luoghi visitati, note e avanzamento della fotografia.

## Verifiche ancora da eseguire

- [ ] Aprire il progetto con la versione stabile di Godot 4.x.
- [ ] Correggere eventuali errori di parsing o warning.
- [ ] Verificare che ogni fondale si ridisegni correttamente al cambio luogo e al ridimensionamento.
- [ ] Provare tutti i pulsanti con mouse e touch.
- [ ] Verificare che il feedback delle interazioni sia sempre visibile.
- [ ] Chiudere e riaprire il gioco per verificare il salvataggio.
- [ ] Provare viewport 16:9, 20:9 e finestra desktop ridimensionata.
- [ ] Verificare contrasto, dimensione del testo e aree touch.
- [ ] Esportare una build Windows.
- [ ] Esportare una build Android e provarla su un dispositivo fisico.

## Limite noto

Il prototipo attuale usa descrizioni e fondali geometrici generati via codice. Non è ancora una versione artistica completa, non contiene audio, animazioni ambientali, personaggi animati o esplorazione libera con movimento. Questi elementi vanno aggiunti dopo la validazione della struttura di gioco, senza confondere lo stato del codice con una build già testata.
