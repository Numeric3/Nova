; #INDEX# =======================================================================================================================
; Title .........: Nova - scene counter example
; AutoIt Version : 3.3.16.1
; Language ......: English
; Description ...: Smallest useful program: one window, a bouncing box,
;                  keyboard steering and an on-screen counter. Run it with /check to
;                  capture a PNG and assert 60 images per second.
; Author(s) .....: Numeric1
; Copyright .....: (C) 2026 Numeric1
; License .......: MIT - see the LICENSE file at the package root
; ===============================================================================================================================
#include "../Nova.au3"


; #CURRENT# =====================================================================================================================
;Draw
;Update
; ===============================================================================================================================
Global $g_X = 200, $g_Y = 200
Global $g_BX = 120, $g_BY = 80, $g_BVy = 0
Global $g_Fond = 0x101820
Global $g_Check = 0, $g_Limite = 0, $g_CaptureFaite = -1 ; -1 = capture pas encore tentee

; #FUNCTION# ====================================================================================================================
; Name...........: Update
; Description ...: Moves the box and the paddle from the keyboard; $fDT makes the motion frame-rate independent.
; Syntax.........: Update($fDT)
; Parameters ....: $fDT - seconds elapsed since the last logic step
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func Update($fDT)
	; square movement : 320 pixels per second, independent of the framerate
	Local $fV = 320 * $fDT
	If _Nova_Key($NOVA_VK_LEFT) Or _Nova_Key(0x41) Then $g_X -= $fV ; A
	If _Nova_Key($NOVA_VK_RIGHT) Or _Nova_Key(0x44) Then $g_X += $fV ; D
	If _Nova_Key($NOVA_VK_UP) Or _Nova_Key(0x57) Then $g_Y -= $fV ; W
	If _Nova_Key($NOVA_VK_DOWN) Or _Nova_Key(0x53) Then $g_Y += $fV ; S
	$g_X = _Nova_Clamp($g_X, 0, _Nova_Width() - 64)
	$g_Y = _Nova_Clamp($g_Y, 0, _Nova_Height() - 64)

	; ball : gravity + bounce on the floor
	$g_BVy += 1400 * $fDT
	$g_BY += $g_BVy * $fDT
	If $g_BY > _Nova_Height() - 24 Then
		$g_BY = _Nova_Height() - 24
		$g_BVy = -$g_BVy * 0.82
	EndIf
	If _Nova_KeyHit($NOVA_VK_SPACE) Then $g_BVy = -520

	If _Nova_KeyHit($NOVA_VK_ESCAPE) Then _Nova_Quit()
	If _Nova_KeyHit(0x43) Then $g_Fond = _Nova_RGB(Random(0, 255, 1), Random(0, 255, 1), Random(0, 255, 1))

	; in check mode the capture is taken INSIDE the logic : _Nova_Capture
	; replays the scene on its own target, a call inside draw() would be wrong
	If $g_Check And $g_CaptureFaite < 0 And _Nova_Time() >= $g_Limite Then
		$g_CaptureFaite = _Nova_Capture(@ScriptDir & "\_hello_capture.png")
		_Nova_Quit()
	EndIf
EndFunc   ;==>Update

; #FUNCTION# ====================================================================================================================
; Name...........: Draw
; Description ...: Paints background, box, paddle and the interface text, once per frame.
; Syntax.........: Draw()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func Draw()
	_Nova_ClearColor($g_Fond)

	; background stripes, in world coordinates
	Local $i
	For $i = 0 To 12
		_Nova_FillRect($i * 90 - 40, 0, 40, _Nova_Height(), _Nova_RGB(24, 34 + $i * 6, 54))
	Next

	_Nova_FillRect($g_X, $g_Y, 64, 64, _Nova_RGB(240, 120, 40))
	_Nova_DrawRect($g_X - 3, $g_Y - 3, 70, 70, _Nova_RGB(255, 220, 160), 2.0)
	_Nova_FillCircle($g_BX, $g_BY, 18, _Nova_RGB(80, 200, 255))
	_Nova_DrawLine(0, _Nova_Height() - 24, _Nova_Width(), _Nova_Height() - 24, _Nova_RGB(90, 110, 130), 2.0)

	; user interface : ignores the camera
	_Nova_RectUI(8, 8, 260, 30, _Nova_RGBA(0, 0, 0, 150))
	_Nova_TextUI("Nova " & _Nova_Version() & "  -  " & Int(_Nova_FPS()) & " IPS", 16, 14, _Nova_RGB(255, 255, 255), 16)
	_Nova_TextUI("fleches/WASD  espace  C  echap", 16, 46, _Nova_RGB(180, 200, 220), 13)
EndFunc   ;==>Draw

$g_Check = ($CmdLine[0] > 0 And ($CmdLine[1] = "/check" Or $CmdLine[1] = "//check")) ? 1 : 0
If $g_Check Then _Nova_SetLog(@ScriptDir & "\_hello_log.txt", 2)

If Not _Nova_Create("Nova - hello", 900, 520, 0) Then
	MsgBox(16, "Nova", "Impossible d'initialiser le moteur :" & @LF & _Nova_LastError())
	Exit 2
EndIf

$g_Limite = ($g_Check ? 4 : 0)

_Nova_Run("Update", "Draw", 60)

Local $iFrames = _Nova_FrameCount()
If $g_Check Then
	; bilan = one line of key=value for tools/nova_suite.py
	Local $fFps = Round(_Nova_FPS(), 1)
	Local $h = FileOpen(@ScriptDir & "\_hello_out.txt", 2 + 8)
	If $h <> -1 Then
		FileWriteLine($h, "images=" & $iFrames & " ips=" & $fFps & " capture=" & $g_CaptureFaite)
		FileClose($h)
	EndIf
	Local $l = FileOpen(@ScriptDir & "\_hello_log.txt", 1 + 8)
	FileWriteLine($l, "bilan check : " & $iFrames & " images, " & $fFps & " IPS, capture=" & $g_CaptureFaite)
	FileClose($l)
	_Nova_Destroy()
	; vsync pins the loop to 60 images per second: 55 is the floor below which the
	; machine did not keep up. The ceiling is 66, not 61 : a panel advertised at
	; 60 Hz really refreshes at 59.94 or 61.2 Hz, and _Nova_FPS measures those
	; periods, so a healthy loop can honestly print 61.2 (measured on this machine).
	; The gate still has to catch a throttle that is not holding at all, and that
	; shows up far above 66, not between 61 and 66. The rounded number is what gets
	; judged, so the verdict and the bilan can never disagree.
	Exit ($fFps > 55 And $fFps <= 66 And $g_CaptureFaite And $iFrames > 60) ? 0 : 1
EndIf

_Nova_Destroy()
