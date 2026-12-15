# Bundled audio — provenance and licensing

Every file in this folder ships inside the app, so each one needs a license that
permits redistribution in a commercial App Store app. Record new tracks here **at
the time you download them** — the original filename is the only provenance a
downloaded file carries, and re-encoding to AAC strips it.

Three earlier tracks (`rain`, `ocean`, `piano`) had to be replaced in September 2026
because they were renamed to generic names on the way in, leaving no way to
establish what they were or who owned them. This file exists so that can't recur.

All entries are credited in-app under Profile → Music credits.

| File | Track | Artist | License | Source |
|---|---|---|---|---|
| `arnor.m4a` | Arnor | Alex-Productions | [CC BY 3.0](https://creativecommons.org/licenses/by/3.0/) | chosic.com |
| `evening-improvisation.m4a` | Evening Improvisation (with Ethera) | Spheriá | [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) | chosic.com |
| `golden-hour.m4a` | Golden Hour | Purrple Cat | [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) | chosic.com |
| `long-way-home.m4a` | The Long Way Home | Alex-Productions | [CC BY 3.0](https://creativecommons.org/licenses/by/3.0/) | chosic.com |
| `moonlight.m4a` | Moonlight | Scott Buckley | [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) | chosic.com |
| `transcendence.m4a` | Transcendence | Alexander Nakarada | [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) | chosic.com |
| `piano.m4a` | Beauty | MaxKoMusic | [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) | [chosic.com/download-audio/45455/](https://www.chosic.com/download-audio/45455/) |
| `ocean.m4a` | Morning Surf at Boracay, Philippines | nervousneal | [CC0 public domain](https://creativecommons.org/publicdomain/zero/1.0/) | [freesound.org/s/341854/](https://freesound.org/s/341854/), via chosic.com |
| `rain.m4a` | Rain | Chosic sound effects | Free for commercial use, no attribution required | [chosic.com sound effects](https://www.chosic.com/free-music/sound-effects/) |

## Encoding

Bundled files are 32 kHz stereo AAC at ~96 kbps, which is what keeps the app
under control size-wise (the original MP3s totalled ~85 MB against ~30 MB now):

```sh
afconvert -f m4af -d aac@32000 -b 96000 "Original(chosic.com).mp3" track.m4a
```

After adding a file, register it in `Resonance.xcodeproj` (Copy Bundle Resources)
and add it to `AmbientSound.allSounds` in `Models.swift`. `AmbientSound` resolves
`.m4a` first and falls back to `.mp3`, so the extension isn't load-bearing.
