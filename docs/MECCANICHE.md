# Meccaniche di gioco — specifica e stato

## Pilastri

1. Osservare prima di agire.
2. Sperimentare senza punire gli errori ordinari.
3. Scoprire dettagli che cambiano la lettura di ciò che si è già visto.
4. Muoversi in un mondo piccolo, riconoscibile e interconnesso.
5. Ricevere sempre un feedback comprensibile dopo un'azione.

## Esplorazione top-down

Il protagonista si muove in un mondo continuo. Non si selezionano luoghi da un elenco: si attraversano strade, piazza, ponti e accessi agli edifici.

- Windows: WASD/frecce; interazione E o Space; archivio J; chiusura archivio Escape; mouse per la UI.
- Android: joystick virtuale e pulsante contestuale.
- Camera che segue il personaggio senza ritardi eccessivi.
- Collisioni con muri, arredi, confini e acqua; i ponti devono essere attraversabili in entrambe le direzioni.
- Porte fisiche: ingresso e uscita devono corrispondere al vano visibile.
- Interazioni contestuali a distanza comprensibile; nessun pixel hunting.
- Y-sort coerente per protagonista, NPC, props e parti degli edifici.
- Durante i dialoghi il movimento si ferma e viene ripristinato alla chiusura.
- Un'unica fonte di gestione per ogni azione, per evitare doppie attivazioni.

Il tempo di percorrenza fra hub e luoghi verrà misurato nella prova in finestra. Non fissare dimensioni della mappa sulla sola base delle coordinate.

## Personaggi e dialoghi

Gli NPC si incontrano fisicamente. L'azione contestuale appare soltanto nello spazio e alla distanza corretti. Le conversazioni sono brevi, specifiche e state-aware. Le scelte disponibili devono essere visibili e coerenti con il contesto.

Nel prototipo sono presenti tre figure provvisorie: barista nel bar, fotografa all'aperto e Marta nella sala d'attesa. Il cast e gli archi definitivi non sono ancora approvati. Nessun quarto personaggio ricorrente va aggiunto senza motivazione narrativa.

## Grammatica comune degli episodi fotografici

Ogni episodio deve rendere chiaro il ciclo:
1. perché il materiale è importante;
2. che cosa il giocatore osserva;
3. quale gesto può compiere;
4. quale feedback visivo produce il gesto;
5. che cosa emerge e che cosa resta fuori dall'immagine;
6. quale riscontro arriva dal mondo o da una persona;
7. come il risultato viene conservato nell'archivio.

Il giocatore deve poter dedurre il gesto dalle immagini, dai segni di registro e dal contesto. I puzzle non richiedono conoscenze fotografiche, non usano timer punitivi, non dipendono da precisione al pixel e permettono di riprovare.

## Camera oscura — primo episodio

La sequenza introduce carta, esposizione, rivelatore e fissaggio. Nel prototipo il giocatore prepara la carta, sviluppa l'immagine in fasi e la fissa; al termine trova la nota sul retro della fotografia.

**Requisito per la 1.0:** il gesto deve essere più significativo di premere tre volte lo stesso pulsante. La vertical slice deve verificare una manipolazione leggibile (ad esempio regolare un parametro e osservare il risultato) senza trasformarsi in simulazione scientifica. Ogni fase ha un cambiamento visibile e un feedback testuale breve.

## Interazioni e archivio

L'archivio raccoglie immagini e annotazioni. Deve poter distinguere, in modo accessibile e non affidato soltanto al colore:
- ciò che il giocatore ha osservato;
- ciò che un personaggio ha raccontato;
- ciò che il protagonista annota o ipotizza;
- ciò che non è stato dimostrato.

L'archivio non deve assegnare punteggi, percentuali, waypoint permanenti o proporre una soluzione ufficiale. Il contatore globale delle sei tracce è una soluzione prototipale da rivedere nella vertical slice; l'obiettivo della 1.0 è una consultazione diegetica che favorisca il ricordo senza creare una checklist.

## Vecchio cinema — secondo episodio

Il cinema usa la bobina incompleta e il proiettore. Il giocatore allinea i segni di registro e avvia la proiezione. La sequenza mostra una persona che lascia un pacco sotto la panchina della stazione; il fotogramma seguente è bruciato e non mostra chi lo raccolga.

**Requisito per la 1.0:** l'allineamento deve essere leggibile e soddisfacente, con agganci o tolleranze generose. La proiezione deve avere un tempo di osservazione sufficiente; non nascondere il contenuto in un lampo. Il completamento aggiunge un appunto, ma non afferma chi abbia lasciato o raccolto il pacco.

## Lungofiume — terzo episodio

Dopo la bobina, il giocatore recupera una lastra e la allinea al riflesso dell'acqua. L'immagine restituisce due ombre senza volti né direzione leggibile.

**Requisito per la 1.0:** il riferimento visivo del riflesso deve essere comprensibile in finestra e su telefono. La manipolazione deve avere feedback spaziale chiaro. Le due ombre non provano che siano le stesse persone viste nel cinema.

## Scelta della fotografa

Dopo la prima stampa, il giocatore può mostrarla alla fotografa oppure tenerla. La scelta produce un appunto diverso e modifica il successivo riscontro alla stazione. Deve essere presentata come decisione sulla condivisione, non come test morale.

## Quarto movimento — ciò che resta

La scelta riguarda soltanto il nucleo di materiale non reclamato. La proposta narrativa assegna alla fotografa il ruolo di titolare e committente: affida al protagonista l'inventario finale e delega il criterio per il materiale senza destinatario certo. Le fotografie private o già identificate restano soggette ai normali limiti di consenso e restituzione.

Le tre opzioni sono:
- **Condividi:** preparare una piccola selezione di immagini già autorizzate o non identificative, accompagnate da provenienza e limiti espliciti. Non pubblicare indiscriminatamente ritratti o fotografie private.
- **Restituisci:** preparare buste soltanto per materiali con un destinatario sostenuto da elementi attendibili; ciò che resta dubbio rimane anonimo e non viene spedito per supposizione.
- **Custodisci:** conservare il materiale non reclamato in scatole protette, con inventario, provenienza e dubbi registrati, senza attribuzioni forzate.

La decisione è salvata una sola volta, aggiunge una scheda e lascia una traccia fisica sul banco. Barista, Marta e fotografa reagiscono in modo distinto. Le tre varianti condividono una scena finale e non sono una classifica di esiti.

**Requisito per la 1.0:** completare una scena conclusiva con ritmo, audio e conseguenze; la sola scelta testuale e la traccia sul banco non sono sufficienti.

## Salvataggio

Il prototipo conserva posizione, interno corrente, luoghi visitati, dialoghi, appunti e progressione. Usa ConfigFile schema v1, scrittura temporanea, backup e recupero. Su sospensione, perdita focus, chiusura e ritorno Android salva lo stato. Le future migrazioni devono essere esplicite e provate con dati reali.

## Stato attuale e prossimi incrementi

**Implementato nel prototipo:** mondo, interni, collisioni, joystick, dialoghi, prima sequenza di sviluppo, bobina del cinema, lastra del fiume, archivio, scelta della fotografa, scelta conclusiva e salvataggi. La proposta di incarico, titolarità della fotografa e limiti di condivisione sono documentati in BIBLE_NARRATIVA_PRELIMINARE.md, ma non ancora integrati nel runtime.

**Verificato headless:** regressioni di progressione, input, porte, ponti, NPC, archivio e salvataggi; vedere VERIFICA_PROTOTIPO.md.

**Da dimostrare:** gesto fotografico piacevole in finestra, leggibilità dei tre episodi, touch reale, ritmo di una partita, qualità visiva e audio.

Prossimo lavoro: Fase 1 — audit visivo e usabilità. Dopo il Gate 1, vertical slice piazza/bar → esterno → camera oscura. Non aggiungere inventario, crafting, quest system generico o un nuovo episodio fotografico.
