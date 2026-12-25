# The sound

The MP3s come from running the cartridge and synthesising what it writes to the sound chip: they are not recorded from an MSX.

## The voices

The game **speaks English**. It carries eleven digitised recordings, one word each, and strings them into sentences (`voz`, 0x5C32). While it talks, the computer stops.

**We have not listened to them.** What they say is worked out from where they play and from the signs of the first Flight Deck, which said the same in writing. If you hear something else, trust your ears.

| Voice | Would say | |
|---|---|---|
| 0 | target | <audio controls src="audio/voz_00.mp3"></audio> |
| 1 | flight deck | <audio controls src="audio/voz_01.mp3"></audio> |
| 2 | radar | <audio controls src="audio/voz_02.mp3"></audio> |
| 3 | out | <audio controls src="audio/voz_03.mp3"></audio> |
| 4 | of | <audio controls src="audio/voz_04.mp3"></audio> |
| 5 | range | <audio controls src="audio/voz_05.mp3"></audio> |
| 6 | plane | <audio controls src="audio/voz_06.mp3"></audio> |
| 7 | circling | <audio controls src="audio/voz_07.mp3"></audio> |
| 8 | under | <audio controls src="audio/voz_08.mp3"></audio> |
| 9 | attack | <audio controls src="audio/voz_09.mp3"></audio> |
| 10 | fuel | <audio controls src="audio/voz_10.mp3"></audio> |

| When | Voices | Likely sentence |
|---|---|---|
| On changing screen | 0 / 1 / 2 | Target / Flight deck / Radar |
| The ship gets near the islands | 1 8 9 | Flight deck under attack |
| An enemy fires | 6 8 9 | Plane under attack |
| A plane runs dry | 6 3 4 10 | Plane out of fuel |
| A plane reaches the edge | 6 4 2 | Plane off radar |
| A plane waits to land | 6 7 | Plane circling |
| The ship reaches the edge | 0 3 4 5 | Target out of range |
| The island is complete | 9 0 | Attack target |

## The music

Just one tune, in the introduction. It lasts two minutes.

| | |
|---|---|
| The introduction | <audio controls src="audio/musica_presentacion.mp3"></audio> |

## The noises

| | |
|---|---|
| The truck's engine | <audio controls src="audio/fx_motor_del_camion.mp3"></audio> |
| The catapult and the take-off | <audio controls src="audio/fx_catapulta_y_despegue.mp3"></audio> |
| Falling on take-off | <audio controls src="audio/fx_caida_al_despegar.mp3"></audio> |
| The approach and the braking | <audio controls src="audio/fx_aproximacion_y_frenada.mp3"></audio> |
| The braking alone | <audio controls src="audio/fx_frenada.mp3"></audio> |
| Going round again | <audio controls src="audio/fx_otra_vuelta.mp3"></audio> |
| An explosion | <audio controls src="audio/fx_explosion.mp3"></audio> |
| The count of points | <audio controls src="audio/fx_pitido_de_la_prima.mp3"></audio> |
| A rocket | <audio controls src="audio/fx_cohete.mp3"></audio> |
