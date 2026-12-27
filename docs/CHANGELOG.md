# Changelog — La luce latente

## 2026-12-27 — Chiusura archivio con Escape

- Aggiunta l'azione `archive_close` sul tasto fisico Escape.
- Escape chiude l'archivio soltanto quando è visibile e richiama `_toggle_notebook()`, così il ripristino di movimento, joystick e controlli HUD resta identico a J, al pulsante CHIUDI e al comando Indietro Android.
- La regressione riapre l'archivio e simula Escape, verificando pannello nascosto e protagonista sbloccato.
- GitHub Actions [run 670](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52172710552), completed/success.

## 2026-12-27 — Prossimità NPC coerente con lo spazio fisico

- L'interazione contestuale ora considera soltanto i personaggi presenti nello stesso spazio del protagonista: barista nel bar, Marta nella stazione, fotografa all'aperto.
- `_update_nearby()` e `_interact()` condividono il filtro `_npc_belongs_to_current_space()`, evitando che un personaggio interno venga selezionato dall'esterno attraverso una parete o che un NPC di un altro locale venga preso come bersaglio.
- La regressione controlla la mancata interazione esterna con barista e Marta, la loro disponibilità nei rispettivi interni e la disponibilità esterna della fotografa.
- GitHub Actions [run 667](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52172414022), completed/success.

## 2026-12-27 — Scelte narrative da tastiera

- Aggiunte le azioni `dialogue_choice_1`, `dialogue_choice_2` e `dialogue_choice_3`, mappate sui tasti fisici 1, 2 e 3.
- La selezione da tastiera è attiva soltanto mentre le opzioni del dialogo sono visibili; il tasto 3 è accettato soltanto quando la terza opzione è effettivamente disponibile.
- `_on_dialogue_choice()` valida stato del pannello, disponibilità e risoluzione precedente, così un input tardivo o un indice non valido non può cambiare una scelta già presa.
- La regressione esercita entrambe le scelte della fotografa con 1/2, verifica il rifiuto del tasto 3 nel dialogo a due opzioni e usa 2/3 per due esiti del finale.
- GitHub Actions [run 664](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52171623868), completed/success.

## 2026-12-27 — Scorciatoia da tastiera per l'archivio

- Aggiunta l'azione `journal` sul tasto fisico J per aprire e chiudere l'archivio fotografico, richiamando lo stesso flusso del pulsante HUD.
- GitHub Actions [run 660](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52170905324), completed/success.

## 2026-12-27 — Interazione da tastiera su Windows

- Aggiunta l'azione `interact` con i tasti fisici E e barra spaziatrice.
- Il mondo richiama il medesimo `_interact()` usato dal pulsante touch; gli eventi di key repeat sono ignorati.
- La regressione simula E, repeat e Space.
- GitHub Actions [run 658](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52170717690), completed/success.

## 2026-12-27 — Breakpoint verificabile per le schede dell'archivio

- La soglia del layout compatto dell'archivio è ora una costante nominata `COMPACT_ENTRY_BREAKPOINT` (520 px).
- La regressione controlla entrambi i lati della soglia: 360 e 519 px verticali; 520, 521 e 853 px orizzontali.
- GitHub Actions [run 655](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52170352519), completed/success.

## 2026-12-27 — Comando Indietro Android nell'archivio

- Quando arriva `NOTIFICATION_WM_GO_BACK_REQUEST` con l'archivio visibile, il mondo chiude il pannello attraverso il flusso condiviso, ripristinando movimento, joystick e controlli contestuali.
- Quando l'archivio non è aperto, il comando Indietro continua a salvare i progressi. La richiesta di chiusura della finestra Windows mantiene il salvataggio senza essere trattata come navigazione interna.
- La regressione invoca la notifica Android e verifica pannello chiuso, protagonista sbloccato e HUD ripristinato.
- GitHub Actions [run 653](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52169809789), completed/success: import/parsing Godot 4.4.1, smoke test e regressione gameplay superati.


## 2026-12-27 — Chiusura dell'archivio sincronizzata con lo stato di gioco

- Il pulsante CHIUDI interno emette ora una richiesta gestita dal mondo, invece di chiamare direttamente `hide()` sul pannello.
- La chiusura ripristina coerentemente blocco input, joystick, pulsante azione e suggerimento contestuale, come avviene quando si usa il pulsante ARCHIVIO dell'HUD.
- La regressione attiva il pulsante CHIUDI effettivo e verifica che il pannello si chiuda e che il gioco torni controllabile.
- GitHub Actions [run 651](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52169604516), completed/success: import/parsing Godot 4.4.1, smoke test e regressione gameplay superati.


## 2026-12-27 — Pulizia dell'HUD durante la consultazione dell'archivio

- Quando l'archivio è aperto, joystick, pulsante di interazione e suggerimento contestuale vengono nascosti: la schermata di lettura non presenta controlli di esplorazione inutili o sovrapposti.
- Alla chiusura, i tre controlli vengono ripristinati e il contesto vicino viene ricalcolato immediatamente.
- La regressione verifica visibilità e ripristino dei controlli, oltre al blocco del movimento e delle interazioni.
- GitHub Actions [run 649](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52169202374), completed/success: import/parsing Godot 4.4.1, smoke test e regressione gameplay superati.


## 2026-12-27 — Fixture deterministico per il ripristino interno

- La run 646 ha riprodotto un movimento del protagonista tra l'istanziazione del mondo e l'asserzione del fallback per una posizione interna assente. Il test stava misurando anche il primo tick fisico, non soltanto il dato ripristinato.
- Il fixture ora disattiva temporaneamente la fisica del protagonista appena creato, prima del frame di attesa, isolando la posizione di fallback impostata dal caricamento. Non cambia la logica di movimento del gioco.
- GitHub Actions [run 647](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52169032668), completed/success: import/parsing Godot 4.4.1, smoke test e regressione gameplay superati.


## 2026-12-27 — Archivio come modalità di lettura

- Aprire l'archivio fotografico sospende il movimento del protagonista; le interazioni del mondo restano inattive finché l'archivio è aperto.
- Chiudere l'archivio ripristina il movimento. L'archivio non può aprirsi sopra un dialogo né rimuovere il blocco input di una conversazione.
- La regressione verifica apertura, blocco movimento, isolamento delle interazioni, chiusura/ripristino e convivenza corretta con i dialoghi.
- GitHub Actions [run 645](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52168791625), completed/success: import/parsing Godot 4.4.1, smoke test e regressione gameplay superati.


## 2026-12-27 — Ciclo di vita audio e crossfade interrompibili

- La regressione ora invoca le notifiche effettive `APPLICATION_PAUSED`, `APPLICATION_RESUMED`, `APPLICATION_FOCUS_OUT` e `APPLICATION_FOCUS_IN`, invece di testare soltanto il metodo interno che imposta la pausa.
- Verificato che la sospensione salvi la posizione corrente del protagonista e metta in pausa entrambi i player ambientali; ripresa e ritorno del focus riattivano entrambi i flussi.
- Aggiunta una prova del crossfade interrotto mentre la traccia entrante è diventata più forte: il sistema riutilizza il player più silenzioso per il nuovo ambiente, mantenendo due soli player e senza accumulare loop.
- GitHub Actions [run 641](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52168468331), completed/success, verifica notifiche e salvataggio su pausa. [Run 642](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52168528201), completed/success, verifica anche il crossfade interrotto.


## 2026-12-27 — Sospensione audio su pausa e perdita del focus

- Quando Android mette l'app in pausa o la finestra perde il focus, il mondo salva i progressi e sospende entrambi i player del crossfade ambientale.
- Alla ripresa dell'applicazione o al ritorno del focus, entrambi i player vengono riattivati senza ricreare i loop.
- La regressione usa due stream WAV realmente avviati e controlla sia la sospensione sia la ripresa dei player.
- Run 637 ha evidenziato che un fixture senza stream attivi non poteva dimostrare la sospensione; run 638 ha poi intercettato una comparazione fragile dopo il wrap della fase di un'animazione. Il fixture audio ora avvia due stream reali e il test della fase usa una differenza circolare.
- GitHub Actions [run 639](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52168180385), completed/success: import/parsing Godot 4.4.1, smoke test e regressione gameplay superati.

## 2026-12-27 — Budget di aggiornamento per HUD e animazioni ambientali

- Il polling di prossimità e del soundscape passa a 10 Hz; le chiamate esplicite dopo le interazioni continuano ad aggiornare l'HUD immediatamente.
- Le props animate, l'acqua, gli aloni dei lampioni, la camera oscura, il fascio del cinema, gli accessori NPC e gli aggiornamenti di posa degli NPC sono limitati a 30 Hz. Il controller del protagonista e la fisica non vengono rallentati.
- Gli accumulatori conservano il resto del tempo tramite fposmod, evitando deriva progressiva tra aggiornamenti.
- La regressione controlla i budget tramite le costanti degli script e continua a verificare l'avanzamento delle fasi ambientali.
- GitHub Actions [run 635](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52167747838), completed/success: import/parsing Godot 4.4.1, smoke test e regressione gameplay superati.

## 2026-12-27 — Ponti verificati nei due sensi e isolamento del test di ripresa

- Estesa la regressione dei due ponti: attraversamento ovest→est ed est→ovest, con verifica simmetrica dei blocchi di acqua e argini fuori dal ponte.
- Il test di riavvio simulato disabilita temporaneamente fisica e collisioni del protagonista della prima istanza mentre la nuova istanza ripristina la stessa posizione. In questo modo le due istanze non si respingono fisicamente durante la verifica; collisioni e fisica vengono ripristinate dopo il test.
- Run 627 aveva intercettato questa interferenza tra istanze nel test di ripresa; la correzione del fixture è verificata nella [run 628](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52166764618), completed/success.
- GitHub Actions [run 629](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52166829327), completed/success sul commit codice/test corrente: import/parsing Godot 4.4.1, smoke test e regressione gameplay superati.

## 2026-12-27 — Attraversamento dei ponti e archivio interamente scorrevole

- Aggiunta regressione fisica per entrambi i ponti: il passaggio orizzontale deve essere libero sul ponte, mentre acqua e argini devono bloccare le scorciatoie fuori dal piano di attraversamento.
- L'archivio fotografico ora contiene schede e appunti nella stessa colonna interna a uno `ScrollContainer`. Le note lunghe non possono più spingere il contenuto fuori dal pannello sui viewport compatti.
- Resa deterministica la regressione delle micro-animazioni NPC: si verificano le fasi indipendenti, non la coincidenza accidentale di tre campioni istantanei delle funzioni sinusoidali.
- GitHub Actions [run 626](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52166534031), completed/success: import/parsing Godot 4.4.1, smoke test e regressione gameplay superati.

## 2026-12-27 — Passaggi fisici e soglia di uscita dei cinque interni

- La regressione esercita il passaggio fisico attraverso ciascuno dei cinque vani, dall'interno all'esterno e viceversa, con `CharacterBody2D.test_move()`.
- Gli stipiti laterali vengono verificati come ostacoli solidi fuori dall'apertura in entrambe le direzioni.
- Il comando `ESCI` ora richiede che il centro del protagonista resti entro 24 unità dall'asse della porta: il limite tiene conto del raggio 11 della capsula e lascia un piccolo margine rispetto al vano da 72 unità. Il test verifica che l'azione resti disabilitata fuori dalla fascia attraversabile.
- GitHub Actions [run 619](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52165535515), completed/success: import/parsing Godot 4.4.1, smoke test e regressione gameplay superati.

## 2026-12-27 — Limiti del taccuino e diagnostica recupero stanza

- Aggiunta regressione per i limiti di 100 appunti e 2.000 caratteri per voce.
- L'asserzione sul fallback della posizione interna ora riporta stanza e coordinate effettive in caso di fallimento, rendendo il difetto diagnosticabile.
- GitHub Actions run 611 ha fallito una volta sull'asserzione preesistente del fallback interno; run 612 è passata. Non è stata identificata con certezza la causa della prima anomalia: mantenere il test sotto osservazione.
- GitHub Actions [run 612](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52164539427), completed/success: import/parsing Godot 4.4.1, smoke test e regressione gameplay superati.

## 2026-12-27 — Preservazione dello schema malformato

- Aggiunta regressione per un file con `schema_version` salvato come stringa: il caricamento blocca le scritture e il file originale resta intatto.
- La protezione si affianca alla verifica già presente per schemi futuri numerici e salvataggi corrotti.
- GitHub Actions [run 609](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52164214888), completed/success: import/parsing Godot 4.4.1, smoke test e regressione gameplay superati.

## 2026-12-27 — Sanitizzazione degli appunti persistenti

- Il caricamento del taccuino ora accetta soltanto voci testuali, elimina gli spazi superflui e mantiene i limiti di 100 voci e 2.000 caratteri per voce.
- La regressione fornisce un numero, una stringa valida e un dizionario: soltanto la stringa viene ripristinata.
- GitHub Actions [run 607](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52163880553), completed/success: import/parsing Godot 4.4.1, smoke test e regressione gameplay superati.

## 2026-12-27 — Validazione stretta dei metadati di salvataggio

- Lo schema viene accettato soltanto se è un intero non negativo supportato; i valori con tipo errato vengono preservati e bloccano le scritture.
- L'identificativo della stanza deve essere una stringa riconosciuta. I flag dei dialoghi vengono ripristinati soltanto se sono booleani veri: stringhe come "false" non diventano incontri avvenuti.
- La regressione copre stanza numerica, flag dialogo stringa e booleano, oltre ai valori narrativi fuori intervallo.
- GitHub Actions [run 604](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52163691770), completed/success: import/parsing Godot 4.4.1, smoke test e regressione gameplay superati.

## 2026-12-27 — Sanitizzazione della progressione e protezione dei salvataggi

- Il caricamento accetta gli stage del cinema e del lungofiume soltanto nell'intervallo 0–2; scarta scelte non riconosciute e flag persistenti con tipo errato. Anche lo stage della prima fotografia viene accettato soltanto come intero 0–3.
- La regressione crea salvataggi con valori narrativi fuori intervallo e verifica che non sblocchino contenuti o scelte. Verifica inoltre che gli schemi futuri e i file corrotti senza backup non vengano sovrascritti.
- GitHub Actions [run 598](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52163209441) verifica protezione da schema futuro e file corrotto; [run 600](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52163301987) verifica sanitizzazione narrativa, import/parsing Godot 4.4.1, smoke test e regressione gameplay: completed/success.

## 2026-12-26 — Ripresa interna sicura e corridoio libero nel cinema

- Il caricamento ora controlla che la posizione salvata sia compatibile con il locale interno registrato; dati fuori stanza o non validi riportano il protagonista al punto d'ingresso sicuro.
- La regressione ha rilevato un conflitto reale tra punto di ripresa e sedute del cinema. È stato aperto un corridoio centrale allineato alla porta, sia nel disegno sia nelle collisioni.
- La run 585 verifica recupero da posizione salvata esterna, ripresa in una nuova istanza e attraversamento del corridoio centrale: import/parsing, smoke test e gameplay headless completed/success su Godot 4.4.1. La run 590 estende la prova ai salvataggi con identificativo di stanza sconosciuto. La run 594 copre anche il caso in cui il locale è valido ma manca la posizione salvata: viene usato il punto d'ingresso interno. La run 595 ripete import/parsing, smoke test e regressione gameplay con esito positivo sul commit documentale precedente; la run 596 conferma nuovamente tutti i controlli sul commit documentale corrente.

## 2026-12-26 — Verifica dell'azione di uscita nell'HUD

- Rafforzata la regressione delle cinque porte: dopo aver raggiunto la soglia, il test verifica che il pulsante contestuale sia abilitato e mostri esattamente «ESCI».
- Il test preme quindi l'azione e controlla che il protagonista torni all'esterno. Insieme alla prova precedente, questo copre sia l'assenza di uscita automatica sia la disponibilità reale del comando dichiarato dall'interfaccia.
- GitHub Actions [run 578](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51965591584), completed/success sul commit `2131b6e19606ed504c4f418d1e40e73dd95aaa5e`: import/parsing Godot 4.4.1, smoke test headless e regressione gameplay superati.

## 2026-12-26 — Stabilizzazione della prova di ripresa interna

- Resa deterministica la regressione di ripresa: prima di avviare una seconda istanza del mondo, il test verifica il contenuto effettivo del file di salvataggio e sospende l'autosave periodico della prima istanza, evitando interferenze temporali tra due mondi simultanei.
- La nuova istanza deve ripristinare sia l'identificativo del locale sia la posizione interna in un'area libera da arredi.
- GitHub Actions [run 576](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51965377789), completed/success sul commit `008bd105b707552d1f49b9acad3500b84489213f`: import/parsing Godot 4.4.1, smoke test headless e regressione gameplay superati.

## 2026-12-26 — Uscita dagli interni tramite comando esplicito

- Rimossa la transizione automatica all'esterno quando il protagonista raggiunge la soglia: ora il comportamento corrisponde al suggerimento «premi E o usa il pulsante ESCI».
- Estesa la regressione per verificare che raggiungere la soglia non chiuda da solo l'interno e che il comando di interazione completi correttamente l'uscita in tutti e cinque i locali.
- GitHub Actions [run 574](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51965161573), completed/success sul commit `ff0c017678493f90eb3f8d12bd879c37cc10ee37`: import/parsing Godot 4.4.1, smoke test headless e regressione gameplay superati. Verifica headless; non sostituisce test manuali in finestra o su Android.

## 2026-12-26 — Ripristino della stanza interna dopo il riavvio

- Estesa la regressione di persistenza: dopo aver salvato il protagonista all'interno del cinema, viene istanziata una nuova scena mondo e si verifica il ripristino sia di `current_room` sia della posizione interna del protagonista.
- La prova usa uno spazio libero della stanza, evitando arredi e collisioni che renderebbero ambiguo il controllo della posizione.
- GitHub Actions [run 572](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51964936837), completed/success sul commit `d8a12127980c84a6acf1f5f5e103965a912d641b`: import/parsing Godot 4.4.1, smoke test headless e regressione gameplay superati. Verifica headless; non sostituisce test manuali in finestra o su Android.

## 2026-12-26 — Attraversamento fisico bidirezionale dei cinque vani

- Estesa la regressione con `CharacterBody2D.test_move()` per attraversare ciascun ingresso dall'esterno verso l'interno e viceversa.
- Verificato che il centro del vano sia percorribile e che gli stipiti impediscano l'attraversamento fuori asse in entrambe le direzioni; restano inclusi i controlli sulla soglia logica e sulle cinque transizioni complete.
- GitHub Actions [run 568](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51950971724), completed/success sul commit `ded36b657795b0d5a6d270221f730ddd41293a7e`: import/parsing Godot 4.4.1, smoke test headless e regressione gameplay superati. Verifica headless, non sostituisce prove manuali in finestra o su Android.


## 2026-12-26 — Transizioni complete dei cinque interni

- Estesa la regressione per entrare e uscire realmente dallo stato di ciascun locale: camera oscura, bar, stazione, casa e cinema.
- Verificati identificativo della stanza, posizione interna, teletrasporto di uscita sulla posizione esterna prevista e persistenza di `current_room` vuoto dopo l'uscita.
- GitHub Actions [run 565](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51950687066), completed/success sul commit `ade7fe778fa16f62f68fc153003d829327cc3386`: import/parsing Godot 4.4.1, smoke test headless e regressione gameplay superati. La prova non sostituisce un percorso manuale in finestra o su Android.


## 2026-12-26 — Regressione fisica dei cinque vani porta

- Estesa `tests/test_photo_sequence.gd` con interrogazioni `CharacterBody2D.test_move()` sui cinque ingressi (camera oscura, bar, stazione, casa e cinema).
- Verificato che il passaggio centrale resti libero, che gli stipiti blocchino l'attraversamento fuori asse e che la soglia logica riconosca soltanto la larghezza utile del vano.
- GitHub Actions [run 560](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51950455896), completed/success sul commit `1737e174b88fc05f76d06b3a6267b3c5238fcda1`: import/parsing Godot 4.4.1, smoke test headless e regressione gameplay superati. La verifica è headless e non sostituisce il percorso manuale in finestra o su Android.


## 2026-12-26 — Verifica delle collisioni effettive del protagonista

- Estesa la regressione con interrogazioni fisiche `CharacterBody2D.test_move()` contro il corpo statico del barista e contro il confine occidentale della mappa.
- Verificata anche la capsula del protagonista e ripristinata la posizione di test prima di proseguire con la regressione narrativa.
- Il primo tentativo di test sul confine non attraversava interamente il margine di collisione; la distanza di prova è stata corretta e la suite completa è passata.
- GitHub Actions [run 555](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51943648589), completed/success sul commit `0f7b824537eafaf1ccc46d8d8edb05f1f91cfd9a`. Import/parsing, smoke test headless e regressione gameplay superati. La verifica interroga il motore fisico ma non sostituisce un percorso manuale in finestra.


## 2026-12-26 — Arresto immediato del protagonista durante i dialoghi

- `set_input_locked(true)` azzera ora anche la velocità fisica, non soltanto il vettore touch, evitando inerzia residua all'apertura di una conversazione.
- `set_touch_direction()` ignora i nuovi comandi mentre l'input è bloccato, così il joystick non può accumulare movimento da applicare alla chiusura del dialogo.
- Estesa la regressione con controlli sul layer collisioni degli NPC, sulla maschera del protagonista, sull'azzeramento immediato della velocità e sul rifiuto dell'input touch durante il blocco.
- GitHub Actions [run 550](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51943219706), completed/success sul commit `627613018843fa2c654414c243be88f407a4a3f8`. Import/parsing, smoke test headless e regressione gameplay superati. Le collisioni sono verificate strutturalmente, non tramite una prova grafica o un percorso fisico manuale.


## 2026-12-26 — Proprietà esclusiva del puntatore nel joystick

- Separato lo stato del mouse da quello del dito attivo: un input mouse non può sottrarre il joystick a un dito già acquisito e un touch non può iniziare mentre il controllo mouse è attivo.
- Il rilascio del puntatore proprietario e la perdita del focus azzerano l'input; i tocchi secondari non possono interrompere il gesto in corso.
- Estesa la regressione con acquisizione del primo dito, isolamento di un secondo dito, rilascio del proprietario, conflitto mouse/touch e reset al cambio di focus.
- GitHub Actions [run 547](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51935657078), completed/success sul commit `051e6302509ce22a5e8c3af02f4997a3522ce605`. Import/parsing Godot 4.4.1, smoke test headless e regressione gameplay superati. Il test è automatizzato/headless: non sostituisce una prova multitouch su Android fisico.


## 2026-12-26 — Robustezza del joystick durante il layout iniziale

- Protetto `_update_direction()` in `scripts/virtual_joystick.gd` dal caso in cui il controllo riceva un input prima di avere dimensioni valide: il vettore viene azzerato senza dividere per un raggio nullo.
- Estesa `tests/test_photo_sequence.gd` con una prova a dimensione zero e una seconda prova dopo il layout, che controlla la normalizzazione del vettore.
- GitHub Actions [run 542](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51935141181), commit `75210edd6871f9bc8331ef0d9126165ec2ee06d7`, completed/success: import/parsing Godot 4.4.1, smoke test headless e regressione gameplay superati.
- La prova è headless: non sostituisce il test multitouch su Android fisico.


## 2026-12-26 — Geometria condivisa per soglia, porta e architrave del bar

- Estratta la posizione della soglia in `_building_door_threshold_rect()`, calcolandola a partire dal medesimo rettangolo porta usato per architrave e apertura.
- Il disegno della lastra e della linea superiore usa ora il rettangolo condiviso, eliminando coordinate duplicate.
- Estesa la regressione con controllo della posizione (1235, 710), dimensioni 70×7 e rapporto d'aspetto 10:1 della soglia.
- GitHub Actions [run 539](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51934489248), commit `9ec560aa73a96f2c068fda89e3ef80304b32807e`, completed/success: import/parsing Godot 4.4.1, smoke test headless e regressione gameplay superati. Nessuna prova visiva o hardware è implicata.


## 2026-12-26 — Architrave in pietra per la porta del bar

- Aggiunta `art/bar_lintel_stone.svg` (140×20), materiale originale in pietra consumata con bordo superiore chiaro, variazioni tonali e piccole abrasioni.
- Integrato sopra il vano porta esistente del bar; la sagoma della porta, la soglia, i percorsi e le collisioni restano invariati.
- Estratta la geometria in `_building_door_lintel_rect()` e aggiunti controlli di caricamento, dimensioni, pixel centrale, allineamento e rapporto d'aspetto.
- GitHub Actions [run 536](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51934125360), commit `7ebc7832025aabaa2cade281d5c6b9043f85fd71`, completed/success: import/parsing Godot 4.4.1, smoke test headless e regressione gameplay superati. Nessuna prova visiva in finestra o su Android è implicata.


## 2026-12-26 — Vetro delle finestre e soglia in pietra del bar

- Aggiunta `art/bar_window_glass.svg` (48×62), vetro verde-grigio con riflessi e segni del tempo, integrato soltanto nelle finestre del bar sotto i listelli.
- Centralizzata la geometria delle finestre in `_building_window_rect()` e aggiunto un test per posizione, dimensioni e rapporto d'aspetto del vetro.
- Aggiunta `art/bar_threshold_stone.svg` (140×14), lastra in pietra consumata applicata alla soglia esistente senza cambiare percorso, apertura o collisioni.
- Estesa la regressione per controllare caricamento, dimensioni e pixel centrali di entrambe le texture.
- Run 528 sul commit `c0ba2a17aa923013cf4f0e130e5993829d0afd60` e run 533 sul commit `81d67559acbd71b6e38cb405d674f011dcf8c110`: entrambe completed/success con import/parsing, smoke test e regressione gameplay. Le verifiche sono headless e non dimostrano la resa grafica.

## 2026-12-26 — Legno della porta del bar e coerenza geometrica

- Reso più leggibile il materiale originale `art/bar_door_wood.svg`: i pannelli della porta del bar conservano il dettaglio della venatura attraverso sovrapposizioni trasparenti, senza modificare sagoma, telaio o collisioni.
- Estratta la geometria dell'apertura in `_building_door_rect()` per evitare che dimensioni e posizione divergano dal materiale.
- Estesa la regressione: caricamento SVG, pixel centrale opaco, posizione/dimensioni dell'apertura e rapporto d'aspetto texture/porta.
- GitHub Actions [run 524](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51933201419), commit `4dceba6c4a8a0ea61aa3d6b1bafb52ce7284a310`, completed/success: import/parsing, smoke test e regressione gameplay superati. La verifica resta headless, non visiva.

## 2026-12-26 — Verifica CI delle tegole in terracotta

- GitHub Actions [run 51930048234](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51930048234), sul commit `4a1d0e8c50e497124bbf98213707681e27951306`, completed/success.
- Import/parsing Godot 4.4.1, smoke test headless e regressione della sequenza fotografica/salvataggi completati con successo.
- La regressione verifica il caricamento e le dimensioni 384×48 di `art/bar_roof_tiles.svg`; l'integrazione sul solo tetto del bar è inclusa nel commit verificato.
- Nessuna verifica grafica in finestra, su Android fisico, audio o export è implicata da questa run.

## 2026-12-26 — Tegole in terracotta per il tetto del bar

- Aggiunta `art/bar_roof_tiles.svg`, texture vettoriale originale 384×48 con tegole sfalsate, variazioni calde, fughe e usura leggera.
- Integrata soltanto nel rettangolo del tetto del bar in `scripts/world.gd`; silhouette, dimensioni, collisioni e geometria condivisa delle facciate restano invariate.
- Estesa `tests/test_photo_sequence.gd` per verificare caricamento e dimensioni della texture.
- La CI di questa tranche è ancora in attesa; la run 504 valida il commit precedente e non va attribuita a questa modifica. Nessuna verifica in finestra o su Android è dichiarata.

## 2026-12-26 — Materiale illustrato per la facciata del bar

- Aggiunta `art/bar_facade_plaster.svg`, texture originale 360×230 di intonaco caldo con lavature, grana fine, abrasioni e variazioni tonali leggere.
- Integrata in `world.gd` esclusivamente per la facciata con insegna `BAR`; finestre, porta, tetto, dimensioni, collisioni e percorsi mantengono le geometrie esistenti.
- Estesa la regressione per verificare caricamento e dimensioni della nuova texture.
- Verifica automatizzata della tranche in attesa della nuova run GitHub Actions; nessuna verifica in finestra o su Android viene dichiarata.

# Changelog di sviluppo

## 2026-12-26 — Verifica CI della correzione parser e della pavimentazione SVG

- GitHub Actions [run 490](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51926221955), associata al commit `47077302b6232fef8dbd5ea248982b4ad3e531dd`, completata con esito `success`.
- Il job `headless-validation` ha completato con successo: download Godot 4.4.1, import/parsing degli script, smoke test headless e regressione della sequenza fotografica/salvataggi.
- La regressione include il caricamento di `art/plaza_paving.svg` come `Texture2D` e il controllo delle dimensioni 880×310; l'import Godot ha quindi accettato anche l'SVG con pattern, gradienti e clipPath.
- La run non verifica il rendering in finestra, la qualità artistica percepita, il touch su Android, l'audio ascoltato o gli export.
- La Fase 1 resta aperta e bloccante: serve ancora una prova grafica reale.

## 2026-12-26 — Prima pavimentazione illustrata e correzione parser dei props

- Corretto il conflitto GDScript in `scripts/world_prop.gd`: la funzione privata che disegna ellissi è ora `_draw_ellipse_radii`, evitando di ridefinire il metodo nativo `CanvasItem.draw_ellipse`. Aggiornati tutti e tre i richiami.
- Aggiunta `art/plaza_paving.svg`, una texture vettoriale originale con pietre irregolari, variazioni tonali, fughe, usura e umidità, disegnata nella piazza con la stessa estensione trapezoidale del passaggio precedente.
- `scripts/world.gd` usa la texture al posto del reticolo geometrico uniforme; restano invariati perimetro, collisioni e percorsi.
- `tests/test_photo_sequence.gd` verifica che la risorsa SVG venga caricata come texture e mantenga le dimensioni 880×310.
- Commit: parser `f0f417a`; texture `7b67f52`; integrazione `b522888`; regressione `bb3cbb3`.
- **Verifica automatizzata successiva:** la GitHub Actions run 490 sul commit `47077302b6232fef8dbd5ea248982b4ad3e531dd` ha poi superato import/parsing, smoke test e regressione completa, incluso il caricamento SVG. Restano da verificare la resa in finestra e Android fisico.


## 2026-12-26 — Breakpoint HUD compatto e regressione multi-viewport

- Corretto il breakpoint del layout HUD: il suggerimento contestuale passa alla posizione sopra i controlli touch sotto 760 px di larghezza, evitando la sovrapposizione nella fascia landscape compatta precedentemente non coperta.
- Sostituito il controllo puntuale su un portrait e un solo landscape con una matrice di 14 viewport: soglie strette, Android landscape compatto, soglia 760 px, 16:9 e desktop ridimensionato.
- La regressione calcola i rettangoli di titolo, archivio, suggerimento, joystick, azione e dialogo; controlla i margini, le collisioni geometriche e il ripristino del layout landscape dopo un viewport compatto.
- GitHub Actions run 473 sul commit `05876a77c460d37e67a297e880fcb40ca8b4b0df` è completed/success (import/parsing, smoke test e regressione gameplay). La matrice ha superato tutti i 14 viewport.

## 2026-12-26 — Roadmap 1.0 riscritta come piano di produzione

- Riorganizzata la roadmap in fasi con dipendenze esplicite, deliverable e gate verificabili.
- Separati baseline tecnica, audit visivo, vertical slice, completamento narrativo, produzione dei sei luoghi, rifinitura e release candidate.
- Registrato lo stato reale: Fase 0 superata sul piano CI; audit visivo e fasi successive ancora aperti. La CI headless non viene presentata come prova grafica o hardware.
- Aggiornati README, contesto canonico, checklist e piano tecnico per indicare il vero prossimo passo e la baseline CI run 452.
- La baseline gameplay run 452 precede le modifiche esclusivamente documentali della roadmap; la run 464 sul commit `9632e102622e34321aa3d251ee21a8060bee9900` ha poi superato nuovamente import/parsing, smoke test e regressione gameplay.

## 2026-12-26 — Verifica finale dell'audit repository

- La regressione aggiornata e il workflow CI con directory utente isolata sono stati verificati insieme: GitHub Actions run 434 sul commit `02df2dcb2026cb6f28d7d7ee2195176f5b7cea56`, completed/success (import/parsing, smoke test e regressione gameplay).
- Una prima configurazione dell'ambiente XDG ha prodotto la run 433 failed senza job eseguibili; la configurazione è stata corretta usando una directory temporanea Linux esplicita e la run 434 è verde.
- README, contesto canonico, checklist, roadmap e piano tecnico riportano ora la verifica aggiornata. La CI resta headless: rendering, hardware, ascolto e export non sono verificati.

## 2026-12-26 — Audit di coerenza repository e isolamento dei fixture di test

- `tests/test_photo_sequence.gd`: la regressione rimuove all'avvio salvataggio principale, temporaneo e backup residui, evitando che un'esecuzione precedente interrotta alteri lo stato iniziale del test.
- `.github/workflows/godot-validation.yml`: aggiunti permessi minimi di sola lettura, concorrenza per branch con annullamento delle esecuzioni obsolete, timeout del job e directory utente isolata per i salvataggi del test.
- README, contesto canonico, roadmap, piano tecnico, direzione artistica e checklist riallineati alle funzionalità effettivamente presenti e alle evidenze CI; corretta in particolare la descrizione del quarto movimento, già presente come conclusione interattiva prototipale.
- La verifica headless non sostituisce rendering in finestra, test Android/Windows, ascolto audio o export.

## 2026-12-26 — Variazioni idle e vento ambientale non sincronizzato

- `scripts/npc.gd`: aggiunti piccoli spostamenti laterali e rotazioni quasi impercettibili alle micro-animazioni idle, mantenendo fasi diverse tra barista, fotografa e Marta.
- `scripts/world_prop.gd`: le oscillazioni di alberi, fioriere, tende e bucato partono da una fase deterministica derivata dalla posizione nel mondo; niente casualità runtime e nessuna influenza su collisioni o salvataggi.
- `tests/test_photo_sequence.gd`: estesi i controlli su variazione delle pose NPC e differenze tra fasi dei props animati.
- GitHub Actions run 415, commit `d9acba8430b373a6ce96a65950b304904d5fac0f`, completed/success. Import/parsing, smoke test e regressione gameplay superati.
- La CI verifica la logica e le fasi, non il rendering in finestra o su Android.

## 2026-12-26 — Micro-animazioni dei personaggi e stati leggibili nell'archivio

- `scripts/player.gd`: aggiunti un respiro idle molto contenuto, un piccolo rimbalzo legato alla fase del passo e una risposta minima della scala dell'ombra. Nessuna modifica a collisioni, velocità o input.
- `scripts/npc.gd`: respiro e movimento verticale appena percettibili, con fasi iniziali sfalsate tra barista, fotografa e Marta per evitare un'oscillazione sincronizzata.
- `scripts/photo_archive.gd`: le schede mostrano ora se la traccia è completata o ancora in corso; la fotografia delle 18:10 non viene marcata completa prima del fissaggio.
- Estesa la regressione per controllare pose, ombre, movimento idle, sfalsamento NPC, stati delle schede e ripristino del progresso.
- Run 403 sul commit `e271b6313b30c5c89de5f7f519bf63243f16a4cc` fallita per una variabile locale duplicata nel test; corretta nella run 404, completed/success sul commit `f59d657506c404f7d7071cf3a31e985433015ac5`. Ulteriore test delle fasi indipendenti NPC: run 406, completed/success sul commit `ca841b905e8183ea41f4cd5865a339f1e3b36a54`.
- I test headless verificano logica e fasi, non il rendering visivo su finestra o dispositivo.

## 2026-12-26 — Archivio adattivo per schermi stretti

- Le schede di `scripts/photo_archive.gd` ora usano una disposizione verticale sotto 520 px e mantengono la disposizione affiancata su viewport più larghi; le miniature restano sopra il testo sui telefoni stretti.
- Aggiunto un helper deterministico per la soglia responsive, coperto da test a 360 px e 853 px.
- GitHub Actions run 391 sul commit `830d781a220e5ee790e9a79d7c939dc521aa98cb` completed/success: import/parsing, smoke test e regressione gameplay.
- La regressione verifica la scelta del layout, non la resa grafica effettiva o l'interazione touch su hardware.

## 2026-12-26 — Archivio leggibile e micro-dettagli della piazza

- Esteso `scripts/photo_archive.gd` con un indicatore di avanzamento su sei tracce narrative: stampa fissata, indizio della stazione, ricordo della casa, bobina del cinema, lastra del fiume e scelta conclusiva. La barra distingue il completamento effettivo degli episodi dalle fasi intermedie.
- Aggiunto un getter di stato per rendere verificabile il conteggio senza dipendere da screenshot o dal rendering.
- Rifinita la pavimentazione della piazza in `world.gd` con piccole scheggiature, aloni d'umidità e foglie cadute; nessuna modifica a collisioni, percorsi o hotspot.
- Run 382 sul commit `09ad58b0bb8ee61928bc1ab290767ed14200fb6e` completed/success. Run 383 sul commit `6f2b3e9fdc5a793238fb769e5621c9b14104786c` aggiunge la copertura degli stati parziali e completi dell'indicatore; verificare il suo esito finale prima di dichiarare la tranche interamente verde.
- I test headless coprono la logica di progressione, non il rendering della barra o dei dettagli della piazza.

## 2026-12-26 — Identità dei personaggi e luce urbana

- Aggiunto `scripts/npc_accessory_art.gd`: dettagli sovrapposti ai tre sprite NPC per rendere leggibili grembiule e spilla del barista, tracolla/fotocamera della fotografa e sciarpa/punzonatrice di Marta.
- Integrato lo strato accessori in `scripts/npc.gd`, mantenendo invariati spritesheet, ombre e collisioni.
- Aggiunto `scripts/town_lamp_glow_art.gd` e integrati quattro aloni caldi a bassa intensità in corrispondenza dei lampioni principali, con pulsazione lieve e pochi punti luminosi.
- Estesa la regressione per controllare identità, presenza e avanzamento delle fasi. GitHub Actions run 373 sul commit 6f48266dcd73cb67d2112f24008550555ff0ab03 completed/success. [Apri la run 373](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51885250177).
- La CI non verifica la resa grafica in finestra né la leggibilità su dispositivo.

## 2026-12-26 — Indizi ambientali persistenti: stazione e casa

- Aggiunto `scripts/station_timetable_art.gd`: tabellone con corse serali, riga delle 18:10 e annotazione marginale che compare dopo la scoperta della discrepanza.
- Aggiunto `scripts/house_receipt_art.gd`: scrivania, busta macchiata e ricevuta che emerge dopo il ritrovamento del ricordo di Lidia.
- Integrati entrambi in `world.gd`, ricostruendo lo stato dai dati persistenti e aggiornandolo nel momento in cui vengono registrati `station_clue` e `house_memory`. Gli elementi sono nodi visivi separati e non aggiungono collisioni.
- Estesi i test per controllare stato iniziale, transizioni e collegamento con la progressione. GitHub Actions run 361 sul commit 4645a23f5af7f3ab1f689985f34b1e11b3e568f8 completed/success. [Apri la run 361](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51884343675).
- La CI verifica la logica degli stati, non la resa grafica in finestra.

## 2026-12-26 — Rifinitura della proiezione cinematografica

- Rafforzata la maschera dello schermo con fori di trascinamento laterali e una banda di scansione verticale in movimento.
- Il passaggio tra gli stati della bobina produce un lampo caldo e breve, con durata limitata a 0,22 secondi; la transizione non cambia progressione o salvataggio.
- Estesi i test: dopo l'allineamento viene verificata l'attivazione e la diminuzione del lampo; dopo la proiezione viene verificata una nuova transizione.
- GitHub Actions run 350 sul commit 29c7676a0103de022b72d279a728ce07b8136b60 completed/success. [Apri la run 350](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51883931918).
- La regressione conferma la logica temporale, non la resa grafica in finestra.

## 2026-12-26 — Schermo di proiezione sincronizzato con la bobina

- Aggiunto `scripts/cinema_screen_art.gd`, un CanvasItem dedicato allo schermo del vecchio cinema.
- Lo schermo ha tre stati: immagine debole prima dell'allineamento, riferimenti visibili dopo l'allineamento, fotogramma della banchina dopo la proiezione. La figura resta anonima e il pacco non viene attribuito a chi lo raccoglie: il dettaglio conserva l'ambiguità dell'episodio.
- `world.gd` inizializza lo schermo dallo stato salvato `cinema_reel_stage` e lo aggiorna quando la bobina avanza; nessuna modifica a collisioni, geometria o regole di progressione.
- La regressione controlla stato iniziale, pulsazione, sincronizzazione dopo l'allineamento e dopo la proiezione. GitHub Actions run 342 sul commit 79949e489904b8d92fb3d559e278bf62bff32293 completed/success. [Apri la run 342](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51883493414).
- La verifica headless non osserva la qualità della composizione, il contrasto o la leggibilità del fotogramma in finestra.

## 2026-12-26 — Fascio animato del proiettore al vecchio cinema

- Aggiunto `scripts/cinema_beam_art.gd`: un layer dedicato sopra il fascio statico del blockout, con lieve variazione della luce, pulviscolo che attraversa il cono e rotazione lenta delle due bobine visibili sul proiettore.
- La forma e la direzione riprendono il proiettore già presente; non sono stati modificati geometria della stanza, interazioni, collisioni o progressione della bobina.
- La regressione verifica creazione del nodo e avanzamento della fase. GitHub Actions run 325 sul commit 9dc5fd5969b946d7ef6f4dd7c6bfcfaa30acc4b2 completed/success. [Apri la run 325](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51883029886).
- La rotazione condivide la fase del layer animato; run 332 sul commit 2e29c8e6dc442b19f7bb7ff9b4662fef4a5204cb completed/success. [Apri la run 332](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51883148099).
- La verifica headless non osserva la resa, il contrasto o la profondità del fascio in finestra.

## 2026-12-26 — Orologio fermo sulle 18:10 nella camera oscura

- Inserito un piccolo orologio analogico sulla parete, fermo sulle 18:10: il motivo temporale della storia ora ricompare anche nell'ambiente principale del laboratorio.
- Il dettaglio è puramente narrativo e grafico: non introduce un timer di gioco, scadenze o pressione sul giocatore.
- GitHub Actions run 316 sul commit 18413838f6674169f5007a00053562d1df59cdcb completed/success: import/parsing Godot 4.4.1, smoke test e regressione gameplay. [Apri la run 316](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51882591786).
- La CI non verifica la resa visiva dell'orologio in finestra.

## 2026-12-26 — Atmosfera animata nella camera oscura

- Aggiunta una pulsazione molto contenuta alla luce rossa di sicurezza, con una variazione lenta dell'alone.
- I tre bagni di sviluppo ora mostrano riflessi e piccole increspature che si spostano fuori fase; alcune particelle di polvere attraversano lentamente il fascio della luce rossa, senza alterare la sequenza fotografica o le collisioni.
- Aggiunte tracce discrete di umidità e usura alle pareti per rendere meno uniforme l'interno.
- La regressione avanza la fase ambientale e verifica che il nodo sia inizializzato: GitHub Actions run 301 sul commit b8794b5200cbb0677242cdb9b79a06e6c222685a completed/success. [Apri la run 301](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51882306656). L'aggiunta delle particelle è stata verificata nella run 308 sul commit 71b62d9ceb1916360c3951d1fe6c695c91fa8dc2, completed/success. [Apri la run 308](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51882429721).
- La verifica headless non osserva la resa grafica, la leggibilità del contrasto o la qualità percepita dell'animazione in finestra.

## 2026-12-26 — Crossfade tra soundscape ambientali

- Sostituito il cambio immediato del loop con una transizione incrociata di 1,6 secondi tra due AudioStreamPlayer: il nuovo ambiente entra gradualmente mentre quello precedente sfuma.
- Gestito anche il cambio rapido di ambiente durante una transizione: viene mantenuto il player più udibile e riutilizzato quello più attenuato, evitando di accumulare loop.
- La run 289 sul commit d28820b06661978d549708663daf360eb97f4c0b ha superato import/parsing Godot 4.4.1, smoke test e regressione gameplay. [Apri la run 289](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51881231810).
- La CI non ascolta l'audio: durata percepita, livelli, click e qualità del mix devono ancora essere verificati su dispositivo reale.

## 2026-12-26 — HUD adattivo per schermi mobili

- Riorganizzato il layout dell'interfaccia in base alla larghezza del viewport: pannello titolo e archivio non si sovrappongono, i controlli touch mantengono una distanza minima, il suggerimento si sposta sopra joystick e pulsante d'interazione sui viewport stretti, mentre i dialoghi si ridimensionano.
- Aggiunta una regressione headless che esercita viewport 360×640 e 853×480 e verifica la separazione dei pannelli e dei controlli.
- La prima run 277 ha individuato due difetti introdotti nel refactoring (inizializzazione del pannello superiore e rientro del blocco responsive); corretti entrambi. Run 278 sul commit 02b72d6a0a8154b3c189679fc2af2b34d9a88c7d completed/success. [Apri la run 278](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51880985457).
- La verifica headless controlla gli offset e la logica di layout, non l'aspetto finale o la risposta al tocco su un dispositivo fisico.

## 2026-12-26 — Traccia fisica della scelta finale

- La camera oscura ora conserva una rappresentazione fisica della decisione conclusiva sul banco: stampe condivise, buste da restituire o scatola d'archivio.
- Il valore viene ricostruito da visited.archive_ending_choice al caricamento e aggiornato immediatamente quando il giocatore sceglie; non viene introdotto un inventario o un sistema di oggetti separato.
- La regressione verifica la sincronizzazione del valore salvato con lo stato dell'illustrazione. GitHub Actions run 261 sul commit d1589e98a9a220f084dcf721fdd54071ca0da47f completed/success. [Apri la run 261](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51880325955).
- Il test headless non verifica il rendering: posizione, leggibilità e qualità grafica della traccia sul banco restano da osservare in finestra.


## 2026-12-26 — Reazioni dei personaggi alla scelta conclusiva

- Aggiunte al catalogo dialoghi nove reazioni contestuali: barista, Marta e fotografa reagiscono a ciascuna delle tre decisioni sull'archivio (condividere, restituire, custodire).
- Le battute riconoscono le conseguenze pratiche della decisione senza risolvere il mistero o dichiarare una versione definitiva degli eventi.
- Regressione estesa per verificare tutte le combinazioni personaggio/esito. GitHub Actions run 248 sul commit 2481cc18ff228d8f6131b6563de143de7c8ffdd2 completed/success. [Apri la run 248](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51880141554).

## 2026-12-26 — Quarto movimento: ciò che resta

- Implementata una prima conclusione interattiva al banco della camera oscura, accessibile solo dopo il completamento della fotografia 18:10, della stazione, della memoria della casa, della bobina del cinema, della lastra del lungofiume e della scelta con la fotografa.
- Il giocatore sceglie una sola volta tra condividere le immagini con i dubbi, restituirle a chi potrebbe riconoscersi custodendo anonime le altre, oppure conservare l'archivio senza attribuzioni definitive.
- La decisione è salvata in visited.archive_ending_choice, aggiunge un appunto e una scheda illustrata; la scena non può essere riaperta per cambiare esito.
- Estesi i controlli headless per prerequisiti, dialogo a tre battute, visibilità delle tre opzioni, tutti e tre gli esiti, aggiornamento dell'archivio, persistenza e blocco della ripetizione.
- Il primo test ha individuato un difetto nel test stesso: le due scelte di prova successive non attraversavano tutte le battute del dialogo e lasciavano la finestra aperta. Il test è stato corretto per seguire il flusso reale; run 235 sul commit 3477747c601f1aa119606b4a7e7f8ae5e78261df è completed/success. [Apri la run 235](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51879889964).
- Il movimento IV è ora prototipato, ma non costituisce ancora il finale 1.0: mancano rifinitura narrativa, scena/animazioni conclusive, audio, verifica in finestra e prova in una partita completa.

## 2026-12-26 — Tende da sole animate dal vento

- Estesa l'animazione ambientale dei props: le tende da sole ora oscillano con una deformazione minima e sfasata tra le fasce, senza modificare ingombri o posizione.
- La regressione verifica che la fase delle tende avanzi; GitHub Actions run 221 sul commit d412661e4e154ea7bf8440d0beeb81e7cc507682 è completed/success.
- Il primo tentativo di test delle ombre aveva usato un metodo inesistente per ottenere l'indice dei figli; il test è stato corretto usando Node.get_index(), e la run 215 è poi passata. La run 221 conferma anche la nuova animazione.
- Nessuna verifica grafica in finestra: ampiezza, fluidità e leggibilità del movimento restano da osservare su viewport reale.

## 2026-12-26 — Ombre di contatto per protagonisti e NPC

- Aggiunta un'ombra ellittica semi-trasparente al protagonista e a ciascuno dei tre NPC.
- Le ombre sono nodi Polygon2D separati, con poligono a 12 vertici, collocati al punto d'appoggio e aggiunti prima degli sprite per rispettare l'ordine di disegno.
- Movimento, collisioni, Y-sort, dialoghi e persistenza non sono stati modificati.
- Estesa la regressione per controllare presenza, numero di vertici e ordine dei nodi. GitHub Actions run 215 sul commit `4ccc4fc16756f0c6531b89cd477a77d132260404` è completed/success: import/parsing, smoke test e regressione gameplay. La verifica visiva resta da eseguire.

## 2026-12-26 — Pavimentazione illustrata della piazza

- Aggiunta in `world.gd` una superficie in pietra a perimetro trapezoidale per lo spazio aperto davanti al bar: giunti orizzontali e leggermente svasati, segni d'usura e due canalette di drenaggio.
- La superficie viene disegnata dopo il terreno e prima delle strade: i percorsi restano visivamente prioritari. Non sono state modificate collisioni, hotspot, porte, posizioni dei props o navigazione.
- Aggiunta regressione per la presenza del passaggio di disegno e per i quattro vertici del perimetro.
- La prima CI (run 194) ha rilevato un'inferenza di tipo mancante nella coordinata delle scanalature; il tipo è stato esplicitato. La run 195 sul commit `31ea1d526bef66e6b0ac048789cf314e2623eb31` è completed/success: import/parsing, smoke test e regressione gameplay. [Apri la run 195](https://github.com/progliodario/Un-chimico-gioco/actions/runs/51876128683).
- Il test verifica la geometria dichiarata, non la resa visiva: la piazza deve ancora essere osservata in finestra e su viewport mobile.


## 2026-12-26 — Primo passaggio architettonico sulle facciate

- Rifinito il renderer comune delle cinque facciate principali in `world.gd`: tetti con tracce di tegole, fasce di intonaco, insegne su supporto, finestre con vetri/cornici/montanti/persiane, porte pannellate, maniglie e soglie.
- La geometria delle collisioni e gli ingressi non sono stati modificati; l'intervento è esclusivamente grafico.
- Godot 4.4.1 ha superato import/parsing, smoke test e regressione gameplay nella run 189 (commit `ba155960642888131691fad45546c9b9fd311843`); run 190 (commit `cbaf80f7e7f075f72b3bd4cee2c72acdb79476a8`) ha verificato la successiva pulizia delle primitive di disegno.
- La resa non è stata osservata in finestra: resta un passaggio procedurale intermedio, non architettura finale.

## 2026-12-26 — Increspature animate al lungofiume

- Aggiunto `scripts/river_water_art.gd`, un livello CanvasItem con riflessi mobili, piccoli punti luce e canne sulla riva.
- Le onde sono contenute nelle fasce d'acqua e lasciano liberi i due ponti; l'elemento viene ordinato dietro personaggi e props.
- La regressione headless verifica la creazione del nodo e l'avanzamento della fase periodica, ma non il disegno su schermo.
- GitHub Actions run 187 sul commit `aaaf961a79c3e287fddbeed7bc01ae4567350fbf`: completed/success.

## 2026-12-26 — Kit ambientale originale: 42 props in 14 famiglie

- Esteso `scripts/world_prop.gd` con 11 famiglie aggiuntive: fioriere, biciclette, bacheche, cassette postali, casse, cestini, tende, aiuole, staccionate, fili per il bucato e segnaletica.
- Distribuiti i nuovi elementi tra piazza, casa, stazione, bar e cinema, mantenendoli come nodi separati Y-sortable.
- Aggiunti dettagli vettoriali originali e leggere oscillazioni per vegetazione e panni; nessuna dipendenza esterna o asset di licenza.
- Aggiornata la regressione: conteggio esatto di 42 props e presenza di tutte le nuove tipologie.
- Durante la prima verifica CI sono emersi un'inferenza di tipo mancante per il colore dei panni e un conteggio atteso errato; entrambi corretti prima della verifica finale.
- GitHub Actions run 185 sul commit `5e94262846f09f5c681d4e99473402d20987a1f5`: completed/success.

## 2026-12-26 — Suggerimenti contestuali e priorità delle interazioni al lungofiume

- Il pulsante e il suggerimento descrivono le fasi del puzzle: lastra da osservare, tacche da allineare, confronto con il riflesso e risultato delle due ombre.
- La presenza della fotografa entro il raggio di dialogo mantiene la priorità sull'hotspot del fiume; il suggerimento del puzzle non sovrascrive quello della conversazione.
- Aggiunta regressione per i suggerimenti e la sovrapposizione dei raggi d'interazione. GitHub Actions run 179 sul commit `93b305c369edc89dcf90224480fdbd76a40e7efc` e run 180 sul commit `6b7d01fc8f76d83ac79ac35a1c35bc0619b85923`: completed/success.

## 2026-12-26 — Lastra fotografica visibile nel mondo

- Aggiunto `scripts/river_plate_art.gd`: un elemento ambientale illustrato sul bordo del fiume rende visibile il punto di interesse prima dell'interazione.
- La lastra cambia stato grafico tra coperta, recuperata e allineata; la fase finale mostra due ombre indistinte, coerenti con il limite informativo del puzzle.
- La regressione verifica creazione del nodo e sincronizzazione di `plate_stage`; non dichiara verificata la qualità della resa in finestra.
- GitHub Actions run 176 sul commit `3fdb671a493dcd057b73ac932c1350566f525d4f`: completed/success.

## 2026-12-26 — Terzo episodio fotografico: le ombre sul lungofiume

- Dopo aver completato la bobina del cinema, il giocatore può trovare una lastra fotografica presso il ponte sul fiume e allinearla al riflesso dell'acqua.
- Il confronto mostra due ombre senza volti né direzione leggibile: aggiunge un indizio, non una soluzione certa sull'identità delle persone o sul pacco della stazione.
- Aggiunti appunto persistente, scheda illustrata dedicata, azioni contestuali a due passaggi e reazioni di Marta e della fotografa.
- La regressione copre lo sblocco condizionale, il puzzle, archivio, appunto, dialoghi e salvataggio. Le prime esecuzioni hanno evidenziato un fixture incompleto e un ramo di dialogo collocato nel personaggio sbagliato; entrambi corretti prima della verifica finale.
- La regressione successiva verifica anche che la lastra resti non disponibile prima della bobina e che riguardare l'immagine non duplichi l'appunto. GitHub Actions run 172 sul commit `27e0b5fd435ae44e6ccc921e145a3f4f78331468` e run 174 sul commit `85d954b121066bc7694677a7a35c023bc4a9eb96`: entrambe completed/success.

## 2026-12-26 — Salvataggio sugli eventi di ciclo di vita

- Il mondo forza il salvataggio quando l'app viene sospesa, perde il focus, riceve una richiesta di chiusura della finestra o una richiesta Android di ritorno/uscita.
- Il salvataggio usa il percorso atomico già esistente (file temporaneo e backup), senza introdurre un secondo formato o un nuovo sistema parallelo.
- La regressione headless imposta posizioni nuove e invia le notifiche di sospensione, perdita del focus, chiusura finestra e richiesta Android di ritorno, poi rilegge il ConfigFile per verificare che la posizione sia stata effettivamente scritta.
- GitHub Actions run 178 sul commit `1e9025f36fdeddf6ecfdd280d159bcf3e15163a0`: completed/success.
- GitHub Actions run 167 sul commit `65dbb5c2656e8f580568c7e5ceaa22cfc0e877bb`: completed/success. La copertura headless non equivale ancora a una prova su Android fisico.

## 2026-12-26 — Reazioni narrative alla bobina del cinema

- Dopo la proiezione, Marta rilegge il registro e osserva che il pacco non risulta preso in carico; la fotografa commenta il fotogramma bruciato senza colmare ciò che non è visibile.
- Le reazioni sono condizionali allo stato del secondo episodio e agli incontri precedenti; nessuna delle due offre una soluzione definitiva.
- Aggiunta regressione per i dialoghi successivi al cinema. La prima esecuzione ha evidenziato che il fixture di recupero del salvataggio non conteneva i flag narrativi necessari al test successivo; il fixture è stato corretto senza cambiare la progressione di gioco. GitHub Actions run 164 sul commit `9faea246816a5ee769c593d52c33720dae7c64fd`: completed/success.

## 2026-12-26 — Primo soundscape originale e adattivo

- Creati tre loop WAV originali senza campioni esterni: ambiente della cittadina (acqua, vento e richiami lontani), camera oscura (ventilazione e gocce) e proiettore del cinema (motore e trascinamento della pellicola).
- Il soundscape cambia in base all'ambiente interno/esterno e usa un livello di volume prudente.
- La regressione carica tutte e tre le risorse e verifica formato, sample rate e contenuto. Non è stato eseguito un ascolto su speaker o dispositivo fisico.
- GitHub Actions run 159 sul commit `4e697b559f5fe2054d2035d270df43251006b92e`: completed/success.

## 2026-12-26 — Secondo episodio fotografico: la bobina del cinema

- Aggiunta una nuova interazione nel vecchio cinema: il giocatore allinea i segni di registro della pellicola e avvia la proiezione.
- La sequenza mostra una persona che lascia un pacco sotto la panchina della stazione; il fotogramma successivo è bruciato e non rivela chi torni a prenderlo.
- La scoperta produce un appunto persistente e una scheda illustrata nell'archivio; lo stato della bobina è salvato nella progressione esistente.
- Aggiunto un primo disegno del banco di proiezione e della luce sullo schermo.
- GitHub Actions run 156 sul commit `54b8f79cf3e034aa48becc930ae0ad8b8d4cb2ab`: completed/success, inclusi allineamento, proiezione, archivio e salvataggio.

## 2026-12-26 — Camera oscura, porte fisiche e catalogo dialoghi

- Aggiunto un primo set dressing illustrato della camera oscura: pavimento consumato, stampe appese, scaffale, banco, ingranditore, vasche chimiche, lavello e stampa fotografica che cambia con la progressione.
- La grafica dell'interno viene istanziata nelle esecuzioni grafiche; la CI headless verifica parsing, avvio e sincronizzazione dello stato, non la resa visiva.
- Le uscite dagli interni ora richiedono di raggiungere il vano porta: attraversare una parete laterale non fa più uscire dal locale; il pulsante contestuale segnala l'uscita solo vicino alla porta.
- Estratti i dialoghi dei tre personaggi in `dialogue_catalog.gd`, con condizioni per primo incontro, incontri successivi e progressione della fotografia.
- Regressione estesa con porte fisiche e catalogo. GitHub Actions run 153 sul commit `9eb291ff95e4cf14ff399ef32bb87c4c6d49692b`: completed/success.

## 2026-12-26 — Marta e la memoria della stazione

- Introdotta Marta, ex addetta alla biglietteria, come terzo personaggio ricorrente e NPC fisicamente presente nella sala d'attesa.
- Gli NPC interni sono ora interagibili senza uscire dall'edificio; la priorità dell'interazione distingue la persona dal tabellone della stazione.
- Il dialogo di Marta evolve dopo la scoperta della busta: un dettaglio quotidiano (due panini) amplia il ricordo di Lidia senza trasformarlo in una spiegazione definitiva.
- La seconda conversazione produce una scheda nell'archivio; il nuovo flag e il primo incontro sono persistenti.
- La regressione ha individuato e corretto una sovrapposizione tra raggio d'interazione di Marta e tabellone: il personaggio è stato riposizionato per mantenere entrambi gli hotspot raggiungibili.
- GitHub Actions run 143 sul commit `e2e6ae652ceac355b2aabd2a58445e166f660df2`: completed/success, inclusi i test di accesso, dialoghi, conseguenze e salvataggio.

## 2026-12-26 — Kit vettoriale originale per i personaggi

- Aggiunti `art/player_sheet.svg` e `art/npc_sheet.svg`: sprite originali con palette e proporzioni coordinate.
- Il protagonista usa quattro orientamenti e quattro frame di camminata per direzione, composti in `SpriteFrames` tramite `AtlasTexture`.
- Barista e fotografa condividono il foglio NPC ma occupano regioni distinte e hanno silhouette/accessori differenziati.
- Test headless superati nella GitHub Actions run 139 sul commit `b6fa3d880e9a9f9a65c7b4cbe9f38dd7978e5d99`.

## 2026-12-26 — Archivio fotografico illustrato

- Sostituito il taccuino essenziale con un archivio adattivo: schede progressive per fotografia, riscontro alla stazione, busta della casa e scelta di condivisione.
- Gli appunti completi restano leggibili; i reperti compaiono solo dopo la relativa scoperta.
- Miniature originali disegnate dal motore, senza asset esterni o dipendenze aggiuntive.
- GitHub Actions run 138 sul commit `864709d766ddde9d9f64370666764e908da5a53b`: completed/success, inclusi i test di progressione dell'archivio.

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
