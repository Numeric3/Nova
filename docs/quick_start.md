# Nova Quick Start

Build a small playable game, learn the frame loop, then turn a text map into a
world with collision. Nova draws with Direct2D, presents through DXGI and uses
DirectWrite for text.

Follow the steps in order: run, move, build a level, verify. Save the first
program as `first_game.au3` beside `Nova.au3` and run it with the AutoIt
interpreter you plan to ship.

---

## 1. What you need

| Requirement | Check | Note |
| --- | --- | --- |
| AutoIt 3.3.16.1, 32-bit | `AutoIt3.exe` exists | reference runtime, the engine is developed and measured here |
| AutoIt 3.3.16.1, 64-bit | `AutoIt3_x64.exe` exists | also validated: same suite, same verdict, captures pixel-for-pixel identical to the 32-bit ones |
| Windows 10 or 11 with the desktop composition / D3D11 present | the window appears | `DirectX Control Panel` is not needed, `d3d11.dll` ships with Windows |
| Nova package | `Nova.au3` next to your script | that is the whole install: no build step, no dependency |

If `_Nova_Create()` fails, it returns `0`; read `_Nova_LastError()` immediately
to see the cause.

## 2. First playable game

```autoit
#include "Nova.au3"

Global $g_X = 200, $g_Y = 60, $g_VY = 0

Func Update($fDT)
    Local $fDirection = 0
    If _Nova_Key($NOVA_VK_LEFT) Then $fDirection -= 1
    If _Nova_Key($NOVA_VK_RIGHT) Then $fDirection += 1
    $g_X = _Nova_Clamp($g_X + $fDirection * 320 * $fDT, 0, 928)

    If _Nova_KeyHit($NOVA_VK_SPACE) And $g_Y >= 400 Then $g_VY = -720
    $g_VY += 1800 * $fDT
    $g_Y += $g_VY * $fDT
    If $g_Y > 400 Then
        $g_Y = 400
        $g_VY = 0
    EndIf
    If _Nova_KeyHit($NOVA_VK_ESCAPE) Then _Nova_Quit()
EndFunc

Func Draw()
    _Nova_ClearColor(_Nova_RGB(22, 43, 61))
    _Nova_FillRect(0, 432, 960, 108, _Nova_RGB(55, 96, 76))
    _Nova_FillRect($g_X, $g_Y, 32, 32, _Nova_RGB(235, 111, 79))
    _Nova_TextUI("Nova  |  " & Int(_Nova_FPS()) & " FPS", 16, 16)
EndFunc

If Not _Nova_Create("My game", 960, 540) Then
    Exit MsgBox(48, "Nova", _Nova_LastError())
EndIf
_Nova_Run("Update", "Draw")   ; blocks until the window closes
_Nova_Destroy()
```

The loop is `input -> Update($fDT) -> Draw() -> next step`. Three rules explain
the whole API:

1. **`$fDT` is the time step.** Never write a fixed `+= 4`; write `+= speed * $fDT`.
   Then the game runs identically at 30, 60 or 144 fps.
2. **`Draw()` is a frame.** Anything that paints must be inside it, between the
   engine's `BeginDraw` and `EndDraw`; outside, a draw call returns `0` with
   `@error = $NOVA_ERR_STATE` instead of corrupting a frame.
3. **`_Nova_Destroy()` is not optional** in a script that keeps running (a loop,
   a server). It releases every COM object in the reverse order of creation.

## 3. The four verbs of a Nova program

| You call | When | It gives you |
| --- | --- | --- |
| `_Nova_Create($sTitle, $iW, $iH)` | once, first | window + graphics chain |
| `_Nova_Run("Update", "Draw")` | once | the loop: fixed-rate logic, one draw per frame |
| `_Nova_Quit()` | from either callback | the loop stops, `_Nova_Run` returns |
| `_Nova_Destroy()` | last | everything released |

## 4. Getting something on screen

```autoit
; colours are 0xAARRGGBB integers
$rouge = _Nova_RGB(255, 60, 60)
$voile = _Nova_RGBA(0, 0, 0, 150)          ; 59 % opaque black

; world space moves with the camera, UI space does not
_Nova_FillRect($px, $py, 32, 32, $rouge)   ; _Nova_FillRect / DrawRect / FillCircle
_Nova_DrawLine(0, 0, 960, 540, $voile, 2)  ;                         DrawEllipse / DrawLine
_Nova_Text("hello", $px, $py - 22, _Nova_RGB(255, 255, 255), 18)
_Nova_TextUI("score 12", 12, 12)           ; stays put when the camera moves
_Nova_RectUI(8, 8, 200, 30, $voile)

_Nova_Camera($px - 480, $py - 270)         ; centres the view on the player
```

Loading a picture gives a handle, from 1 up (`0` means failure, everywhere in
this engine):

```autoit
$hPerso = _Nova_LoadImage(@ScriptDir & "\assets\player.png")
If $hPerso = 0 Then Exit MsgBox(48, "Nova", _Nova_LastError())

Func Draw()
    _Nova_Image($hPerso, $x, $y)                                  ; native size
    _Nova_Image($hPerso, $x, $y, 1.0, $faceGauche, 0)              ; mirrored, no second bitmap
    _Nova_Image($hPerso, $x, $y, 1.0, 0, 0, 30)                    ; turned 30 degrees clockwise about its centre
    _Nova_ImagePart($hPerso, 0, 0, 32, 32, $x, $y)                 ; one frame of a sheet
    _Nova_ImagePart($hPerso, _Nova_AnimFrame(_Nova_Time(), 4, 8) * 32, 0, 32, 32, $x, $y)
EndFunc
```

## 5. A level, a body, a jump

The level is *text*: one character per tile. Keep every row the same length;
this 20-column map uses spaces for empty cells, `H` for solid grass and `B` for
a solid brick.

```autoit
Global $sNiveau = "                    " & @LF & _
                  "          BBBB      " & @LF & _
                  "                    " & @LF & _
                  "HHHHHHHHHHHHHHHHHHHH"

$hTuiles = _Nova_LoadImage(@ScriptDir & "\examples\assets\tiles.png")
If $hTuiles = 0 Then Exit MsgBox(16, "Nova", _Nova_LastError())
$iMap = _Nova_TileCreate($sNiveau, $hTuiles, 32, 8)   ; 32 px tiles, 8 per sheet row
_Nova_TileDefine($iMap, " ", -1, 0)                   ; empty, paints nothing
_Nova_TileDefine($iMap, "H", 1, 1)                    ; grass, solid
_Nova_TileDefine($iMap, "B", 3, 1)                    ; brick, solid

Global $b = _Nova_BodyCreate(64, 66, 24, 30)
Global Const $fGravity = 1800

Func Update($fDT)
    Local $dx = 0
    If _Nova_Key($NOVA_VK_LEFT) Then $dx = -1
    If _Nova_Key($NOVA_VK_RIGHT) Then $dx = 1
    _Nova_BodyMove($iMap, $b, $dx * 240 * $fDT, 0)     ; horizontal, resolved per 2 px
    If _Nova_KeyHit($NOVA_VK_SPACE) And $b[$NOVA_BODY_GROUND] Then $b[$NOVA_BODY_VY] = -720
    _Nova_BodyStep($iMap, $b, $fDT, $fGravity, 900)   ; gravity + move + ground snap
    _Nova_CameraFollow($b[$NOVA_BODY_X], $b[$NOVA_BODY_Y], 24, 30, 0.15, $iMap)
EndFunc

Func Draw()
    _Nova_TileDraw($iMap)                              ; only the visible tiles
    _Nova_FillRect($b[$NOVA_BODY_X], $b[$NOVA_BODY_Y], 24, 30, _Nova_RGB(250, 200, 60))
EndFunc
```

A body is a plain 8-slot array (`$NOVA_BODY_X`, `$NOVA_BODY_Y`, `$NOVA_BODY_W`,
`$NOVA_BODY_H`, `$NOVA_BODY_VX`, `$NOVA_BODY_VY`, `$NOVA_BODY_GROUND`,
`$NOVA_BODY_HIT`), so you can inspect and test each value.

> **Jump heights are measured, not computed.** `_Nova_BodyStep` integrates in
> discrete steps and snaps to the pixel, so a jump launched at −720 px/s with
> 1800 px/s² gains about 138 px, not the 144 px of `V²/2G`. Two rows of 32 px is
> the tallest climb a level should ask for. `examples/02_plateforme.au3 /route`
> shows how to prove a level is completable before a human plays it.

## 6. Making it feel like a game

```autoit
; input, keyboard and pad alike
If _Nova_KeyHit($NOVA_VK_C) Then ...        ; pressed this step
If _Nova_KeyUp($NOVA_VK_C) Then ...          ; released this step
_Nova_PadEnable(1) ; _Nova_PadPoll() at the top of Update
If _Nova_PadDown(0, 1) Then ...              ; button 1..32
$axe = _Nova_PadAxis(0, 0)                   ; -1..1

; particles: world space, they follow the camera, they fade with their life
_Nova_ParticleEmit($x + 12, $y + 15, 12, _Nova_RGB(255, 180, 40), 160, 0.5, 4, 600)
; in Update:  _Nova_ParticleUpdate($fDT)
; in Draw:    _Nova_ParticleDraw()

; deterministic random - one seed and a run can be reproduced
_Nova_Seed(20261104)

; sound: a .wav is played by dsound.dll (volume, pitch, pan), music by MCI.
; Both are shipped with Windows - Nova adds no dll.
$alias = _Nova_SoundOpen(@ScriptDir & "\assets\saut.wav")
_Nova_SoundPlay($alias, 900)                 ; 0..1000
_Nova_MusicPlay(@ScriptDir & "\assets\theme.mp3", 1)
_Nova_SoundPan($alias, -60)                  ; -100 left .. +100 right
_Nova_SoundPitch($alias, 1.5)                ; 1.0 = the file rate, 1.5 = a fifth up
; Anything DirectSound refuses falls back to MCI on its own: the game never loses
; the sound, only the pitch and the pan, which answer $NOVA_ERR_UNSUPPORTED.

; animation with its own duration per frame instead of one fixed rate
$a = _Nova_AnimCreate()                      ; ids start at 1, 0 stays the failure code
_Nova_AnimAdd($a, 0.12)                      ; frame 0
_Nova_AnimAdd($a, 0.12)                      ; frame 1
_Nova_AnimAdd($a, 0.12)                      ; frame 2
_Nova_AnimAdd($a, 0.24)                      ; frame 3, held twice as long
$fCycle = _Nova_AnimDuration($a)             ; 0.6 s
$iFrame = _Nova_AnimFrameAt($a, _Nova_Time()) ; wraps around the cycle, forever

; turning towards something, by the shortest way round
$fTurn = _Nova_AngleDiff($b[$NOVA_BODY_ANGLE], _Nova_Angle($b[$NOVA_BODY_X], $b[$NOVA_BODY_Y], 300, 40))
$b[$NOVA_BODY_AV] = _Nova_Clamp($b[$NOVA_BODY_AV] + $fTurn * 8 * $fDT, -360, 360)
; and the body slows itself down: _AINERTIA pulls _AV back to 0, _FRICTION pulls
; $b[$NOVA_BODY_VX] back to 0, _AVMAX caps the spin. All of them are 0 by default.

; scenes: a menu over the game is a name push on a stack of Up_/Dr_ functions
Func Up_menu($fDT)
    If _Nova_KeyHit($NOVA_VK_RETURN) Then _Nova_ScenePop()
EndFunc
Func Dr_menu()
    _Nova_TextUI("PRESS ENTER", 200, 200)
EndFunc
_Nova_ScenePush("menu")
; then run _Nova_Run("_Nova_SceneUpdate", "_Nova_SceneDraw")

; saves are a flat key/value table, written when you ask
_Nova_SaveSet("meilleure_score", "4820")
_Nova_SaveWrite(@ScriptDir & "\sauvegarde.json")

; the free slot of a body: any value, yours, no side table
$b[$NOVA_BODY_DATA] = "princesse"
If _Nova_BodyData($b) = "princesse" Then ...   ; _Nova_BodyData($b, "roi") writes it

; the debug overlay paints the bodies you hand it, and nothing at all by default
_Nova_DebugSet($NOVA_DEBUG_BOX + $NOVA_DEBUG_VEL)  ; returns the flags now in force
Func Dr_game()
    ; ...world...
    _Nova_DebugBody($b)      ; outline, velocity arrow, centre, facing mark
EndFunc
_Nova_DebugSet(0)            ; shipped: the game draws nothing extra
```

`_Nova_BodyCreate` returns 17 named slots. The nine that arrived after the first
release (`_ANGLE`, `_AV`, `_AACC`, `_AINERTIA`, `_AVMAX`, `_FRICTION`, `_AX`,
`_AY`, `_DATA`) are filled with 0, and 0 switches each of them off, so an existing
game keeps its exact feel - and its exact pixels.

## 7. Verify your game

The engine can hand you the exact pixels it computed - not a screenshot of the
desktop. Call `_Nova_Capture()` from `Update()`, never from `Draw()`:

```autoit
Func Update($fDT)
    ...
    If _Nova_KeyHit($NOVA_VK_F12) Then _Nova_Capture(@ScriptDir & "\test.png")
EndFunc
```

`tests/01_reference.au3` and `tests/01_reference.txt` show the pattern: draw a
deterministic scene, capture it, then assert colours and pixel counts with
`python tools/nova_png_check.py <png> <spec>`.

To verify the whole engine on your machine:

```
python tools/nova_suite.py --rapport
```

The suite checks syntax, source hygiene, COM-call arity, sample games and image
output. Its exit code is the number of failed checks; `0` means they all passed.
Pass a custom interpreter with
`--autoit` or the `NOVA_AUTOIT` environment variable.

Verified here: `python tools/nova_suite.py` gives 14 steps, 0 failures on the
32-bit interpreter and the same on the 64-bit one
(`--autoit C:\...\AutoIt3_x64.exe`), and the two runs write the same pixels. To
run one example without the full suite, pass `/check` to `examples/01_hello.au3`,
`examples/02_plateforme.au3` or `examples/03_catch.au3`. The platformer also
accepts `/route` to verify its jump path.

## 8. When it does not work

| Symptom | Cause | Fix |
| --- | --- | --- |
| `_Nova_Create` returns 0 | missing DLL, no D3D11 | read `_Nova_LastError()`; `_Nova_Create("t", 320, 240, 1)` forces the CPU rasteriser |
| Draw calls return 0, `@error = 7` | painting outside the draw phase | move the call into `Draw()`, or guard with `_Nova_IsRunning()` |
| Window is black | nothing drawn yet, or vsync stall | confirm `Draw()` is named correctly in `_Nova_Run` |
| Keys do nothing | window not focused | `_Nova_Key` reads the state of *our* window |
| Script dies with no message | incompatible AutoIt build or invalid native call | run the current suite with the same interpreter architecture and inspect `_Nova_LastError()` |
| Capture differs from screen | capture was called inside `Draw()` | call it from `Update()` or after `_Nova_Run()` |

## 9. Where to read next

- `docs/api.md` — all 139 public functions, generated from the source headers.
- `examples/01_hello.au3` — the twenty-line program, complete and commented.
- `examples/02_plateforme.au3` — a game with lives, coins, three scenes, sound,
  and the `/check` and `/route` verification modes.
- `examples/03_catch.au3` — the game of the beginner course, and the shortest
  complete program here that tests itself.
- `docs/course.md` and `docs/Nova-course.pdf` — the course: nine steps, each a
  runnable program, from an empty window to the catch game above.
- `docs/technique.md` (French) — the ABI measurements behind every rule: arity of
  COM calls, colours by address, why WIC encoders are not used.
