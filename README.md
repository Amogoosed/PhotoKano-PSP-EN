# PhotoKano (PSP) - English Fan Translation

An unofficial English translation patch for PhotoKano (ULJS00378, Japan).
The game and everything in it belong to Enterbrain / KADOKAWA and DINGO Inc.

This patch is free. If you paid for it, someone scammed you.
Please don't share pre-patched copies of the game.

## Download

**[Download the patch from the Releases page](https://github.com/Amogoosed/PhotoKano-PSP-EN/releases)**

## What's translated

- All story and event dialogue, choices and the backlog
- Menus, the map, the calendar, the camera and Photo Session screens
- Event Replay, Config, the save and load screens, hints and system messages
- Title logo, notice screen and the XMB game title and icon

## What you need

1. Your own dump of the Japanese UMD as an .iso file.
   It must be an untouched dump with this MD5:

   | | MD5 |
   |---|---|
   | Original ISO | `509E9C41A915CB220DE249852974F810` |

2. **Windows:** nothing else. The patcher is included.
   **Mac / Linux:** the xdelta3 command-line tool.

## What's in the download

| File | What it is |
|---|---|
| `patch.bat` | drag-and-drop patcher for Windows |
| `xdelta3.exe` | xdelta 3.1.0 (64-bit), used by patch.bat |
| `PhotoKano_EN.xdelta` | the patch itself |
| `README.txt` | the readme |

## How to apply

### Windows (easiest)

1. Unzip everything into one folder.
2. Drag your original PhotoKano .iso onto `patch.bat`.
3. Wait until it says "Done!". It checks your ISO first, patches it, then checks the result.
4. `PhotoKano_EN.iso` is created in the same folder as your original ISO.
   Your original ISO is not changed.

### Other patchers (xdelta UI, Delta Patcher, online xdelta patchers)

- **Patch:** `PhotoKano_EN.xdelta`
- **Source file:** your original PhotoKano .iso
- **Output file:** a new name, e.g. `PhotoKano_EN.iso`

### xdelta3 (command line, Mac / Linux)

```
xdelta3 -d -s "PhotoKano (Japan).iso" PhotoKano_EN.xdelta PhotoKano_EN.iso
```

If you used another patcher, check the result. The patched ISO should
have this MD5 (patch.bat checks this for you):

| | MD5 |
|---|---|
| Patched ISO | `B3FC55F9B2C2E8285BDA2173CD528353` |

If the patcher fails or the MD5 doesn't match, your original dump is
different (wrong region, a modified or compressed dump, etc.). Re-dump
your UMD as a plain .iso and try again.

## Playing

- **Real PSP:** copy `PhotoKano_EN.iso` to `ms0:/ISO/` and run it with custom
  firmware (tested on a real PSP with ARK CFW).
- **PPSSPP:** open `PhotoKano_EN.iso` as usual.

**Saves:** the patch uses the same game ID as the Japanese release
(ULJS00378), so your existing saves should load.

**Installed game data:** if you installed the game data to your memory stick
from the Japanese game or an older version of this patch, the game may keep
loading the old text. Delete the PhotoKano install data
(`ms0:/PSP/SAVEDATA/ULJS00378INSTALL`) and install it again.
Don't delete your normal saves.

## Translation notes

- The player's name: the game still uses the name you enter at the start.
  The default surname is shown in Japanese (前田) unless you change it.
- A very small number of lines were reworded to stay within the character limits.
  Don't worry, most of suggestive dialogues, story and routes are unchanged.

## Known issues

- The day counter on the calendar reads "1 Day" instead of "Day 1". The
  number is drawn by the game's code at a fixed spot, so it can't be moved
  with a graphics edit.
- If you spot a typo, untranslated text or a crash, please report it with
  a screenshot and where it happened.

## Technical changes (for the curious)

- **DATA1.DNS:** translated scripts and re-made graphics (rebuilt CPK,
  re-encrypted).
- **EBOOT.BIN:** translated system text, plus small code fixes:
  - an extra splash screen
  - nameplate spacing for English names
  - the backlog highlight box: it no longer drifts away from its line
    after multi-line entries
  - smaller text in the backlog, so long lines fit on the screen
- **PARAM.SFO / ICON0.PNG:** English XMB title and icon.

## Use of AI (LLM)

This patch was partly made with the help of an LLM. It was
used for much of the translation, some of the graphics and the tools behind the patch.

I edited the rest of the translation by hand (especially brought back the
suggestive dialogues), translated the song lyrics and tested the game on a real PSP.
I haven't checked every single line against the Japanese script, so some lines may
still be wrong or sound unnatural. If you find one, please report.

Checked for now: Haruka - Kanon - Nonoka - Tomoe

## Credits

Translation, graphics and testing: Amogoose_

xdelta3 by Joshua MacDonald, GPL license.
Source: https://github.com/jmacd/xdelta-gpl

Thanks for playing!
