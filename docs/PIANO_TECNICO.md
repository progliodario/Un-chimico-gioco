# Piano tecnico

## Motore

Godot 4.x, 2D, GDScript. Il motore è adatto a un'avventura top-down contenuta, con esportazione prevista per Android e Windows. La scelta resta subordinata a test reali di progetto ed export.

## Struttura

- `scenes/main.tscn`: scena principale del mondo.
- `scripts/world.gd`: mappa continua, disegno dei fondali, collisioni, hotspot, interni, UI e salvataggio.
- `scripts/player.gd`: movimento, posa direzionale su quattro orientamenti, ciclo di camminata procedurale, collisioni e camera. Non è ancora uno spritesheet artistico definitivo.
- `scripts/world_prop.gd`: props ambientali autonomi (alberi, panchine, lampioni) con disegno e ordinamento Y rispetto agli attori.
- `scripts/virtual_joystick.gd`: joystick touch per Android.
- `docs/CONTESTO_PER_NUOVE_CHAT.md`: fonte canonica per riprendere il lavoro in nuove sessioni.

## Input

- Azioni `move_up/down/left/right` mappate su WASD e frecce.
- Tasto E per interagire.
- Joystick virtuale e pulsante contestuale su touchscreen.
- Stesse regole di gioco su tutte le piattaforme.

## Mondo

- Coordinate di mondo 3200×2200.
- Camera2D segue il personaggio con smoothing. Il nodo mondo usa Y-sort per ordinare attori e props ambientali collocati come nodi figli.
- CharacterBody2D con collisione.
- StaticBody2D/CollisionShape2D per confini, edifici e acqua.
- Interazioni contestuali in prossimità di hotspot.
- Interni integrati nello stesso spazio, raggiungibili da porte.
- Salvataggio locale con ConfigFile in user://.

## UI e accessibilità

- CanvasLayer separato dal mondo.
- UI minimale per luogo, suggerimento contestuale, joystick e interazione.
- Layout touch-first, con controlli non sovrapposti alle aree centrali.
- Da verificare su viewport 16:9, 20:9 e finestre desktop ridimensionate.

## Processo

1. Validare il prototipo in Godot 4.x e correggere errori.
2. Completare collisioni, porte e percorsi.
3. Realizzare una vertical slice con un interno, un personaggio, un enigma e un salvataggio.
4. Migliorare art direction, animazioni e audio.
5. Espandere la storia e gli altri ambienti.
6. Verificare export e prestazioni su Android e Windows.
7. Test di release.

Non dichiarare superati test o export finché non sono stati realmente eseguiti.
