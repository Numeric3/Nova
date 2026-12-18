# Nova — a 2D game engine for AutoIt

A 2D engine written in pure AutoIt, sitting on Windows Direct2D and Direct3D 11.
No DLL to download, no C compiler, no server: copy the folder, write two
functions — `Update()` and `Draw()` — and the game runs at 60 frames per second,
vsync on.

```
Nova.au3              <- the only file your script includes
src/                  <- the engine (5 modules, 9 669 lines)
examples/             <- 01_hello.au3, 02_plateforme.au3, 03_catch.au3 (all playable)
tests/                <- reference scene + 213 unit checks
tools/                <- Python verifiers (standard library only)
tools/headers/        <- Wine + mingw-w64 interface headers, licence listed in PROVENANCE.md (never archived)
docs/                 <- quick_start.md, course.md + Nova-course.pdf (beginner course),
                          api.md (reference), technique.md (workshop notes, French)
MANIFEST.md           <- which folder is required and which is not
```

## Requirements

| Need | Detail |
| --- | --- |
| Windows | 10 or 11, 64-bit is fine |
| AutoIt | 3.3.16.x, x86 or x64 interpreter |
| DirectX | already in Windows (`d3d11.dll`, `d2d1.dll`, `dwrite.dll`) |
| Python | only to run the verification suite (3.8+, no dependency) |

Nova adapts COM pointer reads and native structure alignment to the AutoIt
process architecture. The included runtime checks have been exercised with the
x86 interpreter; x64 requires a matching AutoIt x64 interpreter. If the
graphics driver refuses hardware, `_Nova_Create(..., 1)` switches rendering to
**WARP**, the Windows CPU rasteriser: slower, but never a black screen.

## Two minutes to a window

Save this file next to `Nova.au3`:

```autoit
#include "Nova.au3"

Func Update($fDT)                       ; $fDT = seconds since the previous frame
    If _Nova_KeyHit($NOVA_VK_ESCAPE) Then _Nova_Quit()
EndFunc

Func Draw()
    _Nova_ClearColor(_Nova_RGB(16, 24, 32))
    _Nova_FillCircle(200, 150, 40, _Nova_RGB(80, 200, 255))
    _Nova_TextUI("Hello Nova", 20, 20, _Nova_RGB(255, 255, 255), 20)
EndFunc

If Not _Nova_Create("My game", 800, 600, 0) Then
    MsgBox(16, "Nova", _Nova_LastError())
    Exit 1
EndIf
_Nova_Run("Update", "Draw", 60)         ; 60 = target frames per second, vsync on
_Nova_Destroy()
```

Double-click it, or run it from a command line:

```
"C:\Program Files (x86)\AutoIt3\AutoIt3.exe" MyGame.au3
```

Three rules are enough never to be surprised:

1. **Draw only inside `Draw()`.** A primitive called outside a frame returns `0`
   with `@error = $NOVA_ERR_STATE`; it never paints blind.
2. **Anything that moves uses `$fDT`.** `x += 320 * $fDT` gives the same speed at
   30, 60 or 144 fps.
3. **A failure is read, not invented.** Every function returns `0` (or an empty
   string) and sets `@error`; `_Nova_LastError()` gives the full chain of what
   went wrong.

## What the engine puts in the player's hands

| Groups | Functions |
| --- | --- |
| Window and loop | `_Nova_Create` `_Nova_Run` `_Nova_Quit` `_Nova_IsRunning` `_Nova_Destroy` `_Nova_Title` `_Nova_SetVSync` |
| Time and measures | `_Nova_Time` `_Nova_DT` `_Nova_FPS` `_Nova_FrameMs` `_Nova_UpdateMs` `_Nova_DrawMs` `_Nova_FrameCount` |
| Shapes | `_Nova_ClearColor` `_Nova_FillRect` `_Nova_DrawRect` `_Nova_FillCircle` `_Nova_DrawEllipse` `_Nova_DrawLine` `_Nova_RectUI` |
| Text | `_Nova_Text` (world space, follows the camera) `_Nova_TextUI` (screen space) |
| Images and sprites | `_Nova_LoadImage` `_Nova_ImageWidth` `_Nova_ImageHeight` `_Nova_Image` `_Nova_ImageScaled` `_Nova_ImagePart` (sprite sheet) `_Nova_ImageFree` `_Nova_ImageCount` |
| Tile map | `_Nova_TileCreate` `_Nova_TileMap` (from a file) `_Nova_TileDefine` `_Nova_TilePut` `_Nova_TileAt` `_Nova_TileAtPx` `_Nova_TileSolid` `_Nova_TileDraw` `_Nova_TileFree` + `_Nova_TileCols/Rows/Size/WorldW/WorldH` |
| Platformer physics | `_Nova_BodyCreate` (17 named slots) `_Nova_BodyStep` (gravity, floor, walls, ceiling, anti-tunnelling sub-steps) `_Nova_BodyMove` `_Nova_BodyOverlap` `_Nova_BoxOverlap` `_Nova_BodyCenterX/Y` `_Nova_BodyData` |
| Motion of a body | `$NOVA_BODY_ANGLE` `_AV` `_AACC` `_AINERTIA` (spin slows itself down) `_AVMAX` (deg/s cap) `_FRICTION` (px/s^2 pulling VX to 0) `_AX` `_AY` — every one of them is 0 by default, so an existing game keeps its exact feel |
| Camera | `_Nova_Camera` `_Nova_CameraX` `_Nova_CameraY` `_Nova_CameraFollow` (tracks a target, clamps to the level bounds) |
| Input | `_Nova_Key` `_Nova_KeyHit` `_Nova_KeyUp` `_Nova_KeyInject` `_Nova_InputScript` (key script for tests) `_Nova_MouseX/Y` `_Nova_MouseDown` `_Nova_MouseHit` `_Nova_WheelDelta` |
| Gamepad | `_Nova_PadEnable` `_Nova_PadPoll` `_Nova_PadPresent` `_Nova_PadDown` `_Nova_PadHit` `_Nova_PadAxis` `_Nova_PadPOV` (read through `joyGetPosEx`, the Windows Multi-Media API) |
| Particles | `_Nova_ParticleEmit` `_Nova_ParticleUpdate` `_Nova_ParticleDraw` `_Nova_ParticleCount` `_Nova_ParticleClear` |
| Sound | `_Nova_SoundOpen` `_Nova_SoundPlay` `_Nova_SoundStop` `_Nova_SoundClose` `_Nova_SoundVolume` `_Nova_SoundPitch` `_Nova_SoundPan` `_Nova_MusicPlay` `_Nova_MusicStop` |
| Debug overlay | `_Nova_DebugSet` (`$NOVA_DEBUG_BOX/VEL/ACC/SPIN/ALL`) `_Nova_DebugBody` — box, velocity arrow, acceleration arrow, centre, facing mark, drawn over one body only |
| Save game | `_Nova_SaveSet` `_Nova_SaveGet` `_Nova_SaveIndex` `_Nova_SaveWrite` `_Nova_SaveRead` `_Nova_SaveClear` (flat JSON, one readable file) |
| Scenes | `_Nova_ScenePush` `_Nova_ScenePop` `_Nova_SceneTop` `_Nova_SceneDepth`, routed by `_Nova_SceneUpdate` / `_Nova_SceneDraw` |
| Random and animation | `_Nova_Seed` `_Nova_Random` `_Nova_RandomInt` `_Nova_AnimFrame` (fixed rate) `_Nova_AnimCreate` `_Nova_AnimAdd` (one duration per frame) `_Nova_AnimFrames` `_Nova_AnimDuration` `_Nova_AnimFrameAt` `_Nova_AnimFree` |
| Maths | `_Nova_Clamp` `_Nova_Lerp` `_Nova_Sign` `_Nova_Min` `_Nova_Max` `_Nova_Sqrt` `_Nova_Dist` `_Nova_RGB` `_Nova_RGBA` `_Nova_Alpha` |
| Angles and geometry | `_Nova_AngleNorm` (0..359) `_Nova_Angle` `_Nova_AngleDiff` (shortest signed turn) `_Nova_AngleFromVec` `_Nova_VecFromAngle` |
| Screenshots | `_Nova_Capture` `_Nova_CaptureSize` (PNG written by the engine, checkable pixel by pixel) |

The full reference, generated from the sources:
[docs/api.md](docs/api.md) — 139 functions and the 10 error codes.

Sound is split over two Windows services, and nothing else: a `.wav` goes to
`dsound.dll`, which owns volume, pitch and pan; music and anything DirectSound
refuses goes to MCI. No dll ships with Nova, and a machine with no sound device
still plays its sounds — it only loses pitch and pan, which answer
`$NOVA_ERR_UNSUPPORTED`.

## The three shipped examples

- **`examples/01_hello.au3`** — a bouncing ball, a square driven by the keyboard,
  some text, all at 60 fps. Arrows or WASD, Space, C, Escape.
- **`examples/02_plateforme.au3`** — a complete game: 3 levels written as text,
  tiles, coins, spikes, particles, sounds, a camera following the player, title
  screen, HUD, game-over and victory, on keyboard **and** gamepad.
- **`examples/03_catch.au3`** — the game that [docs/course.md](docs/course.md)
  teaches you to build, step by step: a character that walks a four-frame strip,
  fruit that falls from a table, a catch that scores, three lives, three screens,
  and a self-test that captures its own frame and compares it to
  `tests/03_catch.txt`.

## Verify it yourself

Every example and every test accepts `/check`: it plays alone, stops, and exits
with a return code (0 = passed). The suite runs all of it at once:

```
python tools/nova_suite.py --rapport
```

It chains fourteen steps: compiling every source (`Au3Check`), AutoIt file hygiene
(ASCII + CRLF), the COM call arity lock, the writing-template gate (every function
carries a `#FUNCTION#` header, `Author : Numeric1`, comments in English), the
**course lock** (the PDF rebuilds byte for byte, its listing is `03_catch.au3`
line for line, and every complete program in the course compiles and survives
three seconds under the interpreter), the six scripts in `/check`, then three
**image locks**: the reference scene (69 assertions), level 1 of the platformer
(35) and the catch game (23), compared pixel by pixel against coordinates computed
by hand. Two runs produce the same file to the bit — that is what makes it
possible to treat an image as a test.

Full output from the development machine:

```
ok   au3check (10 fichiers)       tout compile
ok   hygiene au3 (11 fichiers)    propre
ok   verrou d'arite               verrou d'arite : 59 appels conformes, 0 non conformes, 1 non verificables
ok   gabarit au3                  gabarit : 0 problemes
ok   pdf du cours                 pdf du cours : 23 pages, 71577 octets, 5 programmes verifies, 0 torts
ok   test 01_reference            code=0 ok taille_png=6258
ok   test 02_lifecycle            code=0 verifs=213 echecs=0
ok   test 01_hello                code=0 images=229 ips=61 capture=1
ok   test 02_plateforme           code=0 ok
ok   test 03_catch                code=0 images=301 pas=310 ips=59.8 score=17 vies=3 etat=1 capture=1
ok   test 02_route                code=0 ok apogee=138 pas_max=96 sauts=[7,7,1,1,1] temoin_negatif=ne_saute_pas
ok   image reference              verrou d'image : 69 assertions conformes, 0 non conformes
ok   image plateforme             verrou d'image : 35 assertions conformes, 0 non conformes
ok   image catch                  verrou d'image : 23 assertions conformes, 0 non conformes
suite : 14 etapes, 0 echecs
```

## Troubleshooting

| Symptom | Cause and way out |
| --- | --- |
| `Impossible d'initialiser le moteur` with `_Nova_LastError()` naming `d3d11.dll` | graphics driver refused: call `_Nova_Create(..., 1)` again to force WARP |
| A function returns `0` with `@error = 2` | `_Nova_Create` was never called, or failed |
| `@error = 7` (`$NOVA_ERR_STATE`) | drawing outside `Draw()`, or `_Nova_Capture` called during a frame: the capture belongs in `Update()` |
| Nothing happens on double-click | the file association launches an incompatible AutoIt version; run a supported 3.3.16.x interpreter |
| Script loops under Git Bash with `/check` ignored | MSYS rewrites `/check` as a path: write `//check`, or set `MSYS_NO_PATHCONV=1` |
| Black screen with `02_plateforme.au3` | the game's PNG and WAV live in `examples/assets/`: moving the script without that folder leaves it mute |

## Limits, stated plainly

- **Both bitnesses are measured**: `python tools/nova_suite.py` is green on the 32-bit
  interpreter and green on `AutoIt3_x64.exe`, and the captures of the two runs are
  pixel-for-pixel identical. What differs between them is the interpreter you ship with,
  not the engine - but a 32-bit build and a 64-bit build are two builds, so run the suite
  with the interpreter you actually deliver.
- **Gamepads read through the Multi-Media API**: `joyGetPosEx` sees DirectInput
  devices and many USB pads, but a pad registered as XInput-only can stay
  invisible. `_Nova_PadPresent(0)` then returns `0`, the axes rest at centre, and
  the game must stay playable on the keyboard. The development machine declares no
  gamepad (`manette=0` in the demo bilan), and the level is finished on keys.
- **No shader, no 3D**: `ID2D1DCRenderTarget` is a GDI target, the pipeline stops
  at the bitmap. Effects come from composition, opacity and particles.
- **One `BeginDraw` at a time**: the capture target is single use, `_Nova_Capture`
  rebuilds its whole software chain on every call: measured between 21 and 33 ms
  for 960x540 on the development machine. A capture is therefore taken at a chosen
  moment (end of level, victory screen), not inside a game frame.
- **Text through DirectWrite**: the fonts are the Windows ones; no bitmap font
  unless a tile sheet does the job (it almost always does).
- **Sound through MCI**: WAV only, no mixing, no channels; on a machine with no
  audio device `_Nova_SoundOpen` returns `0` with `$NOVA_ERR_UNSUPPORTED`, and the
  game must carry on.
- The physics is an AABB aligned to the tile grid: no slopes, no rotation, no
  composite bodies.

## Documentation

- [docs/quick_start.md](docs/quick_start.md) — the guided start: the first
  program, the frame loop, input, images, tiles, a playable level.
- [docs/api.md](docs/api.md) — the 122 functions, signatures and descriptions,
  regenerated from the sources with `python tools/nova_api_doc.py --out docs/api.md`.
- [docs/course.md](docs/course.md) and
  [docs/Nova-course.pdf](docs/Nova-course.pdf) — the beginner course: nine steps,
  each one a program you can run, ending in the complete `examples/03_catch.au3`
  and the pixel spec that proves it. The PDF is generated: rebuild it with
  `python tools/nova_pdf.py`, never edit it.
- [docs/technique.md](docs/technique.md) — the workshop notes (French): what
  Windows really imposes (vtable order, structs passed by value or by address,
  HRESULT, window classes, PNG), and every trap that cost a day.
- [MANIFEST.md](MANIFEST.md) — required files, optional folders, and how to
  rebuild the three delivery archives.
