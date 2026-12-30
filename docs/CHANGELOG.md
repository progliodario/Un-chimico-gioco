## 2026-12-30 — Attribuzione corretta della testimonianza di Marta

- La memoria di Marta sulla casa (l'attesa di Lidia e i due panini) viene ora proposta prima delle reazioni successive al cinema o al fiume, se non è ancora stata raccontata.
- Il flag `station_clerk_memory` viene salvato soltanto quando il dialogo effettivamente completato contiene la testimonianza dei due panini. Un primo incontro generico non può più generare una scheda archivio per parole mai pronunciate.
- La regressione copre sia il primo incontro generico seguito dalla testimonianza sia un ordine alternativo in cui cinema e casa sono già stati scoperti: la testimonianza viene consegnata prima della reazione alla bobina, che resta disponibile all'incontro successivo.
- Una prima esecuzione della regressione ha correttamente esposto l'assunzione errata del vecchio test: la memoria veniva marcata dopo il dialogo generico. La condizione è stata corretta e la suite ripetuta.
- GitHub Actions [run 52846308990](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52846308990), completed/success sul commit `f4c7869a534b09409a69ad3d7d2f31cf066eb355`: import/parsing Godot 4.4.1, smoke test e regressione completa.
- La prova headless verifica stato e contenuto dei dialoghi, non la resa recitata o il ritmo percepito. La Fase 1 resta aperta.

## 2026-12-30 — Continuità di lettura durante il reflow dell'archivio

- Quando il viewport attraversa la soglia responsive di 520 px, l'archivio ricostruisce le schede nel layout compatto o largo preservando la posizione relativa di scorrimento. Il ripristino avviene dopo il passaggio di layout, usando la frazione della distanza scorsa rispetto alla distanza totale disponibile.
- La regressione forza un archivio lungo, posiziona lo scroll al 60% e verifica che il rapporto resti entro una tolleranza dell'8% sia passando al layout compatto sia tornando al layout largo. Verifica inoltre che scheda e note restino presenti.
- GitHub Actions [run 52845594912](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52845594912), completed/success sul commit `385c55b0cc2504ed9238771048e27ff3971b20de`: import/parsing Godot 4.4.1, smoke test e regressione completa.
- La prova è headless e non dimostra fluidità percettiva, leggibilità o comportamento touch su un dispositivo reale. La Fase 1 resta aperta.

## 2026-12-30 — Ripristino dello scroll nei dialoghi e accesso alle scelte

- L'apertura di ogni conversazione riparte dall'inizio del contenuto, senza ereditare la posizione di scorrimento precedente.
- Il passaggio alla battuta successiva e la visualizzazione degli epiloghi riportano il testo in alto.
- Quando le opzioni narrative vengono mostrate, lo scroll viene portato alla zona delle scelte dopo l'aggiornamento del layout, così i pulsanti restano raggiungibili nei pannelli compatti.
- La regressione forza un contenuto lungo, sposta lo scroll in fondo e verifica che una nuova conversazione lo riporti a zero; verifica inoltre che il rettangolo delle opzioni sia contenuto nel viewport scrollabile quando compare la scelta.
- GitHub Actions [run 52789831645](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52789831645), completed/success sul commit `d0b77c791a420b01430a55c4ad56f73836aa558e`: import/parsing Godot 4.4.1, smoke test e regressione gameplay completi.
- La prova resta headless: non sostituisce la verifica del gesto di scorrimento, della leggibilità e della precisione touch su un dispositivo reale. La Fase 1 resta aperta.

## 2026-12-30 — Dialoghi e HUD adattivi su landscape molto bassi

- I dialoghi sono ora contenuti in uno ScrollContainer verticale: quando il viewport non può mostrare contemporaneamente testo e opzioni, il pannello resta dentro l'area sicura e il contenuto può scorrere invece di essere tagliato fuori schermo.
- L'altezza del pannello dialogo è limitata allo spazio realmente disponibile. Il joystick riduce la propria dimensione in base sia alla larghezza sia all'altezza del viewport.
- Il suggerimento ambientale viene posizionato nello spazio libero sopra i controlli touch; viene nascosto sui viewport troppo bassi per evitare sovrapposizioni.
- Aggiunte regressioni per 360×220, 360×180 e 389×220, oltre ai 14 viewport e sei profili safe-area già presenti.
- Due run intermedie hanno rilevato prima una dichiarazione mancante nel fixture e poi l'uscita del suggerimento dall'area sicura; entrambi i problemi sono stati corretti.
- GitHub Actions [run 52786821130](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52786821130), completed/success sul commit `fee0c2012de325e1ccba3d6f9ed7b7676182c183`: import/parsing Godot 4.4.1, smoke test e regressione gameplay completi.
- Verifica headless della geometria e della struttura scrollabile; leggibilità effettiva, gesto di scorrimento touch e comportamento su dispositivi reali restano da provare in finestra e su hardware. La Fase 1 resta aperta.

## 2026-12-29 — Chiusura dei dialoghi con Indietro ed Escape

- Il comando Indietro di Android ora chiude prima il dialogo attivo; soltanto in assenza di dialogo chiude l'archivio o salva lo stato.
- Escape applica lo stesso comportamento su Windows.
- La chiusura anticipata non registra il dialogo come completato, non aggiunge una testimonianza incompleta e non risolve una scelta pendente. Il dialogo può essere riaperto dall'inizio.
- Aggiunta regressione per entrambe le vie di chiusura, il ripristino del movimento e la riapertura del dialogo.
- La run 52424179513 ha individuato un errore nel fixture Escape: il test impostava il keycode logico ma non quello fisico richiesto dalla mappatura. Il fixture è stato corretto senza cambiare la logica di gioco.
- Godot 4.4.1 ha superato import/parsing, smoke test e regressione completa nella [run 52424290602](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52424290602), completed/success sul commit `461c266ea1e34420aa01d59dcf3bf6a86f3fa707`.
- Estesi i test alle scelte pendenti della fotografa e dell'archivio: Indietro/Escape chiudono il pannello senza registrare o risolvere la scelta; alla riapertura le opzioni sono nuovamente disponibili. Verificato da [run 52424639990](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52424639990), completed/success sul commit `d71ab7868862072c4543324b0f3a2f87d9ee300b`.
- La prova headless non sostituisce la verifica dei tasti e del comportamento Android su dispositivi reali.

## 2026-12-29 — Cancellazione input touch su sospensione e perdita focus

- Il mondo ora cancella esplicitamente il puntatore del joystick e la direzione touch trasferita al protagonista quando riceve `NOTIFICATION_APPLICATION_PAUSED` o `NOTIFICATION_APPLICATION_FOCUS_OUT`.
- Il salvataggio della posizione avviene prima della cancellazione; audio e comportamento di ripresa restano invariati.
- La regressione inietta un dito attivo e una direzione residua, simula sia la sospensione dell'app sia la perdita del focus e verifica che entrambi gli stati siano azzerati.
- La regressione Godot 4.4.1 ha superato import/parsing, smoke test e suite gameplay: [run 52422525623](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52422525623), commit `396c8dff9847256a3f044cbd542cb93ce47af901`, completed/success. Due esecuzioni intermedie avevano intercettato errori d'integrazione nel fixture di test; corretti prima della run verde.
- Estesa la regressione: dopo il ripristino del focus un nuovo dito deve poter acquisire e rilasciare il joystick. Verificato da [run 52422818566](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52422818566), commit `6090a7780b21ed84c42e7b96cef098284fcd9a86`, completed/success.
- La prova è headless: non sostituisce la verifica delle notifiche e del multitouch su Android fisico o Windows reale.

## 2026-12-29 — Rilascio esplicito del joystick durante le modalità modali

- Aggiunto `cancel_input()` al joystick virtuale: rilascia il dito proprietario, lo stato mouse, la direzione e la posizione della manopola.
- Quando archivio o dialogo nascondono i controlli di esplorazione, il joystick viene azzerato esplicitamente. La soluzione evita che un dito rimasto premuto, il cui evento di rilascio può non arrivare a un controllo nascosto, impedisca di acquisire un nuovo tocco.
- La regressione integra il caso reale del dialogo del barista: acquisizione prima dell'apertura, cancellazione e blocco del vettore residuo, nuova acquisizione dopo la chiusura. La suite Godot 4.4.1 ha superato import/parsing, smoke test e regressione completa.
- GitHub Actions [run 52421312767](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52421312767), completed/success sul commit `3ebce0963708a85e0ff1a8fb2085fc185a2448ac`.
- Nessuna verifica multitouch su Android fisico è stata eseguita; Fase 1 resta aperta.

## 2026-12-29 — Dialoghi modali e controlli di esplorazione

- Durante un dialogo o la scelta conclusiva, joystick, azione contestuale e suggerimento ambientale vengono nascosti. I controlli tornano visibili quando la conversazione termina; il blocco del movimento resta gestito dal player.
- La regressione verifica la scomparsa dei controlli all'apertura del dialogo del barista e del finale, e il loro ripristino alla chiusura della conversazione.
- GitHub Actions [run 52417346268](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52417346268), completed/success sul commit `8adb33fdbf9345ad773a881d27f99cdbd6e70a4e`: import/parsing Godot 4.4.1, smoke test e regressione completa superati.
- Nessuna prova grafica o touch su hardware è stata eseguita; Fase 1 resta aperta.

## 2026-12-28 — HUD e archivio rispettano le safe area mobili

- L'HUD legge l'area sicura del display su Android/iOS e traduce gli inset in coordinate viewport, tenendo conto di posizione e dimensione della finestra. Intestazione, ARCHIVIO, hint, joystick, azione contestuale e dialoghi si spostano all'interno dell'area disponibile; il pannello archivio adatta gli anchor proporzionali.
- La funzione di layout accetta inset espliciti, così la geometria può essere verificata in modo deterministico. La regressione controlla tutti i rettangoli principali su 14 viewport e sei profili di safe area simulati, inclusi 400×720 con 28 px di inset laterali e 360×640 con 60 px per lato, per verificare sia il breakpoint sullo spazio disponibile sia la compressione severa della fascia superiore (landscape compatto, landscape medio, portrait, inset superiore/basso e attraversamento del breakpoint 390 px con safe area laterale).
- Aggiunta anche l'asserzione che il pannello archivio intero resti nell'area sicura, non soltanto il pulsante di chiusura.
- Estratta la conversione pura da safe rect del display a inset del viewport e aggiunti test per coordinate portrait, notch landscape, scaling e dimensioni finestra non valide. La regressione ora copre sei profili safe-area, incluso un caso con 60 px di inset per lato.
- GitHub Actions [run 52219246201](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52219246201), completed/success sul commit `626cd18b4c4949141dfe41c267c2da744991164e` (import/parsing, smoke test e regressione gameplay).
- Il layout stretto riduce con criterio la larghezza dell'intestazione e del pulsante ARCHIVIO, mantenendo un bersaglio touch leggibile anche con inset laterali ampi. I profili safe-area sono simulazioni geometriche: non provano il valore restituito dal sistema operativo su un telefono reale, la precisione touch o la resa grafica. Fase 1 ancora aperta.

## 2026-12-28 — Scelte dialogo adattive e bersagli touch coerenti

- Il contenitore delle scelte è ora orientabile: resta orizzontale nei viewport larghi e passa in colonna sotto 390 px. Sui layout stretti il pannello dialogo cresce fino a un limite proporzionato all'altezza disponibile e riduce la sola altezza minima del testo per lasciare spazio alle tre opzioni.
- ARCHIVIO, OSSERVA/PARLA, AVANTI/CHIUDI e le tre scelte dialogo dichiarano un bersaglio touch minimo di 88×44 px. La regressione controlla dimensioni minime, direzione delle opzioni e contenimento del pannello su 14 viewport, compresi 360×640 e 389×640.
- GitHub Actions [run 52217289322](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52217289322), completed/success sul commit `7dd3d64ad81c754536b394b3d508e57930e23ab4`. Due esecuzioni intermedie hanno evidenziato prima una variabile UI non conservata oltre la funzione di costruzione e poi due cast del test rimasti al vecchio HBoxContainer; entrambi i difetti d'integrazione sono stati corretti prima della run verde. Non erano prove di un difetto nel flusso narrativo.
- La suite è headless: non misura precisione touch, safe area, leggibilità effettiva o resa grafica. La Fase 1 resta aperta.

## 2026-12-28 — Bersaglio touch per la chiusura dell'archivio

- Il pulsante «CHIUDI» dell'archivio ha un bersaglio minimo esplicito di 88×44 px, coerente con l'uso touch su Android e con la gerarchia compatta dell'intestazione.
- La regressione verifica nome, larghezza e altezza minima del controllo insieme ai cinque viewport già coperti per lo scroll. GitHub Actions [run 52216272538](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52216272538), completed/success sul commit `2389644bed4389267c3e431b989e83d894f8a67a`.
- La verifica è strutturale/headless: non sostituisce la prova di precisione touch, safe area e leggibilità su dispositivo. La Fase 1 resta aperta.

## 2026-12-28 — Altezza adattiva dello scroll archivio

- Lo scroll che contiene schede e appunti riduce ora la propria altezza minima sui viewport bassi, con un limite proporzionale all'altezza disponibile (38%, clamp 72–190 px). In questo modo l'archivio non forza una superficie di scorrimento fissa da 190 px quando il pannello occupa soltanto il 76% di uno schermo landscape compatto.
- La regressione controlla la dimensione minima su 519×320, 640×360, 854×480, 360×640 e 1280×720. GitHub Actions [run 52215858669](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52215858669), completed/success sul commit `22e2784ed62a13ee46c9b037a6b69054f752102e`.
- La prima esecuzione della nuova regressione aveva cercato lo scroll al livello errato della gerarchia; il test è stato corretto per cercare il nodo annidato e la suite completa è poi passata. La prova è headless e non dimostra che la composizione grafica sia leggibile su dispositivo. La Fase 1 resta aperta.

## 2026-12-28 — Reflow responsive dell'archivio e invalidazione canvas

- L'archivio conserva uno snapshot dei dati mostrati e ricostruisce le schede soltanto quando il viewport attraversa la soglia 520 px. Le schede passano da layout affiancato a verticale e viceversa senza perdere fotografia o note. Regressione headless GitHub Actions [run 714](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52207313677), completed/success sul commit `de27e54d33f9265a3647c8f2c830995f0c8c5228`.
- Il controller del protagonista non invoca più `queue_redraw()` a ogni tick fisico e non mantiene un override `_draw()` vuoto. Sprite e ombra sono nodi figli autonomi; la suite esistente verifica ancora le transizioni di posa e animazione. GitHub Actions [run 715](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52207409632), completed/success sul commit `2ff68404a23986560fca35569132ce24c645965a`.
- Le prove sono headless e verificano struttura, stato e assenza di regressioni; non misurano la qualità del rendering né gli FPS su hardware. La Fase 1 visiva resta aperta.

## 2026-12-28 — Precisione della reazione alla restituzione

- La reazione del barista chiarisce ora che le buste sono preparate soltanto quando esiste un destinatario attendibile e che il materiale senza destinatario resta in custodia. Il dialogo non suggerisce una consegna già avvenuta.
- La regressione controlla le formulazioni chiave e impedisce di confondere preparazione, spedizione e custodia. GitHub Actions [run 710](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52202953317), completed/success sul commit `8ee2a1ff9976223c674b59f4a57555b0dbc596cb`: import/parsing Godot 4.4.1, smoke test headless e regressione fotografica/salvataggi completati.
- Verifica automatizzata del testo e dello stato narrativo; non dimostra comprensione da parte dei giocatori né resa in finestra. La Fase 1 visiva resta aperta.

## 2026-12-28 — Allineamento dello stato CI nei documenti

- Uniformati i riferimenti alla validazione Markdown alla run 58 e distinto l'ultimo commit runtime verificato (`7faf166`) dal più recente HEAD documentale di `main` (`42f62a7`). La run 58 verifica i collegamenti Markdown; non costituisce una nuova prova runtime né chiude la Fase 1 visiva.

## 2026-12-28 — Cadenza del redraw ambientale

- Schermo del cinema, ricevuta della casa e tabellone della stazione aggiornano le rispettive fasi a ogni frame ma accodano il disegno al massimo a 30 Hz, in linea con gli altri elementi ambientali animati. Gli aggiornamenti espliciti di stato continuano a richiedere un redraw immediato.
- Aggiunta regressione sul timer di cadenza per tutti e tre gli script. GitHub Actions [run 708](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52198717564), completed/success sul commit `7faf166b79956261d23ef3178d1edf7056f79520`: import/parsing Godot 4.4.1, smoke test headless e regressione fotografica/salvataggi completati.
- La regressione verifica lo scheduling, non misura gli FPS o le prestazioni su un dispositivo fisico. Fase 1 visiva e hardware ancora bloccante.

## 2026-12-28 — Limiti espliciti negli epiloghi

- L'epilogo della condivisione specifica che la bacheca accoglie soltanto una selezione autorizzata o non identificativa, accompagnata da provenienza e limiti.
- L'epilogo della restituzione specifica che le buste sono preparate soltanto per destinatari sostenuti da elementi attendibili; gli altri materiali restano in custodia.
- Regressione estesa per entrambe le formulazioni. GitHub Actions [run 704](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52198374354), completed/success sul commit `78d61dc2ddb6f946e06f985196ea8b3edc35a854`: import/parsing Godot 4.4.1, smoke test headless e regressione fotografica/salvataggi completati.
- La prova verifica i testi, non la comprensione da parte dei giocatori. Fase 1 visiva ancora bloccante.

## 2026-12-28 — Semantica precisa della restituzione

- La scelta «restituisci» prepara buste soltanto per immagini con un destinatario sostenuto da elementi attendibili; non afferma che le fotografie siano già state spedite o consegnate. Scheda finale, nota e reazioni di barista, Marta e fotografa usano ora la stessa distinzione.
- Aggiunta regressione che impedisce di descrivere una consegna non avvenuta come fatto compiuto. GitHub Actions [run 702](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52198135239), completed/success sul commit `9dfafbc14436a26c93230b09dc36cacf32ca5ead`: import/parsing Godot 4.4.1, smoke test headless e regressione fotografica/salvataggi completati.
- La prova verifica coerenza testuale e stati, non la comprensione da parte dei giocatori. Fase 1 visiva ancora bloccante.

## 2026-12-28 — Completezza delle schede narrative

- La scheda attribuita a Marta conserva ora entrambi i dettagli del suo ricordo: i due panini e l'attesa di qualcuno «da quella parte». La formulazione chiarisce che è una testimonianza personale, non un dato del registro.
- La scheda della prima fotografia descrive anche la figura tagliata dal bordo già visibile nella fase di sviluppo, senza anticipare il fissaggio.
- Regressione estesa per entrambe le coerenze testuali. GitHub Actions [run 698](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52197787509), completed/success sul commit `aa2c5b5c38398efcd8f3e8e18ab5ef92108ed1b9`: import/parsing Godot 4.4.1, smoke test headless e regressione fotografica/salvataggi completati.
- La prova verifica i testi e gli stati, non la leggibilità in finestra o la comprensione da parte dei giocatori. Fase 1 visiva ancora bloccante.

## 2026-12-28 — Tassonomia delle prove e provenienza delle note

- Le schede dell'archivio espongono etichette testuali OSSERVATO, RACCONTATO, ANNOTATO e NON VERIFICATO. Il ricordo di Marta e il riconoscimento del cestino da parte della fotografa sono attribuiti come testimonianze; le due ombre del fiume restano un fatto visibile distinto dall'ipotesi di un collegamento con la bobina.
- Le note di lavoro sono marcate per provenienza; le note legacy con contenuto ambiguo o fonte non specificata restano prudentemente appunti da ricontrollare, non fatti accertati. Le vecchie note delle scelte fotografiche vengono riconosciute per evitare duplicazioni durante la migrazione.
- Aggiunta regressione per tassonomia delle schede, attribuzione delle voci, collegamento non verificato e migrazione senza duplicati. GitHub Actions [run 696](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52197302642), completed/success sul commit `d6e17d2aa7e9a25cb459e67cdca474293cacfdb2`: import/parsing Godot 4.4.1, smoke test headless e regressione fotografica/salvataggi completati.
- La regressione non dimostra che le etichette siano comprese dai giocatori né che risultino leggibili in finestra. Fase 1 visiva ancora bloccante.
- La workflow documentale [run 54](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52198839698) ha completato con successo il controllo dei collegamenti Markdown locali.

## 2026-12-28 — Regressione delle tre tracce fisiche finali

- Estesa la regressione del quarto movimento: dopo ciascuna scelta (condividere, restituire, custodire) il test controlla che `DarkroomInteriorArt.archive_choice` riceva l'esito corrispondente, oltre alla persistenza della scelta e alle reazioni dei personaggi.
- GitHub Actions [run 689](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52196195243), completed/success sul commit `16e980b8475a43331ef898136fac306be58c1779`: import/parsing Godot 4.4.1, smoke test headless e regressione fotografica/salvataggi completati.
- La prova verifica lo stato che alimenta la traccia fisica, non la sua resa grafica. Fase 1 visiva ancora bloccante.

## 2026-12-28 — Miniature distinte per le tre scelte finali

- Corretta la corrispondenza visiva nell'archivio: condividere mostra stampe selezionate, restituire mostra buste, custodire mostra una scatola d'archivio. In precedenza la scheda cambiava titolo e testo ma riutilizzava una miniatura generica.
- `photo_archive.gd` registra il tipo di illustrazione per scheda; `archive_artwork.gd` disegna i tre esiti distinti senza introdurre nuovi sistemi o contenuti.
- Aggiunta regressione per tutte e tre le corrispondenze stato/illustrazione. GitHub Actions [run 688](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52195902749), completed/success sul commit `111c1e21a7d3c9a26c174b806174f56453bc3e9d`: import/parsing Godot 4.4.1, smoke test headless e regressione fotografica/salvataggi completati.
- La regressione conferma il dato di stato e il tipo di illustrazione, non il rendering. Nessuna prova visiva o hardware è stata eseguita; la Fase 1 resta bloccante.

## 2026-12-28 — Snapshot e handoff dopo la rimozione della checklist

- Registrate le verifiche runtime run 684 (`c31b72d`) e run 685 (`398d863`), entrambe completed/success; la run 685 include regressione dei limiti di condivisione. La verifica documentale run 5 è completed/success sullo stesso snapshot runtime.
- Riallineati README, prompt operativo, contesto canonico, roadmap e checklist con l'ultimo codice e con i limiti ancora aperti della Fase 1.
- Nessuna prova visiva o hardware è stata aggiunta: il gate grafico resta bloccante.

## 2026-12-28 — Limiti di consenso espliciti nella condivisione finale

- Riallineati i dialoghi del barista, di Marta e della fotografa alla decisione di condividere soltanto immagini autorizzate o non identificative, con provenienza e limiti espliciti.
- Aggiornata la scheda finale dell'archivio per descrivere una selezione circoscritta, non la pubblicazione indistinta delle fotografie.
- Aggiunta una regressione che controlla i limiti di consenso/identificazione nei tre riscontri dei personaggi.
- Nessuna nuova scena o personaggio; la bible resta preliminare e la Fase 1 visiva rimane aperta.

## 2026-12-28 — Archivio senza checklist di completamento

- Rimossi dall'archivio il contatore globale `0/6`, la barra di avanzamento e le etichette “traccia completata/in corso”. Le schede mantengono titoli, provenienza, descrizioni e appunti; gli stati di completezza restano interni per distinguere una stampa latente da una fissata.
- Aggiornata la regressione fotografica: verifica esplicitamente che l'interfaccia non esponga più un contatore, una ProgressBar o diciture da checklist, continuando a controllare gli stati semantici delle schede e i tre esiti finali.
- Aggiornati contesto canonico e checklist. La Fase 1 visiva resta aperta: la CI headless non dimostra leggibilità né qualità dell'archivio in finestra.

## 2026-12-27 — Separazione della CI Godot e controllo documentale

- La workflow Godot ignora le modifiche esclusivamente in README e docs, evitando download/import del motore per ogni aggiornamento testuale; resta attiva per codice, scene, asset e modifiche ai workflow. È disponibile anche l'avvio manuale.
- Aggiunta una workflow documentale dedicata e uno script Python senza dipendenze per validare i collegamenti Markdown relativi e le immagini locali in tutta la repository.
- Lo script gestisce link relativi, immagini, URL codificati e parentesi nei percorsi; ignora link esterni, ancore e blocchi di codice e rifiuta riferimenti mancanti o fuori dalla repository.
- GitHub Actions [run 683 Godot](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52185465938) e [run 2 documentazione](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52185465902), entrambe completed/success sul commit `bfa77963840d732a01030db0be5d4deebd76158a`. La pipeline Godot ha completato import/parsing, smoke test e regressione; la validazione Markdown è riuscita.
- Aggiornati README, prompt operativo, contesto, roadmap, checklist e piano tecnico. Nessun codice di gameplay è cambiato; la Fase 1 visiva resta aperta.

## 2026-12-27 — Meccaniche e handoff allineati alla bible narrativa

- Aggiornata la specifica del quarto movimento: la scelta riguarda soltanto il materiale non reclamato; la condivisione è limitata a immagini autorizzate o non identificative, la restituzione richiede un destinatario attendibile e la custodia conserva provenienza e incertezze.
- Aggiornati README, prompt di avvio, contesto canonico, roadmap e checklist con l'ultimo snapshot verificato.
- GitHub Actions [run 680](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52184644415), completed/success sul commit `a1bb6e1ea36d7490408913a009e4e8089ea9b2bf`; import/parsing Godot 4.4.1, smoke test headless e regressione fotografica/salvataggi completati. Nessun codice di gioco modificato.

## 2026-12-27 — Bible narrativa preliminare e responsabilità del protagonista

- Creato `docs/BIBLE_NARRATIVA_PRELIMINARE.md` per rendere espliciti incarico, chiusura della camera oscura, ruolo del cast, limiti delle informazioni e responsabilità sulla destinazione dell'archivio.
- Proposta autoriale: la fotografa già presente è titolare del laboratorio e ingaggia il protagonista come assistente temporaneo; la chiusura è una decisione ordinaria legata alla fine dell'attività e al mancato rinnovo dei locali, non una conseguenza del mistero.
- La scelta finale viene circoscritta al materiale non reclamato: condivisione solo di immagini autorizzate/non identificative, restituzione con destinatario attendibile o custodia documentata. Nessun diritto di pubblicazione indiscriminata.
- Formalizzata una matrice che separa fatti osservabili, testimonianze, interpretazioni e aspetti non dimostrati, preservando l'incertezza su Lidia e sul rapporto tra bobina e ombre del fiume.
- Riallineati arco narrativo, roadmap, README, contesto, prompt di avvio, direzione creativa e checklist. Nessun codice di gioco modificato; la proposta non è content lock e resta subordinata a vertical slice e playtest.
- GitHub Actions [run 679](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52184408818), completed/success sul commit `a657da5cfc7836d8669667871624afb3580a7206`; import/parsing, smoke test headless e regressione fotografica/salvataggi completati.

## 2026-12-27 — Revisione della direzione di prodotto e della roadmap 1.0

- Riorganizzati roadmap, scope e gate per mettere al centro una storia compatta e verificabile, non il conteggio di feature o asset.
- Durata di riferimento affinata a 2–3 ore per una prima partita attenta; tre personaggi ricorrenti principali; i sei luoghi già presenti restano il limite e possono essere semplificati se privi di funzione.
- Definita una grammatica comune per gli episodi fotografici: motivazione, osservazione, gesto, feedback visivo, lettura, riscontro umano, archivio e recupero.
- Rafforzata la distinzione narrativa tra fatto osservato, testimonianza e interpretazione; richiesti motivo dell'incarico e ragione della chiusura prima di bloccare la sceneggiatura.
- Archivio: l'indicatore globale delle sei tracce è riconosciuto come soluzione prototipale da rivalutare/rimuovere; l'obiettivo 1.0 è un archivio diegetico, non un quest log.
- Vertical slice e bible narrativa rese dipendenze esplicite prima della produzione degli altri luoghi. Aggiunto il piano operativo di qualità e playtest, con test di usabilità, audio e hardware.
- Aggiornati DIREZIONE_CREATIVA, ARCO_NARRATIVO, MECCANICHE, DIREZIONE_ARTISTICA_2D, AMBIENTI_E_MAPPA e PIANO_TECNICO.
- GitHub Actions [run 677](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52179623398), completed/success sul commit `1948e4f1fb6416338c32de8d49e25c8a60438c56`. La Fase 1 resta aperta: nessuna prova visiva o hardware è stata aggiunta da questa revisione.

## 2026-12-27 — Corrette interazioni NPC e doppia gestione della tastiera

- Allineato il ramo di interazione negli interni al filtro spaziale già usato dall'HUD: un NPC di un altro luogo non può aprire un dialogo solo perché risulta il nodo più vicino.
- Rimosso l'override ridondante `_unhandled_key_input()`: Godot 4.4 propaga i tasti non gestiti a quel callback prima di `_unhandled_input()`; gestendo `E` in entrambi i punti la stessa pressione poteva produrre due interazioni. E e Space restano nell'azione `interact` gestita da un unico callback. [Ordine dei callback documentato da Godot 4.4](https://docs.godotengine.org/en/4.4/classes/class_node.html#class-node-private-method-unhandled-key-input).
- Aggiunta regressione per l'NPC fuori ambiente e per un singolo `InputEventKey` reale del flusso Godot: l'ingresso nella camera oscura non deve avanzare anche la sequenza fotografica.
- GitHub Actions [run 674](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52175429495) e [run 675](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52175660228), entrambe completed/success; ultimo commit codice/test `b32ac62ab7a986e09bc8194135318dac66d09238`.
- Riallineati README, contesto, roadmap, checklist e prompt di avvio; ripulito il paragrafo di stato duplicato nel README. La Fase 1 resta aperta: le prove sono headless e non dimostrano rendering, usabilità in finestra o hardware.

## 2026-12-27 — Prompt di continuità verificato per nuove chat

- Aggiunto `docs/AVVIO_NUOVA_CHAT.md`, prompt completo con mandato, autonomia, repository, workflow, documenti canonici, stato verificato, limiti e primo ciclo operativo.
- Allineati README, contesto e roadmap ai commit reali; collegamento esplicito al prompt dalla pagina iniziale.
- GitHub Actions [run 672](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52174019464), completed/success.

## 2026-12-27 — Handoff e stato repository riallineati

- Allineati README, contesto canonico e roadmap agli ultimi commit reali: codice/test `c12b9e8b9c28a2041ba9b79832eb904db5b33ec3` (run 670, completed/success) e documentazione `686e7749ffd6a2b45724b3612dcaeac236c84b67` (run 671, completed/success).
- Registrati esplicitamente gli ultimi controlli NPC e archivio, le evidenze e i limiti ancora aperti della Fase 1.
- Aggiunta la guida `docs/AVVIO_NUOVA_CHAT.md` con prompt operativo completo per riprendere il progetto senza perdere autonomia, scope, workflow e stato delle prove.

