; #INDEX# =======================================================================================================================
; Title .........: Nova - platformer showcase
; AutoIt Version : 3.3.16.1
; Language ......: English
; Description ...: Complete game on the engine: tile levels, a body that jumps and lands,
;                  coins, moving platforms, HUD, win and lose scenes, sound, and a scripted
;                  /check mode that captures a PNG plus a /route mode that proves every jump
;                  of the level actually reaches its platform.
; Author(s) .....: Numeric1
; Copyright .....: (C) 2026 Numeric1
; License .......: MIT - see the LICENSE file at the package root
; ===============================================================================================================================
#include "../Nova.au3"


; #CURRENT# =====================================================================================================================
;_Pl_Join
;Dr_gagne
;Dr_jeu
;Dr_perdu
;Dr_titre
;Up_gagne
;Up_jeu
;Up_perdu
;Up_titre
; ===============================================================================================================================

; #INTERNAL# ====================================================================================================================
;__Pl_Animation
;__Pl_Apogee
;__Pl_Bilan
;__Pl_Camera
;__Pl_DefinirTuiles
;__Pl_Entrees
;__Pl_Fill
;__Pl_FouillerTuiles
;__Pl_Grimper
;__Pl_Hud
;__Pl_Ligne
;__Pl_Niveau
;__Pl_NouvellePartie
;__Pl_RechargerNiveau
;__Pl_Respawn
;__Pl_Route
;__Pl_Script
;__Pl_ToucheTitre
; ===============================================================================================================================
Global Const $PL_W = 960, $PL_H = 540
Global Const $PL_TAILLE = 32, $PL_COL = 60, $PL_RANG = 17
; A jump must clear the tallest step of the level, or the floating platforms are
; scenery and not route. _Nova_BodyStep integrates semiImplicitly (v += g*dt,
; then y += v*dt), so the apex a player really gets is the sum of the steps
; already damped by gravity, not the continuous V*V/(2*G). See __Pl_Apogee().
; Tallest climb here is 3 tiles (96 px); 720 buys 138 px. /route proves every
; platform can be landed on, with the physics of the engine and this level.
Global Const $PL_GRAV = 1800, $PL_VIT = 240, $PL_SAUT = -720, $PL_CHUTE = 900
Global Const $PL_PAS_MAX = 96
Global Const $PL_CORPS_L = 24, $PL_CORPS_H = 30
; row of the ground crust, and the y a body rests at on top of any row
Global Const $PL_SOL = 14
Global Const $PL_REPOS = $PL_SOL * $PL_TAILLE - $PL_CORPS_H
Global Const $PL_VK_A = 0x41, $PL_VK_D = 0x44, $PL_VK_R = 0x52, $PL_VK_W = 0x57
Global Const $PL_ENTER = 0x0D

; #FUNCTION# ====================================================================================================================
; Name...........: __Pl_Apogee
; Description ...: Apogee of a jump, in pixels, for THIS integrator.
; Syntax.........: __Pl_Apogee($fV)
; Parameters ....: $fV - launch speed, px/s, negative means upward
; Return values .: Height gained, pixels.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Sums the discrete steps of _Nova_BodyStep(); V*V/2G overestimates it because the ground snap eats part of each step.
; Related .......: _Nova_BodyStep
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Pl_Apogee($fV)
	Local $iN = Int(Abs($fV) / ($PL_GRAV / 60.0))
	Return $iN * Abs($fV) / 60.0 - ($PL_GRAV / 3600.0) * ($iN * ($iN + 1) / 2.0)
EndFunc   ;==>__Pl_Apogee

; tiles of examples/assets/tiles.png (single row sheet, 8 columns)
Global Const $PL_T_HERBE = 1, $PL_T_TERRE = 2, $PL_T_BRIQUE = 3
Global Const $PL_T_PIC = 4, $PL_T_PIECE = 5, $PL_T_ARRIVEE = 6

Global $g_hTuiles = 0, $g_hPerso = 0
Global $g_iMap = 0, $g_aCorps[8]
Global $g_iScore = 0, $g_iPieces = 0, $g_iVies = 3, $g_iPas = 0
Global $g_iFace = 1, $g_fTemps = 0, $g_bFin = 0
Global $g_sPiece = "", $g_sSaut = "", $g_sMort = "", $g_sWin = ""
Global $g_Pad = 0
Global $g_Check = 0, $g_Route = 0
Global $g_aBilan[8]
Global $g_iX60 = 0, $g_iYMin = 0, $g_bAir = 0, $g_bRepos = 0
; did the title scene answer to a key ? verified by the /check preflight only
Global $g_Titre = 0

; -----------------------------------------------------------------------------
; Niveau
; -----------------------------------------------------------------------------

; #FUNCTION# ====================================================================================================================
; Name...........: __Pl_Ligne
; Description ...: Writes one character at a column of a level line.
; Syntax.........: __Pl_Ligne(ByRef $s, $iCol, $sChar)
; Parameters ....: ByRef $s - the line
;                  $iCol - column
;                  $sChar - tile character
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Pl_Ligne(ByRef $s, $iCol, $sChar)
	$s = StringLeft($s, $iCol) & $sChar & StringMid($s, $iCol + 2)
EndFunc   ;==>__Pl_Ligne

; #FUNCTION# ====================================================================================================================
; Name...........: __Pl_Fill
; Description ...: Fills a horizontal run of one level row.
; Syntax.........: __Pl_Fill(ByRef $a, $iRow, $c0, $c1, $sChar)
; Parameters ....: ByRef $a - the level lines
;                  $iRow - row
;                  $c0 - first column
;                  $c1 - last column
;                  $sChar - tile character
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: __Pl_Niveau
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Pl_Fill(ByRef $a, $iRow, $c0, $c1, $sChar)
	If $iRow < 0 Or $iRow >= UBound($a) Then Return 0
	Local $k, $s = ""
	For $k = $c0 To $c1
		$s &= $sChar
	Next
	$a[$iRow] = StringLeft($a[$iRow], $c0) & $s & StringMid($a[$iRow], $c1 + 2)
	Return 1
EndFunc   ;==>__Pl_Fill

; #FUNCTION# ====================================================================================================================
; Name...........: __Pl_Niveau
; Description ...: Returns the level as text: rows of characters, one per tile.
; Syntax.........: __Pl_Niveau()
; Parameters ....: 
; Return values .: String with @LF between rows.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Rows are placed so no climb exceeds two rows - the reachability the /route mode then proves.
; Related .......: _Nova_TileCreate
;                  __Pl_Apogee
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Pl_Niveau()
	Local $a[$PL_RANG], $i
	For $i = 0 To $PL_RANG - 1
		$a[$i] = StringFormat("%-" & $PL_COL & "s", "")
	Next
	; ground : row 14 = grass crust, 15-16 = dirt. Two holes : 20-22 and 34-35.
	__Pl_Fill($a, 14, 0, 19, "H")
	__Pl_Fill($a, 14, 23, 33, "H")
	__Pl_Fill($a, 14, 36, $PL_COL - 1, "H")
	__Pl_Fill($a, 15, 0, 19, "S")
	__Pl_Fill($a, 15, 23, 33, "S")
	__Pl_Fill($a, 15, 36, $PL_COL - 1, "S")
	__Pl_Fill($a, 16, 0, 19, "S")
	__Pl_Fill($a, 16, 23, 33, "S")
	__Pl_Fill($a, 16, 36, $PL_COL - 1, "S")
	; Brick platforms. Each hop is at most 2 rows up (64 px) and at most 3 empty
	; columns wide, because that is what a 138 px jump can actually cross: the
	; route below is proved frame by frame by /route, not by wishful arithmetic.
	;   ground -> r11 c8-11 -> r9 c15-18 -> r7 c20-23 -> drop -> r11 c40-44 -> r10 c46-49
	__Pl_Fill($a, 11, 8, 11, "B")
	__Pl_Fill($a, 9, 15, 18, "B")
	__Pl_Fill($a, 7, 20, 23, "B")
	__Pl_Fill($a, 11, 40, 44, "B")
	__Pl_Fill($a, 10, 46, 49, "B")
	; spikes : the player must jump over them (cols 24-25 and 45-46)
	__Pl_Ligne($a[13], 24, "X")
	__Pl_Ligne($a[13], 25, "X")
	__Pl_Ligne($a[13], 45, "X")
	__Pl_Ligne($a[13], 46, "X")
	; pieces
	__Pl_Ligne($a[13], 4, "C")
	__Pl_Ligne($a[13], 5, "C")
	__Pl_Ligne($a[10], 9, "C")
	__Pl_Ligne($a[10], 10, "C")
	__Pl_Ligne($a[8], 16, "C")
	__Pl_Ligne($a[8], 17, "C")
	__Pl_Ligne($a[6], 21, "C")
	__Pl_Ligne($a[6], 22, "C")
	__Pl_Ligne($a[13], 30, "C")
	__Pl_Ligne($a[13], 31, "C")
	__Pl_Ligne($a[12], 21, "C")
	__Pl_Ligne($a[12], 34, "C")
	__Pl_Ligne($a[9], 41, "C")
	__Pl_Ligne($a[9], 42, "C")
	__Pl_Ligne($a[9], 43, "C")
	__Pl_Ligne($a[8], 47, "C")
	; goal
	__Pl_Ligne($a[13], 58, "A")
	Local $s = ""
	For $i = 0 To $PL_RANG - 1
		$s &= $a[$i] & @LF
	Next
	$g_iPieces = 0
	For $i = 0 To $PL_RANG - 1
		$g_iPieces += StringLen($a[$i]) - StringLen(StringReplace($a[$i], "C", ""))
	Next
	Return $s
EndFunc   ;==>__Pl_Niveau

; #FUNCTION# ====================================================================================================================
; Name...........: __Pl_DefinirTuiles
; Description ...: Maps each level character onto a tile of the sheet, solid or decorative.
; Syntax.........: __Pl_DefinirTuiles($iMap)
; Parameters ....: $iMap - map id
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Pl_DefinirTuiles($iMap)
	_Nova_TileDefine($iMap, " ", -1, 0)
	_Nova_TileDefine($iMap, "H", $PL_T_HERBE, 1)
	_Nova_TileDefine($iMap, "S", $PL_T_TERRE, 1)
	_Nova_TileDefine($iMap, "B", $PL_T_BRIQUE, 1)
	_Nova_TileDefine($iMap, "X", $PL_T_PIC, 1)
	_Nova_TileDefine($iMap, "C", $PL_T_PIECE, 0)
	_Nova_TileDefine($iMap, "A", $PL_T_ARRIVEE, 0)
EndFunc   ;==>__Pl_DefinirTuiles

; -----------------------------------------------------------------------------
; Mise en place
; -----------------------------------------------------------------------------

; #FUNCTION# ====================================================================================================================
; Name...........: __Pl_NouvellePartie
; Description ...: Resets body, camera, coins, particles and timers for a fresh run.
; Syntax.........: __Pl_NouvellePartie([$bVies = 1])
; Parameters ....: $bVies - 1 restores the life counter
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Pl_NouvellePartie($bVies = 1)
	$g_aCorps = _Nova_BodyCreate(64, 14 * $PL_TAILLE - 30, 24, 30)
	$g_iScore = 0
	If $bVies Then $g_iVies = 3
	$g_iPas = 0
	$g_fTemps = 0
	$g_iFace = 1
	$g_bFin = 0
	$g_iX60 = 0
	$g_iYMin = 0
	$g_bAir = 0
	$g_bRepos = 0
	$g_iYMin = 100000
	_Nova_ParticleClear()
	_Nova_Camera(0, 0)
EndFunc   ;==>__Pl_NouvellePartie

; #FUNCTION# ====================================================================================================================
; Name...........: __Pl_Respawn
; Description ...: Puts the player back at the start of the level after a fall.
; Syntax.........: __Pl_Respawn()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Pl_Respawn()
	$g_aCorps[$NOVA_BODY_X] = 64
	$g_aCorps[$NOVA_BODY_Y] = 14 * $PL_TAILLE - 30
	$g_aCorps[$NOVA_BODY_VX] = 0
	$g_aCorps[$NOVA_BODY_VY] = 0
	_Nova_SoundPlay($g_sMort)
	_Nova_ParticleEmit(_Nova_BodyCenterX($g_aCorps), _Nova_BodyCenterY($g_aCorps), 24, _Nova_RGB(240, 80, 60), 220, 0.7, 5, 600)
	$g_iVies -= 1
	If $g_iVies <= 0 Then _Nova_ScenePush("perdu")
EndFunc   ;==>__Pl_Respawn

; -----------------------------------------------------------------------------
; Scene : titre
; -----------------------------------------------------------------------------

; #FUNCTION# ====================================================================================================================
; Name...........: __Pl_ToucheTitre
; Description ...: Did the player press any key a title screen is expected to answer to.
; Syntax.........: __Pl_ToucheTitre()
; Parameters ....: 
; Return values .: 1 when a key went down this step, 0 otherwise.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: The title screen prints a "press any key" prompt and advertises R as its own
;                  restart key, but the scene used to answer only to SPACE and ENTER. The first
;                  key a player tries was therefore mute. No automated run could see it either :
;                  /check starts inside the game scene, so only a human ever walks through the
;                  title screen.
; Related .......: Up_titre
;                  _Nova_KeyHit
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Pl_ToucheTitre()
	; 0x20..0x5A sweeps SPACE, the digits, every letter (R is 0x52) and the four arrows
	; (0x25..0x28) at once. _Nova_KeyHit only reads states already polled, so a sweep
	; of 59 codes costs no DllCall.
	Local $i
	For $i = 0x20 To 0x5A
		If _Nova_KeyHit($i) Then Return 1
	Next
	Return 0
EndFunc   ;==>__Pl_ToucheTitre

; #FUNCTION# ====================================================================================================================
; Name...........: Up_titre
; Description ...: Title screen logic: waits for a key and pushes the game scene.
; Syntax.........: Up_titre($fDt)
; Parameters ....: $fDt - elapsed seconds
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: Dr_titre
;                  __Pl_ToucheTitre
;                  _Nova_ScenePush
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func Up_titre($fDt)
	$g_fTemps += $fDt
	If _Nova_KeyHit($NOVA_VK_ESCAPE) Then _Nova_Quit()
	If __Pl_ToucheTitre() Or _Nova_MouseHit(1) Or _Nova_PadHit(0, 1) Then _
			_Nova_ScenePush("jeu")
EndFunc   ;==>Up_titre

; #FUNCTION# ====================================================================================================================
; Name...........: Dr_titre
; Description ...: Title screen drawing.
; Syntax.........: Dr_titre()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: Up_titre
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func Dr_titre()
	_Nova_TileDraw($g_iMap)
	_Nova_RectUI(0, $PL_H / 2 - 70, $PL_W, 140, _Nova_RGBA(10, 14, 22, 200))
	_Nova_TextUI("NOVA  PLATE-FORME", 40, $PL_H / 2 - 58, _Nova_RGB(255, 255, 255), 34)
	_Nova_TextUI("fleches / ESPACE  -  R : recommencer  -  ECHAP : sortir", 40, $PL_H / 2 - 8, _Nova_RGB(200, 220, 240), 18)
	_Nova_TextUI("appuyer sur une touche", 40, $PL_H / 2 + 26, _Nova_RGB(252, 204, 60), 18)
EndFunc   ;==>Dr_titre

; -----------------------------------------------------------------------------
; Scene : game
; -----------------------------------------------------------------------------

; #FUNCTION# ====================================================================================================================
; Name...........: __Pl_Entrees
; Description ...: Reads keyboard and gamepad into movement and a jump request.
; Syntax.........: __Pl_Entrees(ByRef $fDx, ByRef $bSaut)
; Parameters ....: ByRef $fDx - receives -1, 0 or 1
;                  ByRef $bSaut - receives 1 on a fresh press
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_PadPoll
;                  _Nova_KeyHit
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Pl_Entrees(ByRef $fDx, ByRef $bSaut)
	$fDx = 0
	$bSaut = 0
	If _Nova_Key($NOVA_VK_RIGHT) Or _Nova_Key($PL_VK_D) Then $fDx += 1
	If _Nova_Key($NOVA_VK_LEFT) Or _Nova_Key($PL_VK_A) Then $fDx -= 1
	If _Nova_KeyHit($NOVA_VK_SPACE) Or _Nova_KeyHit($NOVA_VK_UP) Or _Nova_KeyHit($PL_VK_W) Then $bSaut = 1
	If $g_Pad Then
		Local $fAx = _Nova_PadAxis(0, 0)
		If $fAx > 0.3 Then $fDx += 1
		If $fAx < -0.3 Then $fDx -= 1
		If _Nova_PadHit(0, 1) Or _Nova_PadPOV(0) = 0 Then $bSaut = 1
	EndIf
EndFunc   ;==>__Pl_Entrees

; #FUNCTION# ====================================================================================================================
; Name...........: __Pl_Script
; Description ...: Feeds the same inputs through _Nova_KeyInject so /check is reproducible.
; Syntax.........: __Pl_Script()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_InputScript
;                  _Nova_KeyInject
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Pl_Script()
	; runs right from the very first step, jumps at step 96
	_Nova_KeyInject($NOVA_VK_RIGHT, 1)
	_Nova_KeyInject($NOVA_VK_SPACE, ($g_iPas >= 96 And $g_iPas <= 104) ? 1 : 0)
EndFunc   ;==>__Pl_Script

; #FUNCTION# ====================================================================================================================
; Name...........: Up_jeu
; Description ...: Game logic: input, physics, coins, enemies, goal and camera.
; Syntax.........: Up_jeu($fDt)
; Parameters ....: $fDt - elapsed seconds
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: Dr_jeu
;                  _Nova_BodyStep
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func Up_jeu($fDt)
	$g_iPas += 1
	$g_fTemps += $fDt

	If $g_Check Then __Pl_Script()

	Local $fDx, $bSaut
	__Pl_Entrees($fDx, $bSaut)
	If $fDx <> 0 Then $g_iFace = $fDx > 0 ? 1 : 0
	$g_aCorps[$NOVA_BODY_VX] = $fDx * $PL_VIT
	If $bSaut And $g_aCorps[$NOVA_BODY_GROUND] Then
		$g_aCorps[$NOVA_BODY_VY] = $PL_SAUT
		_Nova_SoundPlay($g_sSaut)
		_Nova_ParticleEmit(_Nova_BodyCenterX($g_aCorps), $g_aCorps[$NOVA_BODY_Y] + 28, 10, _Nova_RGB(230, 230, 230), 90, 0.4, 4, 300)
	EndIf

	_Nova_BodyStep($g_iMap, $g_aCorps, $fDt, $PL_GRAV, $PL_CHUTE)
	If Not $g_aCorps[$NOVA_BODY_GROUND] Then $g_bAir = 1
	If $g_aCorps[$NOVA_BODY_GROUND] Then $g_bRepos = 1
	If $g_aCorps[$NOVA_BODY_Y] < $g_iYMin Then $g_iYMin = $g_aCorps[$NOVA_BODY_Y]

	__Pl_FouillerTuiles()
	__Pl_Camera()

	; fall into a hole
	If $g_aCorps[$NOVA_BODY_Y] > _Nova_TileWorldH($g_iMap) Then __Pl_Respawn()

	; sorties
	If _Nova_KeyHit($NOVA_VK_ESCAPE) Then
		_Nova_Quit()
	ElseIf _Nova_KeyHit($PL_VK_R) Then
		__Pl_RechargerNiveau()
	EndIf

	_Nova_ParticleUpdate($fDt)

	; check mode capture : FIXED step, therefore a known position
	If $g_Check And $g_iPas = 60 Then
		$g_iX60 = Int($g_aCorps[$NOVA_BODY_X])
		_Nova_Capture(@ScriptDir & "\_plateforme.png")
	ElseIf $g_Check And $g_iPas >= 140 Then
		_Nova_Quit()
	EndIf
EndFunc   ;==>Up_jeu

; #FUNCTION# ====================================================================================================================
; Name...........: __Pl_FouillerTuiles
; Description ...: Collects the coins under the player and drops tiles that were broken.
; Syntax.........: __Pl_FouillerTuiles()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Pl_FouillerTuiles()
	Local $t = $PL_TAILLE
	Local $c0 = Int($g_aCorps[$NOVA_BODY_X] / $t), $c1 = Int(($g_aCorps[$NOVA_BODY_X] + $g_aCorps[$NOVA_BODY_W]) / $t)
	Local $r0 = Int($g_aCorps[$NOVA_BODY_Y] / $t), $r1 = Int(($g_aCorps[$NOVA_BODY_Y] + $g_aCorps[$NOVA_BODY_H]) / $t)
	Local $c, $r, $s
	For $r = $r0 To $r1
		For $c = $c0 To $c1
			$s = _Nova_TileAt($g_iMap, $c, $r)
			If $s = "C" Then
				_Nova_TilePut($g_iMap, $c, $r, " ")
				$g_iScore += 1
				_Nova_SoundPlay($g_sPiece)
				_Nova_ParticleEmit($c * $t + $t / 2, $r * $t + $t / 2, 12, _Nova_RGB(252, 204, 60), 130, 0.5, 4, 200)
			ElseIf $s = "X" Then
				__Pl_Respawn()
				Return
			ElseIf $s = "A" Then
				If Not $g_bFin Then
					$g_bFin = 1
					_Nova_SoundPlay($g_sWin)
					_Nova_ParticleEmit($c * $t + $t / 2, $r * $t + $t / 2, 40, _Nova_RGB(120, 240, 220), 200, 1.0, 5, 120)
					_Nova_ScenePush("gagne")
				EndIf
				Return
			EndIf
		Next
	Next
EndFunc   ;==>__Pl_FouillerTuiles

; #FUNCTION# ====================================================================================================================
; Name...........: __Pl_Camera
; Description ...: Follows the player and clamps to the level bounds.
; Syntax.........: __Pl_Camera()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_CameraFollow
;                  _Nova_TileWorldW
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Pl_Camera()
	_Nova_CameraFollow($g_aCorps[$NOVA_BODY_X], $g_aCorps[$NOVA_BODY_Y], $g_aCorps[$NOVA_BODY_W], _
			$g_aCorps[$NOVA_BODY_H], 0.15, $g_iMap)
EndFunc   ;==>__Pl_Camera

; #FUNCTION# ====================================================================================================================
; Name...........: __Pl_Animation
; Description ...: Advances the sprite frame counter from the elapsed time.
; Syntax.........: __Pl_Animation()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_AnimFrame
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Pl_Animation()
	; 4 poses in the sheet : idle, run 1, run 2, jump
	If $g_aCorps[$NOVA_BODY_GROUND] Then
		If $g_aCorps[$NOVA_BODY_VX] = 0 Then Return 0
		Return Mod(Int($g_fTemps * 10), 2) + 1
	EndIf
	Return 3
EndFunc   ;==>__Pl_Animation

; #FUNCTION# ====================================================================================================================
; Name...........: Dr_jeu
; Description ...: Game drawing: tiles, body, particles, then the HUD on screen.
; Syntax.........: Dr_jeu()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_TileDraw
;                  __Pl_Hud
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func Dr_jeu()
	_Nova_TileDraw($g_iMap)
	Local $iF = __Pl_Animation()
	; the body is 24x30, the pose 32x32 : 4 px of horizontal margin, 2 vertical
	_Nova_ImagePart($g_hPerso, $iF * $PL_TAILLE, 0, $PL_TAILLE, $PL_TAILLE, _
			$g_aCorps[$NOVA_BODY_X] - 4, $g_aCorps[$NOVA_BODY_Y] - 2, $PL_TAILLE, $PL_TAILLE, 1.0, 1 - $g_iFace, 0)
	_Nova_ParticleDraw()
	__Pl_Hud()
EndFunc   ;==>Dr_jeu

; #FUNCTION# ====================================================================================================================
; Name...........: __Pl_Hud
; Description ...: Draws lives, coins and timer in screen space.
; Syntax.........: __Pl_Hud()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_TextUI
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Pl_Hud()
	_Nova_RectUI(0, 0, $PL_W, 30, _Nova_RGBA(8, 12, 20, 170))
	_Nova_TextUI("pieces " & $g_iScore & " / " & $g_iPieces, 12, 6, _Nova_RGB(252, 204, 60), 18)
	_Nova_TextUI("vies " & $g_iVies, 220, 6, _Nova_RGB(240, 120, 110), 18)
	; the FPS counter is the only non-deterministic value in the scene : it is
	; left out of the locked capture taken in /check mode.
	If Not $g_Check Then _
			_Nova_TextUI("IPS " & Int(_Nova_FPS()), 360, 6, _Nova_RGB(200, 220, 240), 18)
	_Nova_TextUI("R : recommencer", $PL_W - 180, 6, _Nova_RGB(180, 190, 205), 16)
EndFunc   ;==>__Pl_Hud

; -----------------------------------------------------------------------------
; Scenes : game over
; -----------------------------------------------------------------------------

; #FUNCTION# ====================================================================================================================
; Name...........: Up_gagne
; Description ...: Win scene logic: plays the jingle and restarts on a key.
; Syntax.........: Up_gagne($fDt)
; Parameters ....: $fDt - elapsed seconds
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: Dr_gagne
;                  __Pl_NouvellePartie
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func Up_gagne($fDt)
	$g_fTemps += $fDt
	_Nova_ParticleUpdate($fDt)
	If _Nova_KeyHit($NOVA_VK_SPACE) Or _Nova_KeyHit($PL_VK_R) Then
		__Pl_RechargerNiveau()
		_Nova_ScenePop()
	EndIf
EndFunc   ;==>Up_gagne

; #FUNCTION# ====================================================================================================================
; Name...........: Dr_gagne
; Description ...: Win scene drawing.
; Syntax.........: Dr_gagne()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: Up_gagne
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func Dr_gagne()
	Dr_jeu()
	_Nova_RectUI(0, $PL_H / 2 - 50, $PL_W, 100, _Nova_RGBA(10, 14, 22, 210))
	_Nova_TextUI("arrivee  -  " & $g_iScore & " pieces sur " & $g_iPieces, 40, $PL_H / 2 - 34, _Nova_RGB(120, 240, 220), 28)
	_Nova_TextUI("ESPACE pour rejouer", 40, $PL_H / 2 + 6, _Nova_RGB(255, 255, 255), 18)
EndFunc   ;==>Dr_gagne

; #FUNCTION# ====================================================================================================================
; Name...........: Up_perdu
; Description ...: Lose scene logic: waits for a key then reloads the level.
; Syntax.........: Up_perdu($fDt)
; Parameters ....: $fDt - elapsed seconds
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: Dr_perdu
;                  __Pl_RechargerNiveau
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func Up_perdu($fDt)
	$g_fTemps += $fDt
	_Nova_ParticleUpdate($fDt)
	If _Nova_KeyHit($NOVA_VK_SPACE) Or _Nova_KeyHit($PL_VK_R) Then
		__Pl_RechargerNiveau()
		_Nova_ScenePop()
	EndIf
EndFunc   ;==>Up_perdu

; #FUNCTION# ====================================================================================================================
; Name...........: Dr_perdu
; Description ...: Lose scene drawing.
; Syntax.........: Dr_perdu()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: Up_perdu
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func Dr_perdu()
	Dr_jeu()
	_Nova_RectUI(0, $PL_H / 2 - 50, $PL_W, 100, _Nova_RGBA(30, 8, 10, 210))
	_Nova_TextUI("perdu", 40, $PL_H / 2 - 34, _Nova_RGB(240, 90, 80), 28)
	_Nova_TextUI("ESPACE pour recommencer", 40, $PL_H / 2 + 6, _Nova_RGB(255, 255, 255), 18)
EndFunc   ;==>Dr_perdu

; #FUNCTION# ====================================================================================================================
; Name...........: __Pl_RechargerNiveau
; Description ...: Frees and rebuilds the tile map, so a restart starts from the file.
; Syntax.........: __Pl_RechargerNiveau()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_TileCreate
;                  _Nova_TileFree
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Pl_RechargerNiveau()
	_Nova_TileFree($g_iMap)
	$g_iMap = _Nova_TileCreate(__Pl_Niveau(), $g_hTuiles, $PL_TAILLE, 8)
	__Pl_DefinirTuiles($g_iMap)
	__Pl_NouvellePartie(1)
EndFunc   ;==>__Pl_RechargerNiveau

; -----------------------------------------------------------------------------
; Reachability proof (/route)
;
; A jump is only right if a player can land on the platforms the level shows.
; That is not decided by arithmetic on the constants but by simulation : the
; script runs right from a known spot, tries every jump frame of a window, and
; keeps the first frame that ends with the body standing on the target platform,
; inside its columns. If no frame works, the level asks for a jump the physics
; cannot give -- and that is exactly the bug a playtest reports by hand.
; No drawing here: tiles and bodies are plain data, so the whole proof costs
; less than a second and never depends on the GPU.
; -----------------------------------------------------------------------------

; #FUNCTION# ====================================================================================================================
; Name...........: __Pl_Grimper
; Description ...: Simulates one jump and returns the frame that lands the body on the target shelf.
; Syntax.........: __Pl_Grimper($fX, $iRangeeSol, $iRangeeCible, $iCol0, $iCol1, $iFenetre [, $fV = $PL_SAUT])
; Parameters ....: $fX - starting world x
;                  $iRangeeSol - row the body stands on
;                  $iRangeeCible - row of the shelf
;                  $iCol0 - first column of the shelf
;                  $iCol1 - last column
;                  $iFenetre - frames of run-up to try
;                  $fV - launch speed, the level jump by default
; Return values .: Frame number of the landing, 0 when the jump never arrives.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Runs the real integrator, not a formula: this is what tells a reachable shelf from an optimistic drawing.
; Related .......: _Nova_BodyStep
;                  __Pl_Apogee
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Pl_Grimper($fX, $iRangeeSol, $iRangeeCible, $iCol0, $iCol1, $iFenetre, $fV = $PL_SAUT)
	Local $fRepos = $iRangeeCible * $PL_TAILLE - $PL_CORPS_H
	Local $fReposSol = $iRangeeSol * $PL_TAILLE - $PL_CORPS_H
	Local $fX0 = $iCol0 * $PL_TAILLE, $fX1 = ($iCol1 + 1) * $PL_TAILLE
	Local $fBas = _Nova_TileWorldH($g_iMap)
	Local $b, $p, $s
	For $p = 1 To $iFenetre
		$b = _Nova_BodyCreate($fX, $fReposSol, $PL_CORPS_L, $PL_CORPS_H)
		$b[$NOVA_BODY_GROUND] = 1
		For $s = 1 To 170
			$b[$NOVA_BODY_VX] = $PL_VIT
			; the press only counts from ground, as in Up_jeu
			If $s = $p And $b[$NOVA_BODY_GROUND] Then $b[$NOVA_BODY_VY] = $fV
			_Nova_BodyStep($g_iMap, $b, 1.0 / 60, $PL_GRAV, $PL_CHUTE)
			If $b[$NOVA_BODY_Y] > $fBas Then ExitLoop ; fell through the level: this frame cannot climb
			If $b[$NOVA_BODY_GROUND] And $b[$NOVA_BODY_Y] >= $fRepos - 2 And $b[$NOVA_BODY_Y] <= $fRepos + 0.5 And _
					$b[$NOVA_BODY_X] >= $fX0 And $b[$NOVA_BODY_X] + $PL_CORPS_L <= $fX1 Then Return $p
		Next
	Next
	Return 0
EndFunc   ;==>__Pl_Grimper

; #FUNCTION# ====================================================================================================================
; Name...........: __Pl_Route
; Description ...: Walks every jump of the level and exits non-zero if one fails.
; Syntax.........: __Pl_Route()
; Parameters ....: 
; Return values .: None. Exit code 0 when the route is clear, 6 when the negative control jumps.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Includes a deliberate negative control at a weaker jump that must NOT land - a route test that always passes proves nothing.
; Related .......: __Pl_Grimper
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Pl_Route()
	Local $sNom[5] = ["sol -> r11 c8-11", "r11 c8-11 -> r9 c15-18", "r9 c15-18 -> r7 c20-23", _
			"sol -> r11 c40-44", "r11 c40-44 -> r10 c46-49"]
	Local $aX[5] = [64, 270, 490, 1190, 1300]
	Local $aSol[5] = [$PL_SOL, 11, 9, $PL_SOL, 11]
	Local $aBut[5] = [11, 9, 7, 11, 10]
	Local $aC0[5] = [8, 15, 20, 40, 46]
	Local $aC1[5] = [11, 18, 23, 44, 49]
	Local $aFen[5] = [40, 25, 20, 40, 30]
	Local $iN, $iCode = 0
	Local $aCad[5]
	For $iN = 0 To 4
		$aCad[$iN] = __Pl_Grimper($aX[$iN], $aSol[$iN], $aBut[$iN], $aC0[$iN], $aC1[$iN], $aFen[$iN])
		If Not $aCad[$iN] And $iCode = 0 Then $iCode = $iN + 1
	Next
	; negative control: the jump this level used to ship (-540, apex 76 px) must NOT
	; make the first hop. If it does, the search is too easy and the proof is vacuous.
	Local $bNegatif = __Pl_Grimper($aX[0], $aSol[0], $aBut[0], $aC0[0], $aC1[0], $aFen[0], -540)
	If $bNegatif And $iCode = 0 Then $iCode = 6
	Local $h = FileOpen(@ScriptDir & "\_route_out.txt", 2 + 8)
	If $h = -1 Then Return 9
	; first line = the bilan the suite reads
	FileWriteLine($h, ($iCode = 0 ? "ok" : "echec code " & $iCode) & " apogee=" & Round(__Pl_Apogee($PL_SAUT), 1) & _
			" pas_max=" & $PL_PAS_MAX & " sauts=[" & _Pl_Join($aCad) & "]" & _
			" temoin_negatif=" & ($bNegatif ? "saute_quand_meme" & $bNegatif : "ne_saute_pas"))
	For $iN = 0 To 4
		FileWriteLine($h, $sNom[$iN] & " = " & ($aCad[$iN] ? "saut au pas " & $aCad[$iN] : "IMPOSSIBLE"))
	Next
	FileClose($h)
	Return $iCode
EndFunc   ;==>__Pl_Route

; #FUNCTION# ====================================================================================================================
; Name...........: _Pl_Join
; Description ...: Joins a frame list with commas for the bilan line.
; Syntax.........: _Pl_Join($a)
; Parameters ....: $a - values
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Pl_Join($a)
	Local $i, $s = ""
	For $i = 0 To UBound($a) - 1
		$s &= ($i ? "," : "") & $a[$i]
	Next
	Return $s
EndFunc   ;==>_Pl_Join

; -----------------------------------------------------------------------------
; Demarrage
; -----------------------------------------------------------------------------

If $CmdLine[0] > 0 And ($CmdLine[1] = "/check" Or $CmdLine[1] = "//check") Then $g_Check = 1
If $CmdLine[0] > 0 And ($CmdLine[1] = "/route" Or $CmdLine[1] = "//route") Then $g_Route = 1

If Not _Nova_Create("Nova - Plate-forme", $PL_W, $PL_H, 0) Then
	MsgBox(48, "Nova", "creation du moteur : " & _Nova_LastError())
	Exit 2
EndIf
_Nova_Seed(20261104)
_Nova_ClearColor(_Nova_RGB(58, 110, 176))

$g_hTuiles = _Nova_LoadImage(@ScriptDir & "\assets\tiles.png")
$g_hPerso = _Nova_LoadImage(@ScriptDir & "\assets\player.png")
If $g_hTuiles = 0 Or $g_hPerso = 0 Then
	__Pl_Bilan("images introuvables : " & _Nova_LastError())
	_Nova_Destroy()
	Exit 3
EndIf

$g_iMap = _Nova_TileCreate(__Pl_Niveau(), $g_hTuiles, $PL_TAILLE, 8)
If $g_iMap = 0 Then
	__Pl_Bilan("carte refusee : " & _Nova_LastError())
	_Nova_Destroy()
	Exit 4
EndIf
__Pl_DefinirTuiles($g_iMap)

; the route proof never draws: it only needs the tile map and the body physics
If $g_Route Then
	Local $iRoute = __Pl_Route()
	_Nova_Destroy()
	Exit $iRoute
EndIf

$g_sPiece = _Nova_SoundOpen(@ScriptDir & "\assets\coin.wav")
$g_sSaut = _Nova_SoundOpen(@ScriptDir & "\assets\saut.wav")
$g_sMort = _Nova_SoundOpen(@ScriptDir & "\assets\mort.wav")
$g_sWin = _Nova_SoundOpen(@ScriptDir & "\assets\arrivee.wav")

$g_Pad = _Nova_PadPresent(0) ? 1 : 0
If $g_Pad Then _Nova_PadEnable(1)
If $g_Check Then _Nova_InputScript(1)

If $g_Check Then
	; the title screen is the first thing a player sees, and the only scene a /check
	; run would never walk through : drive the transition once, here, outside the
	; measured frames, so a title that ignores the keyboard fails the suite instead
	; of shipping. Elapsed time is put back afterwards because the coin bob reads
	; $g_fTemps, and the image lock counts on that frame being the one it was built
	; from.
	Local $fT0 = $g_fTemps
	_Nova_ScenePush("titre")
	_Nova_KeyInject($PL_VK_R, 1) ; R is the key the title screen itself advertises
	Call("Up_titre", 1.0 / 60)
	$g_Titre = (_Nova_SceneTop() = "jeu") ? 1 : 0
	_Nova_KeyInject($PL_VK_R, 0)
	_Nova_ScenePop(_Nova_SceneDepth())
	$g_fTemps = $fT0
EndIf

__Pl_NouvellePartie(1)
_Nova_ScenePush($g_Check ? "jeu" : "titre")

_Nova_Run("_Nova_SceneUpdate", "_Nova_SceneDraw")

; -----------------------------------------------------------------------------
; Report of check mode
; -----------------------------------------------------------------------------

; #FUNCTION# ====================================================================================================================
; Name...........: __Pl_Bilan
; Description ...: Writes the check summary, prints it and exits with the given code.
; Syntax.........: __Pl_Bilan($sEntete)
; Parameters ....: $sEntete - first line of the bilan
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Pl_Bilan($sEntete)
	Local $h = FileOpen(@ScriptDir & "\_plateforme_out.txt", 2 + 8)
	If $h = -1 Then Return 0
	FileWriteLine($h, $sEntete)
	FileWriteLine($h, "pas=" & $g_iPas & " x60=" & $g_iX60 & " pieces=" & $g_iScore & "/" & $g_iPieces)
	FileWriteLine($h, "air=" & $g_bAir & " repos=" & $g_bRepos & " ymin=" & $g_iYMin & " vies=" & $g_iVies)
	FileWriteLine($h, "manette=" & $g_Pad & " scenes=" & _Nova_SceneDepth() & " particules=" & _Nova_ParticleCount() & _
			" titre=" & $g_Titre)
	; what a jump actually buys, integrated the way the engine does it
	FileWriteLine($h, "apogee_px=" & Round(__Pl_Apogee($PL_SAUT), 1) & " pas_max=" & $PL_PAS_MAX & _
			" marge=" & Round(__Pl_Apogee($PL_SAUT) - $PL_PAS_MAX, 1))
	FileClose($h)
EndFunc   ;==>__Pl_Bilan

If $g_Check Then
	; the scripted run must show: 4 px per step for 60 steps, a jump that leaves
	; the ground, a landing back on it, and two coins picked up in a straight line.
	; The apex is NOT measured here: the scripted runner passes under the first
	; floating bricks and bonks them, which is a fact about the level and not about
	; the jump. /route is the check that measures climbing, frame by frame.
	Local $iAttenduX = 64 + 4 * 60
	Local $iCode = 0
	If $g_iX60 <> $iAttenduX Then $iCode = 5
	If $g_iScore <> 2 Then $iCode = 6
	If Not $g_bAir Then $iCode = 7
	; even bonking, the scripted jump must lift the body two tiles (64 px) off its row
	If $g_iYMin > $PL_REPOS - 64 And $iCode = 0 Then $iCode = 8
	If $g_iPas < 140 And $iCode = 0 Then $iCode = 9
	; a jump shorter than the tallest step is a level design bug, not a physics detail
	If __Pl_Apogee($PL_SAUT) < $PL_PAS_MAX + 24 And $iCode = 0 Then $iCode = 10
	; the title screen must actually let the player in, not just paint a prompt
	If $g_Titre <> 1 And $iCode = 0 Then $iCode = 11
	__Pl_Bilan($iCode = 0 ? "ok" : "echec code " & $iCode)
	_Nova_Destroy()
	Exit $iCode
EndIf

__Pl_Bilan("fin normale")
_Nova_Destroy()
Exit 0
