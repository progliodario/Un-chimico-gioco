# Arco narrativo — prima struttura

## Premessa

Il protagonista ha accettato un incarico temporaneo: riordinare l'archivio di una camera oscura che sta per chiudere. Il materiale è disomogeneo: negativi senza data, provini mai ritirati, fotografie private e bobine dimenticate. Le persone del paese ricordano frammenti diversi degli stessi avvenimenti.

La domanda narrativa non è "chi ha commesso il fatto?", ma "che cosa può davvero raccontare un'immagine, e che cosa aggiungiamo noi quando la guardiamo?".

## Struttura in quattro movimenti

### I. Il materiale
Il giocatore impara a usare la camera oscura e scopre che alcuni negativi sono stati deliberatamente lasciati incompleti. La piazza introduce la vita quotidiana e le prime voci.

### II. Le versioni
La stazione, la casa e il lungofiume presentano prospettive diverse su persone e momenti comuni. Le testimonianze non combaciano perfettamente, ma non sono necessariamente menzogne.

### III. La proiezione
Il vecchio cinema conserva una bobina incompleta. Una persona lascia un pacco sotto la panchina della stazione; il fotogramma seguente è bruciato e non mostra chi lo raccolga. Al lungofiume, una lastra allineata al riflesso restituisce due ombre sul ponte, senza volti né direzione leggibile. I due frammenti si richiamano, ma non dimostrano che siano le stesse persone. Il giocatore può ricostruire l'ordine delle immagini, non ottenere una spiegazione definitiva di ogni gesto.

### IV. Ciò che resta
Il protagonista deve decidere come completare l'archivio: rendere pubbliche le immagini lasciando visibili anche i dubbi, restituire le fotografie a chi potrebbe riconoscersi custodendo anonime quelle senza destinatario certo, oppure conservare tutto senza attribuire una storia definitiva. Il finale riflette il modo in cui il giocatore ha trattato le storie incontrate.

**Prima implementazione interattiva:** il banco della camera oscura sblocca il quarto movimento solo dopo la fotografia delle 18:10, il riscontro alla stazione, la memoria della casa, la bobina del cinema, la lastra del lungofiume e la scelta precedente con la fotografa. La scena propone tre decisioni — condividere, restituire, custodire — che vengono salvate in `visited.archive_ending_choice` e aggiungono una scheda illustrata all'archivio. La regressione headless copre gating, flusso di dialogo, tutte e tre le scelte, persistenza e impossibilità di riaprire/modificare la decisione. Dopo la scelta, barista, Marta e fotografa hanno una reazione contestuale coerente con l'esito, senza dichiarare risolto il mistero. La regressione verifica le nove combinazioni personaggio/esito. È una prima struttura giocabile del movimento IV, non ancora un finale completo rifinito con scena, audio, animazioni e test visivo.

## Personaggi: linee guida

Il cast deve rimanere ristretto (3–5 personaggi ricorrenti). Ognuno deve avere:
- un desiderio concreto, non una funzione simbolica;
- una relazione diversa con la memoria;
- almeno un dettaglio quotidiano non collegato al mistero;
- una voce riconoscibile e dialoghi brevi.

## Personaggi introdotti nel prototipo

Questi profili sono una base di lavoro per il cast definitivo, non ancora una sceneggiatura completa.

### Marta — ex addetta alla biglietteria

- **Desiderio concreto:** tenere in ordine i vecchi registri della stazione prima che il locale venga svuotato.
- **Rapporto con la memoria:** ricorda procedure, orari e piccoli gesti con più precisione dei volti.
- **Contraddizione:** ha annotato soltanto ciò che vedeva, ma sa che un registro non può raccontare chi stava aspettando.
- **Dettaglio quotidiano:** ricorda di aver comprato due panini durante una sera di attesa, senza sapere perché quel particolare sia rimasto.
- **Funzione narrativa:** dopo la scoperta della busta di Lidia, suggerisce che la stazione potesse essere un luogo d'attesa per qualcuno in arrivo, non necessariamente un luogo di partenza. Non identifica la persona e non chiude il significato della fotografia.

Marta è ora presente nel prototipo nella sala d'attesa. Il primo incontro introduce la sua voce; il secondo, dopo la scoperta nella casa, aggiunge il ricordo dei due panini e sblocca una scheda nell'archivio. Dopo la proiezione del cinema, torna ai registri e nota che il pacco non risulta preso in carico. Dopo la lastra del lungofiume, ammette che il registro non può contenere un riflesso o un'attesa che non ha visto. Il suo dialogo è gestito dal catalogo state-aware e il personaggio è coperto da CI, ma il suo arco definitivo resta da scrivere.

## Scelte e conseguenze

Le scelte non devono generare enormi rami narrativi. Devono cambiare:
- quali fotografie vengono restituite o archiviate;
- cosa i personaggi decidono di raccontare;
- quali dettagli diventano disponibili nel finale;
- il tono dell'ultima scena.

Non esiste un finale che premia il completismo con la "verità assoluta". L'idea centrale è accettare i limiti di ciò che si può sapere senza rinunciare alla cura verso gli altri.

## Vincoli di originalità

La trama, i personaggi, i dialoghi, le scene e le immagini devono essere originali. La canzone è soltanto un riferimento tematico remoto: non si usano testi, melodie, personaggi o sequenze narrative dell'opera.


## Stato e vincoli di produzione

Questa è una struttura narrativa preliminare, non una sceneggiatura approvata o contenuto già presente nel gioco. La direzione di prodotto, il perimetro e i gate della storia completa sono definiti in `DIREZIONE_E_ROADMAP_1_0.md`.

Prima di scrivere tutti i dialoghi:
- definire per ogni personaggio desiderio, paura, contraddizione, relazione con l'archivio e dettaglio quotidiano;
- costruire una mappa delle informazioni: cosa sa il giocatore, cosa sa ciascun personaggio e cosa resta ambiguo;
- associare ogni episodio fotografico a un luogo, un gesto, un indizio, un riscontro e una conseguenza;
- controllare che le scelte modifichino stati e relazioni in modo percepibile senza creare rami ingestibili;
- progettare il finale come esito tematico delle azioni, non come premio per aver raccolto ogni oggetto.

Le sequenze 18:10/Lidia, bobina del cinema e lastra del lungofiume sono prototipi giocabili, non una sceneggiatura completa. Nomi, eventi e dettagli narrativi futuri vanno sviluppati in modo originale e coerente, senza derivare scene o formulazioni da opere esterne.
