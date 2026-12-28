# La luce latente

**La luce latente** è un'avventura narrativa 2D top-down ambientata in una cittadina italiana di provincia. Il protagonista riordina l'archivio di una camera oscura prossima alla chiusura e, attraverso fotografie, oggetti e incontri, scopre frammenti di vite e ricordi.

> Posso riportare alla luce un'immagine, ma non posso decidere cosa significhi per chi la guarda.

Non è un adattamento della canzone «Un chimico»: trama, personaggi, dialoghi, scene e contenuti sono originali. La chimica fotografica è una grammatica interattiva e una metafora, non un simulatore scientifico.

## Direzione del prodotto

- Avventura narrativa/esplorativa 2D, top-down leggermente inclinata.
- Cittadina compatta semi-open-world: strade, piazza, lungofiume e interni sono collegati fisicamente.
- Android prioritaria; Windows supportata.
- Durata di riferimento: 2–3 ore per una prima partita attenta; nessun contenuto va aggiunto per allungare artificialmente l'esperienza.
- Cast obiettivo: tre personaggi ricorrenti principali; un quarto soltanto se indispensabile alla storia.
- Tono poetico e malinconico, ma concreto e quotidiano.
- Fotografia come meccanica centrale; esplorazione, dialoghi e scelte come sostegno.
- Cast ristretto, scelte limitate ma persistenti, finale preparato dalle azioni.
- Nessun combattimento, crafting esteso, multiplayer o mondo enorme.

**La direzione vincolante, il perimetro 1.0, la roadmap e i gate sono in [Direzione e roadmap 1.0](docs/DIREZIONE_E_ROADMAP_1_0.md).** La proposta narrativa in lavorazione è in [Bible narrativa preliminare](docs/BIBLE_NARRATIVA_PRELIMINARE.md); i criteri per le prove con giocatori e su hardware sono in [Criteri di qualità e playtest](docs/CRITERI_QUALITA_E_PLAYTEST.md).

## Luoghi

1. Camera oscura e laboratorio fotografico.
2. Piazza e bar.
3. Vecchia stazione.
4. Casa dimenticata.
5. Lungofiume e ponti.
6. Vecchio cinema.

La mappa prototipale è continua e misura 3200×2200 unità. Questa dimensione è un dato tecnico provvisorio, non una promessa sulla scala finale.

## Stato reale

**Prototipo tecnico con una prima catena narrativa, non ancora vertical slice artistica e non release candidate.**

Ultima validazione automatizzata del gioco: GitHub Actions [run 52215858669](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52215858669), completed/success sul commit `22e2784ed62a13ee46c9b037a6b69054f752102e`. Import/parsing Godot 4.4.1, smoke test headless e regressione completa sono riusciti. La tranche rende adattiva l'altezza minima dello scroll dell'archivio: su viewport bassi il contenuto si contrae entro un limite proporzionale, mantenendo schede e appunti raggiungibili senza imporre al pannello un'altezza minima eccessiva. La regressione controlla 519×320, 640×360, 854×480, 360×640 e 1280×720. Restano valide le verifiche precedenti: run 714 per il reflow delle schede e run 715 per la rimozione dell'invalidazione canvas vuota del protagonista. La verifica documentale [run 83](https://github.com/progliodario/Un-chimico-gioco/actions/runs/52207780716) ha validato il precedente snapshot `b15b815`; questa tranche aggiorna nuovamente i documenti. Sono verifiche headless: non dimostrano resa grafica, leggibilità reale, FPS o usabilità su hardware. Le prove headless non dimostrano rendering in finestra, leggibilità reale, input su hardware, ascolto audio, prestazioni o export. Il prompt operativo per la nuova chat è in [Avvio nuova chat](docs/AVVIO_NUOVA_CHAT.md).

Nel progetto sono presenti mondo continuo procedurale, 42 props ambientali originali Y-sortable (alberi, panchine, lampioni, fioriere, biciclette, bacheche, cassette postali, casse, cestini, tende, aiuole, staccionate, fili per il bucato e segnaletica), movimento tastiera/touch, joystick virtuale, collisioni, primi interni, tre NPC con dialoghi contestuali e ricordi persistenti, una scelta persistente della fotografa, sequenza fotografica in tre fasi, un episodio nel vecchio cinema (allineamento e proiezione di una bobina), un terzo episodio al lungofiume (lastra visibile nel mondo e allineamento al riflesso) e archivio fotografico illustrato con schede progressive e appunti consultabili, classificati testualmente come OSSERVATO, RACCONTATO, ANNOTATO e NON VERIFICATO. Il protagonista usa uno spritesheet vettoriale originale a quattro direzioni; barista, fotografa e Marta hanno sprite distinti. Protagonista e NPC hanno ombre di contatto ellittiche, morbide e separate dagli sprite, per ancorare le figure al terreno. Il protagonista ha ora un lieve respiro in idle e un piccolo rimbalzo coordinato con il ciclo di camminata; le ombre reagiscono con variazioni di scala quasi impercettibili. I tre NPC hanno micro-animazioni idle con fasi sfalsate e piccoli spostamenti laterali/rotazioni quasi impercettibili, così non si muovono all'unisono; la regressione controlla le fasi indipendenti invece di confrontare un singolo campione sinusoidale potenzialmente coincidente. Le oscillazioni di alberi, fioriere, tende e bucato partono da fasi deterministiche derivate dalla posizione, evitando un movimento ambientale sincronizzato. Run 415 verifica la logica delle fasi e delle pose, non la resa visiva. Tre soundscape originali cambiano tra cittadina, camera oscura e cinema con crossfade tra due player; il codice evita di accumulare loop quando una transizione viene interrotta. Il vecchio cinema dispone ora di un fascio di proiezione animato, pulviscolo in sospensione e bobine che ruotano lentamente; la regressione headless ne verifica la fase, non la resa visiva. Lo schermo cambia con la bobina: immagine sfocata, riferimenti di allineamento e fotogramma della banchina con figura anonima e pacco. La CI verifica la sincronizzazione, non la resa visiva. Il cambio di stato include un breve lampo di transizione, una banda di scansione e fori di trascinamento; run 350 verifica la temporizzazione, non il rendering. La stazione mostra un tabellone illustrato che cambia quando viene scoperta la discrepanza delle 18:10; nella casa, la ricevuta di Lidia emerge visivamente dalla busta dopo il ritrovamento dell'indizio. La regressione run 361 verifica gli stati dei due elementi, non il rendering. I tre NPC hanno ora accessori distintivi sovrapposti agli sprite (grembiule e spilla del barista, tracolla e fotocamera, sciarpa e punzonatrice di Marta); quattro lampioni principali hanno piccoli aloni caldi animati. Run 373 verifica la presenza e l'avanzamento delle fasi, non il rendering. Il lungofiume dispone di increspature animate e riflessi discreti. I dialoghi di Marta e della fotografa reagiscono alla bobina proiettata e alla lastra del lungofiume. I dialoghi sono raccolti in un catalogo riutilizzabile; gli NPC interni sono interagibili e le uscite richiedono di raggiungere fisicamente il vano porta. La camera oscura dispone di un set dressing illustrato con banco, vasche, ingranditore e stampa che segue la progressione; la luce rossa pulsa lievemente, i bagni mostrano riflessi mobili, particelle di polvere attraversano il fascio luminoso e un orologio fermo sulle 18:10 richiama il motivo centrale della storia. Dopo la catena dei tre episodi e la scelta sulla fotografia della fotografa, il banco può avviare il quarto movimento: tre conclusioni alternative per il destino dell'archivio (condividere, restituire, custodire), salvate e rappresentate con una nuova scheda illustrata. Barista, Marta e fotografa reagiscono in seguito alla decisione con dialoghi distinti. La scelta lascia inoltre una traccia fisica diversa sul banco della camera oscura, ricostruita anche al caricamento. La scheda conclusiva dell'archivio usa ora una miniatura specifica per stampe condivise, buste restituite o scatola custodita; run 688 verifica la corrispondenza dello stato con il tipo di illustrazione e run 689 verifica la traccia fisica per tutti e tre gli esiti; run 696 verifica etichette epistemiche e migrazione delle note; run 698 verifica completezza della testimonianza di Marta e coerenza della descrizione in sviluppo; run 702 verifica la distinzione tra preparazione e consegna nella scelta di restituzione; run 704 verifica anche le formulazioni degli epiloghi; run 708 verifica la cadenza massima di redraw dei tre elementi ambientali. Nessuna di queste prove misura gli FPS su dispositivo o verifica il rendering. L'HUD si adatta alla larghezza del viewport, separando il suggerimento dai controlli touch sugli schermi stretti e ridimensionando dialoghi e pulsanti. Le cinque facciate principali hanno ora un primo passaggio architettonico comune con tetti stratificati, insegne, finestre incorniciate, persiane e porte dettagliate. La piazza davanti al bar ha inoltre una prima superficie in pietra con giunti, usura, canalette, piccole scheggiature, zone d'umidità e foglie cadute, disegnata sotto le strade senza alterare collisioni o percorsi. La facciata del bar usa intonaco illustrato, tegole in terracotta, legno consumato sulla porta, vetri verde-grigi invecchiati, una soglia e un architrave in pietra; i materiali sono applicati senza modificare aperture, sagoma, percorsi o collisioni. Le schede dell'archivio passano inoltre a una disposizione verticale sui viewport inferiori a 520 px, mantenendo immagine e testo leggibili su telefoni stretti; run 391 copre la soglia responsive, non il rendering effettivo. Le tende da sole del paese hanno un movimento leggero al vento.

La regressione include controller e joystick, layout HUD, 42 props in 14 famiglie, fasi ambientali, ombre/pose, archivio senza checklist, classificazione di osservazioni/testimonianze/annotazioni/collegamenti non verificati, attribuzione delle voci, migrazione delle note legacy senza duplicazioni, completezza della testimonianza di Marta, coerenza della stampa in sviluppo, distinzione tra buste preparate e fotografie effettivamente restituite, limiti di consenso negli epiloghi, redraw ambientale limitato a 30 Hz per tre illustrazioni, dialoghi, episodi fotografici, tre esiti del quarto movimento e relative miniature e tracce fisiche, collisioni, porte, ponti, salvataggi e recupero backup, ciclo di vita audio e input da tastiera. La CI headless non dimostra resa grafica, giocabilità in finestra, touch su Android fisico, ascolto del mix, prestazioni su hardware o build esportate.

**Stato prodotto:** prototipo tecnico; non ancora vertical slice artistica, release candidate o 1.0. La Fase 1 — verità visiva e usabilità — resta aperta e bloccante. La priorità è verificare il gioco in finestra e percorrere manualmente i sei luoghi prima di produrre asset in massa. Il prossimo gate è l'audit visivo; solo dopo si affronta la micro-area piazza/bar–camera oscura. La roadmap vincolante è in [Direzione e roadmap 1.0](docs/DIREZIONE_E_ROADMAP_1_0.md).

## Da dove ripartire

1. Leggere [Avvio nuova chat](docs/AVVIO_NUOVA_CHAT.md) e [Contesto canonico per nuove chat](docs/CONTESTO_PER_NUOVE_CHAT.md).
2. Leggere [Direzione e roadmap 1.0](docs/DIREZIONE_E_ROADMAP_1_0.md).
3. Consultare [Direzione creativa](docs/DIREZIONE_CREATIVA.md), [Bible narrativa preliminare](docs/BIBLE_NARRATIVA_PRELIMINARE.md), [Arco narrativo](docs/ARCO_NARRATIVO.md), [Direzione artistica 2D](docs/DIREZIONE_ARTISTICA_2D.md), [Meccaniche](docs/MECCANICHE.md), [Ambienti e mappa](docs/AMBIENTI_E_MAPPA.md) e [Piano tecnico](docs/PIANO_TECNICO.md).
4. Consultare [Criteri di qualità e playtest](docs/CRITERI_QUALITA_E_PLAYTEST.md), [Checklist di verifica](docs/VERIFICA_PROTOTIPO.md) e [Changelog](docs/CHANGELOG.md).
5. Verificare sempre lo stato attuale di `main` prima di intervenire.

## Struttura tecnica

- `project.godot`: configurazione Godot 4.x.
- `scenes/main.tscn`: scena principale.
- `scripts/world.gd`: mondo, collisioni, hotspot, interni, UI, dialoghi, progressione e salvataggio.
- `scripts/player.gd`: movimento, pose e camera.
- `scripts/virtual_joystick.gd`: input touch.
- `scripts/npc.gd`, `scripts/world_prop.gd`: NPC e props ambientali.
- `art/plaza_paving.svg`: texture vettoriale originale per la pavimentazione della piazza.
- `art/bar_facade_plaster.svg`, `art/bar_roof_tiles.svg`, `art/bar_door_wood.svg`, `art/bar_window_glass.svg`, `art/bar_threshold_stone.svg` e `art/bar_lintel_stone.svg`: materiali originali per intonaco, tegole, porta, vetri, soglia e architrave del bar. Le run 536 e 539 coprono caricamento e geometrie dei materiali più recenti. Resa ancora da osservare e calibrare in finestra.
- `scripts/dialogue_catalog.gd`: contenuti dialogo e condizioni contestuali.
- `scripts/photo_archive.gd`, `scripts/archive_artwork.gd`: archivio e miniature.
- `scripts/darkroom_art.gd`: primo set dressing illustrato della camera oscura.
- `scripts/river_plate_art.gd`: elemento ambientale illustrato della lastra fotografica al lungofiume, aggiornato con la progressione.
- `scripts/river_water_art.gd`: increspature animate e riflessi del fiume, con animazione discreta e senza asset esterni.
- `audio/town_ambience.wav`, `audio/darkroom_ambience.wav`, `audio/cinema_projector.wav`: loop originali generati proceduralmente e selezionati in base all'ambiente.
- `tests/test_photo_sequence.gd`: regressione headless del prototipo, inclusi i casi limite del joystick touch a dimensione zero e dopo il layout.
- `.github/workflows/godot-validation.yml`: validazione con Godot 4.4.1 per modifiche non documentali.
- `.github/workflows/docs-validation.yml` e `.github/scripts/check_markdown_links.py`: controllo offline dei collegamenti Markdown locali.

## Regole di sviluppo

- Lavorare direttamente su `main`; niente branch o PR per questo flusso.
- Procedere autonomamente con scelte tecniche ragionate.
- Non inventare test, prove visive, build o risultati.
- Test mirati per cambiamenti a basso rischio; CI completa ai gate importanti.
- Ogni tranche significativa aggiorna changelog, checklist e contesto canonico.
- Il codice presente non è automaticamente una funzionalità verificata in gioco.

## Motore

Godot 4.x / GDScript. La CI attuale usa Godot 4.4.1. Android e Windows restano piattaforme da verificare con export e test reali.
