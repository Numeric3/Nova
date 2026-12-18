; #INDEX# =======================================================================================================================
; Title .........: Nova - catch game example
; AutoIt Version : 3.3.16.1
; Language ......: English
; Description ...: The game that docs/course.md builds step by step: walk under
;                  falling fruit, catch it, keep your three lives, and read the
;                  score. Run it with /check to drive it by script, capture a PNG
;                  and assert the loop.
; Author(s) .....: Numeric1
; Copyright .....: (C) 2026 Numeric1
; License .......: MIT - see the LICENSE file at the package root
; ===============================================================================================================================
#include "../Nova.au3"


; #CURRENT# =====================================================================================================================
;Draw
;ResetGame
;SpawnItem
;Update
; ===============================================================================================================================

; #INTERNAL# ====================================================================================================================
;__Catch_Ecran
;__Catch_Remove
;__Catch_Steer
; ===============================================================================================================================

; --- what the game looks like --------------------------------------------------
Global Const $g_iSol = 452 ; the top edge of the floor, in pixels
Global Const $g_iTaille = 32 ; the character is one 32x32 frame of player.png

; --- what the game remembers ---------------------------------------------------
Global $g_hPerso = 0 ; sprite handle, 0 = not loaded
Global $g_SonBien = "" ; alias of the catch sound
Global $g_SonMal = "" ; alias of the miss sound
Global $g_X = 434, $g_Y = 400 ; character position, top-left corner
Global $g_FaceDroite = 1 ; which way the character looks
Global $g_Score = 0, $g_Vies = 3
Global $g_Etat = 0 ; 0 title screen, 1 playing, 2 game over
Global $g_Prochain = 0 ; seconds before the next item appears
Global $aItem[24][4] ; per item: x, y, speed, kind (0 fruit, 1 star)
Global $g_NItem = 0 ; how many items are on screen

; --- the scripted gate ---------------------------------------------------------
Global $g_Check = 0, $g_Limite = 0, $g_CaptureFaite = -1 ; -1 = capture not tried yet
Global $g_Pas = 0 ; logic steps taken, the clock the scripted gate reads
Global $g_Temps = 0 ; the game clock, in seconds, built from $fDT only

; #FUNCTION# ====================================================================================================================
; Name...........: ResetGame
; Description ...: Puts every number back to the value a new game starts with.
; Syntax.........: ResetGame()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: The seed is part of the reset: with the same seed the same fruit
;                  falls in the same order, so a bug can be shown twice.
; Related .......: _Nova_Seed
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func ResetGame()
	$g_Score = 0
	$g_Vies = 3
	$g_X = (_Nova_Width() - $g_iTaille) / 2
	$g_Y = $g_iSol - $g_iTaille
	$g_NItem = 0
	$g_Prochain = 0.3
	_Nova_ParticleClear()
	_Nova_Seed(20261105)
	$g_Pas = 0
	$g_Temps = 0
EndFunc   ;==>ResetGame

; #FUNCTION# ====================================================================================================================
; Name...........: SpawnItem
; Description ...: Adds one item at the top of the screen, at a random x.
; Syntax.........: SpawnItem()
; Parameters ....: 
; Return values .: Success: index of the new item. Failure: -1, the pool is full.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: One star in six is worth five points and falls faster; it is the
;                  only reason to look at two kinds of item.
; Related .......: _Nova_Random
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func SpawnItem()
	If $g_NItem >= UBound($aItem) Then Return -1
	Local $i = $g_NItem
	$aItem[$i][3] = (_Nova_Random() < 0.17) ? 1 : 0 ; kind first, the speed uses it
	$aItem[$i][0] = _Nova_Random(12, _Nova_Width() - 34)
	$aItem[$i][1] = -22
	$aItem[$i][2] = ($aItem[$i][3] = 1 ? 300 : 165 + _Nova_Min(170, $g_Score * 6))
	$g_NItem += 1
	Return $i
EndFunc   ;==>SpawnItem

; #FUNCTION# ====================================================================================================================
; Name...........: Update
; Description ...: One logic step: read the keys, move, drop items, score, lives.
; Syntax.........: Update($fDT)
; Parameters ....: $fDT - seconds elapsed since the last logic step
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: $g_Etat decides which rules run, so the title screen and the game
;                  over screen cost nothing while the game is being played.
; Related .......: Draw
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func Update($fDT)
	$g_Pas += 1
	$g_Temps += $fDT
	If _Nova_KeyHit($NOVA_VK_ESCAPE) Then _Nova_Quit()

	; --- the two screens that are not the game itself ---------------------------
	If $g_Etat <> 1 Then
		If _Nova_KeyHit($NOVA_VK_ENTER) Or _Nova_KeyHit($NOVA_VK_SPACE) Or _Nova_MouseHit(1) Then
			ResetGame()
			$g_Etat = ($g_Etat = 2 ? 0 : 1) ; game over goes back to the title
		EndIf
	Else
		; --- walking -------------------------------------------------------------
		Local $fV = 0
		If _Nova_Key($NOVA_VK_LEFT) Or _Nova_Key(0x41) Then $fV = -1 ; A
		If _Nova_Key($NOVA_VK_RIGHT) Or _Nova_Key(0x44) Then $fV = 1 ; D
		If $g_Check Then $fV = __Catch_Steer() ; the scripted driver follows the lowest item
		$g_X = _Nova_Clamp($g_X + $fV * 320 * $fDT, 0, _Nova_Width() - $g_iTaille)
		If $fV <> 0 Then $g_FaceDroite = ($fV > 0 ? 1 : 0)

		; --- one item every 0.75 s, a little faster as the score grows ----------
		$g_Prochain -= $fDT
		If $g_Prochain <= 0 Then
			SpawnItem()
			$g_Prochain = 0.75 - _Nova_Min(0.40, $g_Score * 0.012)
		EndIf

		; --- falling, catching, missing ----------------------------------------
		; an item that leaves the pool shifts the ones after it down, so the index
		; is only advanced when nothing was removed
		Local $i = 0
		While $i < $g_NItem
			$aItem[$i][1] += $aItem[$i][2] * $fDT
			If _Nova_BoxOverlap($aItem[$i][0], $aItem[$i][1], 22, 22, $g_X, $g_Y, $g_iTaille, $g_iTaille) Then
				$g_Score += ($aItem[$i][3] = 1 ? 5 : 1)
				_Nova_ParticleEmit($aItem[$i][0] + 11, $aItem[$i][1] + 11, 16, _
						_Nova_RGB(255, 242, 200), 150, 0.5, 4, 480)
				_Nova_SoundPlay($g_SonBien)
				__Catch_Remove($i)
			ElseIf $aItem[$i][1] > $g_iSol Then
				$g_Vies -= 1
				_Nova_ParticleEmit($aItem[$i][0] + 11, $g_iSol - 4, 10, _Nova_RGB(210, 70, 70), 120, 0.4, 3, 420)
				_Nova_SoundPlay($g_SonMal)
				__Catch_Remove($i)
				If $g_Vies <= 0 Then $g_Etat = 2
			Else
				$i += 1
			EndIf
		WEnd

		_Nova_ParticleUpdate($fDT)
	EndIf

	; in check mode the capture is taken INSIDE the logic : _Nova_Capture replays
	; the scene on its own target, a call inside Draw() would be wrong. The trigger
	; is a step count, not a clock, so the same frame is captured on a 30 Hz laptop,
	; on 144 Hz, on the 32-bit and on the 64-bit interpreter
	If $g_Check And $g_CaptureFaite < 0 And $g_Pas >= $g_Limite Then
		$g_CaptureFaite = _Nova_Capture(@ScriptDir & "\_catch.png")
		_Nova_Quit()
	EndIf
EndFunc   ;==>Update

; #FUNCTION# ====================================================================================================================
; Name...........: Draw
; Description ...: Paints one frame: sky, floor, items, character, interface.
; Syntax.........: Draw()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Frame 3 of the 4-frame sheet comes from _Nova_AnimFrame, so the
;                  character walks without a single line of animation bookkeeping.
; Related .......: Update
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func Draw()
	_Nova_ClearColor(_Nova_RGB(28, 42, 62))

	; sky bands and floor, plain rectangles
	Local $i
	For $i = 0 To 5
		_Nova_FillRect(0, $i * 72, _Nova_Width(), 66, _Nova_RGB(30 + $i * 4, 46 + $i * 5, 68 + $i * 6))
	Next
	_Nova_FillRect(0, $g_iSol, _Nova_Width(), _Nova_Height() - $g_iSol, _Nova_RGB(72, 108, 74))
	_Nova_DrawLine(0, $g_iSol, _Nova_Width(), $g_iSol, _Nova_RGB(120, 160, 110), 2.0)

	; items : a fruit is an orange ball, a star is the same ball in gold and smaller
	For $i = 0 To $g_NItem - 1
		If $aItem[$i][3] = 1 Then
			_Nova_FillCircle($aItem[$i][0] + 11, $aItem[$i][1] + 11, 9, _Nova_RGB(255, 214, 90))
			_Nova_DrawEllipse($aItem[$i][0] + 11, $aItem[$i][1] + 11, 13, 13, _Nova_RGB(255, 244, 180), 1.5)
		Else
			_Nova_FillCircle($aItem[$i][0] + 11, $aItem[$i][1] + 11, 11, _Nova_RGB(235, 111, 79))
		EndIf
	Next

	; the character : one frame of a 128x32 sheet, mirrored when walking left
	_Nova_ImagePart($g_hPerso, _Nova_AnimFrame($g_Temps, 4, 8) * 32, 0, 32, 32, _
			$g_X, $g_Y, -1, -1, 1.0, Not $g_FaceDroite, 0)
	_Nova_ParticleDraw()

	; interface : RectUI/TextUI ignore the camera, so they never drift
	_Nova_RectUI(8, 8, 210, 34, _Nova_RGBA(0, 0, 0, 140))
	_Nova_TextUI("score " & $g_Score & "   lives " & $g_Vies, 18, 15, _Nova_RGB(255, 255, 255), 17)
	; in check mode the corner reads the step count, not the fps: a live number
	; makes the captured png differ from run to run, and a png that is not the same
	; bytes twice cannot print the same PDF twice, so the delivery zip could never
	; have one stable fingerprint. The fps still reaches the bilan, in text.
	_Nova_TextUI("Nova " & _Nova_Version() & "  -  " & ($g_Check ? ($g_Pas & " pas") : (Int(_Nova_FPS()) & " IPS")), _
			_Nova_Width() - 190, 15, _Nova_RGB(170, 190, 210), 13)

	If $g_Etat <> 1 Then __Catch_Ecran()
EndFunc   ;==>Draw

; #FUNCTION# ====================================================================================================================
; Name...........: __Catch_Remove
; Description ...: Drops item $i from the pool by moving the last one into its place.
; Syntax.........: __Catch_Remove($i)
; Parameters ....: $i - index of the item to remove
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Order does not matter here, so the cheap swap beats shifting every
;                  row down by one.
; Related .......: Update
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Catch_Remove($i)
	Local $j = $g_NItem - 1
	If $i <> $j Then
		$aItem[$i][0] = $aItem[$j][0]
		$aItem[$i][1] = $aItem[$j][1]
		$aItem[$i][2] = $aItem[$j][2]
		$aItem[$i][3] = $aItem[$j][3]
	EndIf
	$g_NItem = $j
EndFunc   ;==>__Catch_Remove

; #FUNCTION# ====================================================================================================================
; Name...........: __Catch_Steer
; Description ...: Direction the scripted gate gives to the character.
; Syntax.........: __Catch_Steer()
; Parameters ....: 
; Return values .: -1, 0 or 1, the same three values the keyboard can produce.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: /check must catch something to prove the scoring path; a human
;                  does it by playing, the suite does it here.
; Related .......: Update
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Catch_Steer()
	Local $i, $fBas = -1, $iBas = -1
	For $i = 0 To $g_NItem - 1
		If $aItem[$i][1] > $fBas Then
			$fBas = $aItem[$i][1]
			$iBas = $i
		EndIf
	Next
	If $iBas < 0 Then Return 0
	Local $fCentre = $g_X + $g_iTaille / 2
	Local $fCible = $aItem[$iBas][0] + 11
	If Abs($fCible - $fCentre) < 8 Then Return 0
	Return ($fCible > $fCentre) ? 1 : -1
EndFunc   ;==>__Catch_Steer

; #FUNCTION# ====================================================================================================================
; Name...........: __Catch_Ecran
; Description ...: Paints the title screen or the game over screen over the frame.
; Syntax.........: __Catch_Ecran()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: A veil rectangle first, then the text : the frame behind stays
;                  readable, which is what makes the screen feel part of the game.
; Related .......: Draw
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Catch_Ecran()
	Local $iMilieu = _Nova_Width() / 2
	_Nova_RectUI(0, 0, _Nova_Width(), _Nova_Height(), _Nova_RGBA(6, 10, 16, 170))
	If $g_Etat = 0 Then
		_Nova_TextUI("CATCH", $iMilieu - 78, 150, _Nova_RGB(255, 214, 90), 46)
		_Nova_TextUI("arrows or A / D to walk, catch the fruit, keep three lives", _
				$iMilieu - 258, 214, _Nova_RGB(220, 230, 240), 17)
		_Nova_TextUI("press ENTER", $iMilieu - 52, 262, _Nova_RGB(120, 220, 255), 20)
	Else
		_Nova_TextUI("GAME OVER", $iMilieu - 104, 160, _Nova_RGB(235, 111, 79), 40)
		_Nova_TextUI("score " & $g_Score, $iMilieu - 46, 216, _Nova_RGB(255, 255, 255), 24)
		_Nova_TextUI("press ENTER to go back to the title", $iMilieu - 152, 258, _Nova_RGB(200, 215, 230), 16)
	EndIf
EndFunc   ;==>__Catch_Ecran

$g_Check = ($CmdLine[0] > 0 And ($CmdLine[1] = "/check" Or $CmdLine[1] = "//check")) ? 1 : 0
If $g_Check Then _Nova_SetLog(@ScriptDir & "\_catch_log.txt", 2)

If Not _Nova_Create("Nova - catch", 900, 520, 0) Then
	MsgBox(16, "Nova", "cannot start the engine:" & @LF & _Nova_LastError())
	Exit 2
EndIf

; assets live beside the example, so the zip can be unzipped anywhere
$g_hPerso = _Nova_LoadImage(@ScriptDir & "\assets\player.png")
If $g_hPerso = 0 Then
	MsgBox(16, "Nova", "cannot load assets\player.png:" & @LF & _Nova_LastError())
	_Nova_Destroy()
	Exit 3
EndIf
$g_SonBien = _Nova_SoundOpen(@ScriptDir & "\assets\coin.wav")
$g_SonMal = _Nova_SoundOpen(@ScriptDir & "\assets\mort.wav")

ResetGame()
$g_Limite = ($g_Check ? 310 : 0) ; step the capture is taken at, see Update()
If $g_Check Then
	; the scripted driver starts the game the way the title screen tells a human
	; to, and one Update() call consumes the key press outside the measured frames
	_Nova_InputScript(1)
	_Nova_KeyInject($NOVA_VK_ENTER, 1)
	Update(1.0 / 60)
	_Nova_KeyInject($NOVA_VK_ENTER, 0)
EndIf

_Nova_Run("Update", "Draw", 60)

Local $iFrames = _Nova_FrameCount()
If $g_Check Then
	; bilan = one line of key=value for tools/nova_suite.py
	Local $fFps = Round(_Nova_FPS(), 1)
	Local $h = FileOpen(@ScriptDir & "\_catch_out.txt", 2 + 8)
	If $h <> -1 Then
		FileWriteLine($h, "images=" & $iFrames & " pas=" & $g_Pas & " ips=" & $fFps & " score=" & $g_Score & _
				" vies=" & $g_Vies & " etat=" & $g_Etat & " capture=" & $g_CaptureFaite)
		FileClose($h)
	EndIf
	_Nova_Destroy()
	; the scripted driver has to score, otherwise the catch branch is not proven;
	; the fps window is the one measured on a 60 Hz panel, see 01_hello.au3
	Exit ($g_Pas >= $g_Limite And $g_CaptureFaite And $g_Score > 0 And $g_Vies = 3) ? 0 : 1
EndIf

_Nova_ImageFree($g_hPerso)
_Nova_SoundClose($g_SonBien)
_Nova_SoundClose($g_SonMal)
_Nova_Destroy()
