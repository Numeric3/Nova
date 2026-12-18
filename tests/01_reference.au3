; #INDEX# =======================================================================================================================
; Title .........: Nova - reference scene
; AutoIt Version : 3.3.16.1
; Language ......: English
; Description ...: Draws one deterministic scene, captures it and lets tools/nova_png_check.py
;                  confront the PNG with tests/01_reference.txt. The scene must never depend on
;                  wall clock, keyboard or random order, or the lock becomes a coin toss.
; Author(s) .....: Numeric1
; Copyright .....: (C) 2026 Numeric1
; License .......: MIT - see the LICENSE file at the package root
; ===============================================================================================================================
#include "../Nova.au3"


; #CURRENT# =====================================================================================================================
;Scene
; ===============================================================================================================================

; #INTERNAL# ====================================================================================================================
;__Bilan
;__R
; ===============================================================================================================================
Global Const $g_iW = 400, $g_iH = 300
Global $g_hTex = 0
Global $g_aRet[20]

; #FUNCTION# ====================================================================================================================
; Name...........: __R
; Description ...: Records one assertion result and keeps the worst outcome.
; Syntax.........: __R($i, $v)
; Parameters ....: $i - slot number
;                  $v - 1 when the check passed
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __R($i, $v)
	$g_aRet[$i] = $v
EndFunc   ;==>__R

; #FUNCTION# ====================================================================================================================
; Name...........: Scene
; Description ...: Paints the reference frame: sky, ground, shapes, text and one sprite.
; Syntax.........: Scene()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_Capture
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func Scene()
	_Nova_ClearColor(_Nova_RGB(16, 24, 32))

	; --- row A (y 9..41) : rectangles and sprites ----------------------------
	__R(1, _Nova_FillRect(10, 10, 50, 30, _Nova_RGB(240, 120, 40)))
	__R(2, _Nova_DrawRect(70, 10, 50, 30, _Nova_RGB(255, 255, 0), 2.0))
	__R(3, _Nova_Image($g_hTex, 150, 10))
	__R(4, _Nova_ImageScaled($g_hTex, 170, 10, 32, 16))
	__R(5, _Nova_ImagePart($g_hTex, 0, 0, 4, 4, 210, 10))
	__R(6, _Nova_Image($g_hTex, 230, 10, 1.0, 1, 0))
	__R(14, _Nova_Image($g_hTex, 250, 10, 1.0, 0, 0, 90))
	__R(16, _Nova_Image($g_hTex, 310, 10, 1.0, 1, 0, 90))
	__R(17, _Nova_ImagePart($g_hTex, 2, 2, 4, 4, 330, 10, 8, 8, 1.0, 0, 0, 90))

	; --- row B (y 58..102) : curved primitives --------------------------------
	__R(7, _Nova_FillCircle(60, 80, 20, _Nova_RGB(80, 200, 255)))
	__R(8, _Nova_DrawEllipse(150, 80, 30, 20, _Nova_RGB(0, 255, 0), 3.0))
	__R(9, _Nova_DrawLine(220, 80, 380, 80, _Nova_RGB(255, 0, 255), 4.0))

	; --- row C : the camera offsets world space by (-20, -20) ----------------
	; the world rect (100,100) lands on screen at (120,120) : pixel 110,110
	; must stay background, which proves SetTransform really was applied.
	_Nova_Camera(-20, -20)
	__R(10, _Nova_FillRect(100, 100, 40, 40, _Nova_RGB(200, 100, 50)))
	__R(15, _Nova_Image($g_hTex, 270, 110, 1.0, 0, 0, 90))
	_Nova_Camera(0, 0)

	; --- row D : text in world space, shifted by 100 pixels by the camera -----
	_Nova_Camera(-100, 0)
	__R(11, _Nova_Text("monde", 10, 250, _Nova_RGB(255, 128, 0), 20))
	_Nova_Camera(0, 0)

	; --- row E (x 346..374, y 189..215) : the debug overlay on one body --------
	; every mark is a straight arrow of a known length, so the pixel counts of
	; tests/01_reference.txt come from the geometry below, not from a guess.
	Local $b = _Nova_BodyCreate(350, 190, 20, 20)
	$b[$NOVA_BODY_VX] = 100 ; 10 px to the right, the arrow is 1 px per 10 px/s
	$b[$NOVA_BODY_AX] = -50 ; 5 px straight left
	$b[$NOVA_BODY_ANGLE] = 90 ; the facing mark points at 14 px below the centre
	__R(18, _Nova_DebugSet($NOVA_DEBUG_ALL) = $NOVA_DEBUG_ALL)
	__R(19, _Nova_DebugBody($b))
	_Nova_DebugSet($NOVA_DEBUG_BOX)

	; --- interface strip : the HUD ignores the camera -------------------------
	__R(12, _Nova_RectUI(0, 276, $g_iW, 24, _Nova_RGBA(0, 0, 0, 200)))
	__R(13, _Nova_TextUI("NOVA REFERENCE", 110, 278, _Nova_RGB(255, 255, 255), 16))
EndFunc   ;==>Scene

; #FUNCTION# ====================================================================================================================
; Name...........: __Bilan
; Description ...: Writes the summary file and exits with the failure count.
; Syntax.........: __Bilan($sErreur)
; Parameters ....: $sErreur - reason when a step aborted
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Bilan($sErreur)
	Local $h = FileOpen(@ScriptDir & "\_reference_out.txt", 2 + 8)
	FileWriteLine($h, $sErreur)
	Local $i
	For $i = 1 To 19
		FileWriteLine($h, "primitive " & $i & " = " & $g_aRet[$i])
	Next
	FileClose($h)
EndFunc   ;==>__Bilan

If Not _Nova_Create("Nova reference", $g_iW, $g_iH, 0) Then
	__Bilan("create KO : " & _Nova_LastError())
	Exit 2
EndIf

$g_hTex = _Nova_LoadImage(@ScriptDir & "\data\tex4.png")
If $g_hTex = 0 Then
	__Bilan("texture KO : " & _Nova_LastError())
	_Nova_Destroy()
	Exit 3
EndIf
If _Nova_ImageWidth($g_hTex) <> 8 Or _Nova_ImageHeight($g_hTex) <> 8 Then
	__Bilan("texture mal lue : " & _Nova_ImageWidth($g_hTex) & "x" & _Nova_ImageHeight($g_hTex))
	_Nova_Destroy()
	Exit 4
EndIf

Local $iCap = _Nova_Capture(@ScriptDir & "\_reference.png", "Scene")
Local $iTaille = FileGetSize(@ScriptDir & "\_reference.png")
_Nova_Destroy()

If Not $iCap Then
	__Bilan("capture KO : " & _Nova_LastError())
	Exit 5
EndIf
Global $i
For $i = 1 To 19
	If $g_aRet[$i] <> 1 Then
		__Bilan("primitive " & $i & " n'a pas rendu")
		Exit 6
	EndIf
Next
__Bilan("ok taille_png=" & $iTaille)
Exit 0
