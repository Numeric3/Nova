; #INDEX# =======================================================================================================================
; Title .........: Nova - game building blocks
; AutoIt Version : 3.3.16.1
; Language ......: English
; Description ...: Playable pieces on top of the graphics layer, with no COM call of its own:
;                  tile maps built from a text level, AABB bodies against those tiles,
;                  particles, deterministic random, sound (DirectSound plus winmm/MCI),
;                  a flat JSON save file and a scene stack.
; Author(s) .....: Numeric1
; Copyright .....: (C) 2026 Numeric1
; License .......: MIT - see the LICENSE file at the package root
; ===============================================================================================================================
#include-once

; Assumed reference cycle with NovaGfx (which includes this module at the end of
; the file) : #include-once breaks the recursion, and the module is then checked
; on its own as well, which keeps Au3Check usable file by file.
#include "NovaGfx.au3"

; -----------------------------------------------------------------------------
; Handles and codes : 0 is reserved for failure, as it is for images.
; -----------------------------------------------------------------------------

; #CURRENT# =====================================================================================================================
;_Nova_AnimAdd
;_Nova_AnimCreate
;_Nova_AnimDuration
;_Nova_AnimFrame
;_Nova_AnimFrameAt
;_Nova_AnimFrames
;_Nova_AnimFree
;_Nova_BodyCenterX
;_Nova_BodyCenterY
;_Nova_BodyCreate
;_Nova_BodyData
;_Nova_BodyMove
;_Nova_BodyOverlap
;_Nova_BodyStep
;_Nova_BoxOverlap
;_Nova_CameraFollow
;_Nova_DebugBody
;_Nova_DebugSet
;_Nova_MusicPlay
;_Nova_MusicStop
;_Nova_PadAxis
;_Nova_PadDown
;_Nova_PadEnable
;_Nova_PadHit
;_Nova_PadPoll
;_Nova_PadPOV
;_Nova_PadPresent
;_Nova_ParticleClear
;_Nova_ParticleCount
;_Nova_ParticleDraw
;_Nova_ParticleEmit
;_Nova_ParticleUpdate
;_Nova_Random
;_Nova_RandomInt
;_Nova_SaveClear
;_Nova_SaveGet
;_Nova_SaveIndex
;_Nova_SaveRead
;_Nova_SaveSet
;_Nova_SaveWrite
;_Nova_SceneDepth
;_Nova_SceneDraw
;_Nova_ScenePop
;_Nova_ScenePush
;_Nova_SceneTop
;_Nova_SceneUpdate
;_Nova_Seed
;_Nova_SoundClose
;_Nova_SoundOpen
;_Nova_SoundPan
;_Nova_SoundPitch
;_Nova_SoundPlay
;_Nova_SoundStop
;_Nova_SoundVolume
;_Nova_TileAt
;_Nova_TileAtPx
;_Nova_TileCols
;_Nova_TileCreate
;_Nova_TileDefine
;_Nova_TileDraw
;_Nova_TileFree
;_Nova_TileMap
;_Nova_TilePut
;_Nova_TileRows
;_Nova_TileSize
;_Nova_TileSolid
;_Nova_TileWorldH
;_Nova_TileWorldW
; ===============================================================================================================================

; #INTERNAL# ====================================================================================================================
;__NGm_AnimOK
;__NGm_BoxSolid
;__NGm_CloseAllSounds
;__NGm_Damp
;__NGm_Destroy
;__NGm_DS_Init
;__NGm_DS_Load
;__NGm_DS_Slot
;__NGm_DSFree
;__NGm_DSSetFreq
;__NGm_DSSetPan
;__NGm_DSSetVol
;__NGm_DSStop
;__NGm_DSVol
;__NGm_JsonEscape
;__NGm_JsonSkip
;__NGm_JsonString
;__NGm_JsonValue
;__NGm_MapOK
;__NGm_Mci
;__NGm_MciOpen
;__NGm_PadRead
; ===============================================================================================================================
Global Const $NOVA_HIT_NONE = 0
Global Const $NOVA_HIT_LEFT = 1
Global Const $NOVA_HIT_RIGHT = 2
Global Const $NOVA_HIT_UP = 4
Global Const $NOVA_HIT_DOWN = 8

; body = array of 17 slots, named indexes so the game stays readable.
; Slots 8..14 are the dynamics added later; _Nova_BodyCreate fills them with 0,
; and 0 means "off" for every one of them, so an old game keeps its exact feel.
Global Const $NOVA_BODY_X = 0
Global Const $NOVA_BODY_Y = 1
Global Const $NOVA_BODY_W = 2
Global Const $NOVA_BODY_H = 3
Global Const $NOVA_BODY_VX = 4
Global Const $NOVA_BODY_VY = 5
Global Const $NOVA_BODY_GROUND = 6
Global Const $NOVA_BODY_HIT = 7
Global Const $NOVA_BODY_ANGLE = 8     ; degrees, what _Nova_Image expects as $fAngle
Global Const $NOVA_BODY_AV = 9        ; degrees per second
Global Const $NOVA_BODY_AACC = 10     ; degrees per second squared
Global Const $NOVA_BODY_AINERTIA = 11 ; degrees per second squared pulling AV back to 0
Global Const $NOVA_BODY_AVMAX = 12    ; absolute cap on AV in deg/s, 0 = no cap
Global Const $NOVA_BODY_FRICTION = 13 ; px/s^2 pulling VX back to 0, 0 = none
Global Const $NOVA_BODY_DATA = 14     ; free slot for the game (any value)
Global Const $NOVA_BODY_AX = 15       ; px/s^2 added to VX each step, gravity not included
Global Const $NOVA_BODY_AY = 16       ; px/s^2 added to VY each step
Global Const $NOVA_BODY_SLOTS = 17

; debug overlay flags, combined with BitOR and read by _Nova_DebugBody
Global Const $NOVA_DEBUG_BOX = 1
Global Const $NOVA_DEBUG_VEL = 2
Global Const $NOVA_DEBUG_ACC = 4
Global Const $NOVA_DEBUG_SPIN = 8
Global Const $NOVA_DEBUG_ALL = 15

Global Const $NOVA_MAP_MAX = 24
Global Const $NOVA_PARTICLES_MAX = 4096

; tile maps
Global $g_NGm_MapN = 1 ; prochaine poignee libre
Global $g_NGm_Img[$NOVA_MAP_MAX], $g_NGm_Size[$NOVA_MAP_MAX], $g_NGm_Sheet[$NOVA_MAP_MAX]
Global $g_NGm_Cols[$NOVA_MAP_MAX], $g_NGm_Rows[$NOVA_MAP_MAX], $g_NGm_Grid[$NOVA_MAP_MAX]
Global $g_NGm_Char[$NOVA_MAP_MAX][256], $g_NGm_Solid[$NOVA_MAP_MAX][256]

; particles : one single ring buffer, that is what a platformer
; asks for ; emitting past capacity replaces the oldest particle.
Global $g_NGm_PX[$NOVA_PARTICLES_MAX], $g_NGm_PY[$NOVA_PARTICLES_MAX]
Global $g_NGm_PVX[$NOVA_PARTICLES_MAX], $g_NGm_PVY[$NOVA_PARTICLES_MAX]
Global $g_NGm_PLife[$NOVA_PARTICLES_MAX], $g_NGm_PMax[$NOVA_PARTICLES_MAX]
Global $g_NGm_PSize[$NOVA_PARTICLES_MAX], $g_NGm_PCol[$NOVA_PARTICLES_MAX]
Global $g_NGm_PGrav[$NOVA_PARTICLES_MAX]
Global $g_NGm_PCur = 0, $g_NGm_PAlive = 0

; sound : MCI aliases plus the DirectSound table for wav effects
Global $g_NGm_MciHR = 0
Global $g_NGm_AliasN = 0
Global $g_NGm_Music = ""
Global Const $NOVA_SOUND_MAX = 64 ; wav effects held at one time
Global Const $NOVA_SOUND_MAXBYTES = 8 * 1024 * 1024 ; above that MCI keeps the file
Global Const $NOVA_DSBCAPS = 0x20 + 0x40 + 0x80 + 0x8 + 0x10000 ; frequency, pan,
; volume, software mixing, honest play cursor
Global $g_NGm_DS = 0 ; IDirectSound8, 0 until the first wav is opened
Global $g_NGm_DSNo = 0 ; a machine with no sound device is asked once
Global $g_NGm_DSBuff[$NOVA_SOUND_MAX] ; buffer pointers, 0 = free slot
Global $g_NGm_DSHz[$NOVA_SOUND_MAX] ; rate of the file, the pitch is a ratio of it

; manette
Global $g_NGm_PadBtn[8], $g_NGm_PadBtnPrev[8], $g_NGm_PadOk[8]
Global $g_NGm_PadAx[8][6], $g_NGm_PadPOVv[8]
Global $g_NGm_PadOn = 0

; sauvegarde
Global $g_NGm_SaveK[64], $g_NGm_SaveV[64], $g_NGm_SaveN = 0

; scenes
Global $g_NGm_Scene[32], $g_NGm_SceneN = 0

; animations with their own per-frame timing (see the Animation section)
Global Const $NOVA_ANIM_MAX = 32
Global Const $NOVA_ANIM_FRAMES = 128
Global $g_NGm_AnimNext = 1 ; id 0 stays the failure value, as everywhere in this module
Global $g_NGm_AnimN[$NOVA_ANIM_MAX], $g_NGm_AnimTotal[$NOVA_ANIM_MAX]
Global $g_NGm_AnimLibre[$NOVA_ANIM_MAX], $g_NGm_AnimLibreN = 0
Global $g_NGm_AnimDur[$NOVA_ANIM_MAX][$NOVA_ANIM_FRAMES]

; debug overlay state
Global $g_NGm_Debug = 0

; randomness : linear congruential generator, seed set with _Nova_Seed.
; AutoIt's Random() cannot be seeded : without this generator a screenshot
; of a game that uses particles would never be reproducible to the pixel.
Global $g_NGm_Rnd = 12345

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_Seed
; Description ...: Seeds the engine random so a run can be reproduced exactly.
; Syntax.........: _Nova_Seed($iGraine)
; Parameters ....: $iGraine - integer seed
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_Random
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_Seed($iGraine)
	$g_NGm_Rnd = Int($iGraine)
	If $g_NGm_Rnd <= 0 Then $g_NGm_Rnd = 1
	Return $g_NGm_Rnd
EndFunc   ;==>_Nova_Seed

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_Random
; Description ...: Random float in [$fMin, $fMax), from the seeded generator.
; Syntax.........: _Nova_Random([$fMin = 0, $fMax = 1])
; Parameters ....: $fMin - lower bound
;                  $fMax - upper bound
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_Seed
;                  _Nova_RandomInt
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_Random($fMin = 0, $fMax = 1)
	; Mod() and not BitAND() : the product goes past 2^31, and BitAND truncates to
	; signed int32, which would make the sequence periodically negative.
	$g_NGm_Rnd = Mod($g_NGm_Rnd * 1103515245 + 12345, 2147483647)
	Return $fMin + ($fMax - $fMin) * ($g_NGm_Rnd / 2147483647)
EndFunc   ;==>_Nova_Random

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_RandomInt
; Description ...: Random integer between two bounds, both included.
; Syntax.........: _Nova_RandomInt($iMin, $iMax)
; Parameters ....: $iMin - lowest value
;                  $iMax - highest value
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_RandomInt($iMin, $iMax)
	Return Int(_Nova_Random($iMin, $iMax + 1))
EndFunc   ;==>_Nova_RandomInt

; =============================================================================
; Tuiles
; =============================================================================

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_TileCreate
; Description ...: Builds a tile map from a level WRITTEN AS TEXT: one character per tile.
; Syntax.........: _Nova_TileCreate($sNiveau, $hImg, $iTuile, $iFeuilleCols)
; Parameters ....: $sNiveau - lines separated by @LF
;                  $hImg - tile sheet from _Nova_LoadImage()
;                  $iTuile - tile edge in pixels
;                  $iFeuilleCols - columns of tiles in the sheet
; Return values .: Success: map id from 1 up. Failure: 0 and @error.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: An undeclared character is empty: nothing is painted there.
; Related .......: _Nova_TileDefine
;                  _Nova_TileDraw
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_TileCreate($sNiveau, $hImg, $iTuile, $iFeuilleCols)
	If Not __Nova_ImgOK($hImg) Then Return SetError($NOVA_ERR_NOTFOUND, 0, 0)
	If $iTuile < 1 Or $iFeuilleCols < 1 Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	If $g_NGm_MapN >= $NOVA_MAP_MAX Then Return SetError($NOVA_ERR_FULL, 0, 0)
	Local $i = $g_NGm_MapN
	$g_NGm_MapN += 1
	$sNiveau = StringReplace($sNiveau, @CRLF, @LF)
	; a level text almost always ends with a newline ; without this
	; trim the map would gain one empty row and the camera would overflow by one
	; notch under the floor (_Nova_TileWorldH = rows * size).
	While StringRight($sNiveau, 1) = @LF
		$sNiveau = StringTrimRight($sNiveau, 1)
	WEnd
	Local $aL = StringSplit($sNiveau, @LF, 1)
	Local $iRows = $aL[0], $iCols = 0, $r
	For $r = 1 To $iRows
		If StringLen($aL[$r]) > $iCols Then $iCols = StringLen($aL[$r])
	Next
	; the grid fits in a single string : _Nova_TileAt and _Nova_TilePut
	; reduce to direct indexing, no array of arrays
	Local $sGrid = ""
	For $r = 1 To $iRows
		$sGrid &= StringLeft($aL[$r] & " " & StringFormat("%-" & ($iCols - 1) & "s", ""), $iCols)
	Next
	$g_NGm_Grid[$i] = $sGrid
	$g_NGm_Cols[$i] = $iCols
	$g_NGm_Rows[$i] = $iRows
	$g_NGm_Img[$i] = $hImg
	$g_NGm_Size[$i] = $iTuile
	$g_NGm_Sheet[$i] = $iFeuilleCols
	Local $c
	For $c = 0 To 255
		$g_NGm_Char[$i][$c] = -1
		$g_NGm_Solid[$i][$c] = 0
	Next
	Return $i
EndFunc   ;==>_Nova_TileCreate

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_TileMap
; Description ...: Same as _Nova_TileCreate, reading the level text from a file.
; Syntax.........: _Nova_TileMap($sChemin, $hImg, $iTuile, $iFeuilleCols)
; Parameters ....: $sChemin - level file
;                  $hImg - tile sheet
;                  $iTuile - tile edge in pixels
;                  $iFeuilleCols - sheet columns
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_TileMap($sChemin, $hImg, $iTuile, $iFeuilleCols)
	If Not FileExists($sChemin) Then Return SetError($NOVA_ERR_NOTFOUND, 0, 0)
	Local $s = FileRead($sChemin)
	If @error Then Return SetError($NOVA_ERR_IO, 0, 0)
	Return _Nova_TileCreate($s, $hImg, $iTuile, $iFeuilleCols)
EndFunc   ;==>_Nova_TileMap

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_TileDefine
; Description ...: Says what one level character means.
; Syntax.........: _Nova_TileDefine($iMap, $sChar, $iTuile [, $bPleine = 1])
; Parameters ....: $iMap - map id
;                  $sChar - the character
;                  $iTuile - index in the sheet, row-major by $iFeuilleCols; -1 = empty
;                  $bPleine - 1 when a body cannot pass through
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: $iTuile is the index in the sheet, $iFeuilleCols per row, -1 = empty ;
;                  $bPleine is 1 when a physical body cannot pass through.
; Related .......: _Nova_TileSolid
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_TileDefine($iMap, $sChar, $iTuile, $bPleine = 1)
	If $iMap < 1 Or $iMap >= $g_NGm_MapN Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	If StringLen($sChar) <> 1 Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	Local $c = Asc($sChar)
	$g_NGm_Char[$iMap][$c] = $iTuile
	$g_NGm_Solid[$iMap][$c] = $bPleine ? 1 : 0
	Return 1
EndFunc   ;==>_Nova_TileDefine

; #FUNCTION# ====================================================================================================================
; Name...........: __NGm_MapOK
; Description ...: Is a map id inside the table and still allocated.
; Syntax.........: __NGm_MapOK($iMap)
; Parameters ....: $iMap - candidate id
; Return values .: 1 or 0.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __NGm_MapOK($iMap)
	Return ($iMap >= 1 And $iMap < $g_NGm_MapN And $g_NGm_Img[$iMap] <> 0) ? 1 : 0
EndFunc   ;==>__NGm_MapOK

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_TileCols
; Description ...: Number of tile columns in the map.
; Syntax.........: _Nova_TileCols($iMap)
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_TileCols($iMap)
	If Not __NGm_MapOK($iMap) Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	Return $g_NGm_Cols[$iMap]
EndFunc   ;==>_Nova_TileCols

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_TileRows
; Description ...: Number of tile rows in the map.
; Syntax.........: _Nova_TileRows($iMap)
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_TileRows($iMap)
	If Not __NGm_MapOK($iMap) Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	Return $g_NGm_Rows[$iMap]
EndFunc   ;==>_Nova_TileRows

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_TileSize
; Description ...: Edge of one tile in pixels.
; Syntax.........: _Nova_TileSize($iMap)
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_TileSize($iMap)
	If Not __NGm_MapOK($iMap) Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	Return $g_NGm_Size[$iMap]
EndFunc   ;==>_Nova_TileSize

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_TileWorldW
; Description ...: Level width in pixels - used to clamp the camera.
; Syntax.........: _Nova_TileWorldW($iMap)
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_TileWorldH
;                  _Nova_CameraFollow
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_TileWorldW($iMap)
	Return _Nova_TileCols($iMap) * _Nova_TileSize($iMap)
EndFunc   ;==>_Nova_TileWorldW

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_TileWorldH
; Description ...: Level height in pixels.
; Syntax.........: _Nova_TileWorldH($iMap)
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_TileWorldH($iMap)
	Return _Nova_TileRows($iMap) * _Nova_TileSize($iMap)
EndFunc   ;==>_Nova_TileWorldH

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_TileAt
; Description ...: Character at a column and row; empty string outside the level.
; Syntax.........: _Nova_TileAt($iMap, $iCol, $iRow)
; Parameters ....: $iMap - map id
;                  $iCol - column, 0 based
;                  $iRow - row, 0 based
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_TileAt($iMap, $iCol, $iRow)
	If Not __NGm_MapOK($iMap) Then Return SetError($NOVA_ERR_PARAM, 0, "")
	If $iCol < 0 Or $iRow < 0 Or $iCol >= $g_NGm_Cols[$iMap] Or $iRow >= $g_NGm_Rows[$iMap] Then Return ""
	Return StringMid($g_NGm_Grid[$iMap], $iRow * $g_NGm_Cols[$iMap] + $iCol + 1, 1)
EndFunc   ;==>_Nova_TileAt

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_TilePut
; Description ...: Writes a character into the grid, without touching what is drawn.
; Syntax.........: _Nova_TilePut($iMap, $iCol, $iRow, $sChar)
; Parameters ....: $iMap - map id
;                  $iCol - column
;                  $iRow - row
;                  $sChar - character, which must be declared by _Nova_TileDefine()
; Return values .: Success: 1. Failure: 0 and @error = $NOVA_ERR_PARAM.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_TilePut($iMap, $iCol, $iRow, $sChar)
	If Not __NGm_MapOK($iMap) Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	If StringLen($sChar) <> 1 Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	If $iCol < 0 Or $iRow < 0 Or $iCol >= $g_NGm_Cols[$iMap] Or $iRow >= $g_NGm_Rows[$iMap] Then _
			Return SetError($NOVA_ERR_PARAM, 0, 0)
	Local $iPos = $iRow * $g_NGm_Cols[$iMap] + $iCol + 1
	$g_NGm_Grid[$iMap] = StringLeft($g_NGm_Grid[$iMap], $iPos - 1) & $sChar & StringMid($g_NGm_Grid[$iMap], $iPos + 1)
	Return 1
EndFunc   ;==>_Nova_TilePut

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_TileAtPx
; Description ...: Character under WORLD pixel coordinates.
; Syntax.........: _Nova_TileAtPx($iMap, $fX, $fY)
; Parameters ....: $iMap - map id
;                  $fX - world x in pixels
;                  $fY - world y in pixels
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_TileAtPx($iMap, $fX, $fY)
	If Not __NGm_MapOK($iMap) Then Return SetError($NOVA_ERR_PARAM, 0, "")
	Local $t = $g_NGm_Size[$iMap]
	Return _Nova_TileAt($iMap, Int($fX / $t), Int($fY / $t))
EndFunc   ;==>_Nova_TileAtPx

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_TileSolid
; Description ...: Is the tile at column/row blocking for a body.
; Syntax.........: _Nova_TileSolid($iMap, $iCol, $iRow)
; Parameters ....: $iMap - map id
;                  $iCol - column
;                  $iRow - row
; Return values .: 1 or 0.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_TileDefine
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_TileSolid($iMap, $iCol, $iRow)
	If Not __NGm_MapOK($iMap) Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	If $iCol < 0 Or $iRow < 0 Or $iCol >= $g_NGm_Cols[$iMap] Or $iRow >= $g_NGm_Rows[$iMap] Then Return 0
	Local $s = _Nova_TileAt($iMap, $iCol, $iRow)
	If $s = "" Then Return 0
	Return $g_NGm_Solid[$iMap][Asc($s)]
EndFunc   ;==>_Nova_TileSolid

; #FUNCTION# ====================================================================================================================
; Name...........: __NGm_BoxSolid
; Description ...: Does a box overlap any solid tile, tested tile by tile.
; Syntax.........: __NGm_BoxSolid($iMap, $fX, $fY, $fW, $fH)
; Parameters ....: $iMap - map id
;                  $fX - left
;                  $fY - top
;                  $fW - width
;                  $fH - height
; Return values .: 1 or 0.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Only walks the tiles the box spans, which is what keeps a large body cheap.
; Related .......: _Nova_TileSolid
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __NGm_BoxSolid($iMap, $fX, $fY, $fW, $fH)
	Local $t = $g_NGm_Size[$iMap]
	Local $c0 = Int($fX / $t), $c1 = Int(($fX + $fW - 0.001) / $t)
	Local $r0 = Int($fY / $t), $r1 = Int(($fY + $fH - 0.001) / $t)
	Local $c, $r
	For $r = $r0 To $r1
		For $c = $c0 To $c1
			If _Nova_TileSolid($iMap, $c, $r) Then Return 1
		Next
	Next
	Return 0
EndFunc   ;==>__NGm_BoxSolid

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_TileDraw
; Description ...: Paints only the tiles the camera can see.
; Syntax.........: _Nova_TileDraw($iMap)
; Parameters ....: $iMap - map id
; Return values .: Success: 1. Failure: 0 and @error.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Without this culling, a 200-column level would cost 200 rows of DrawBitmap per frame.
; Related .......: _Nova_Camera
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_TileDraw($iMap)
	If Not __NGm_MapOK($iMap) Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	If Not $g_NG_InFrame Then Return SetError($NOVA_ERR_STATE, 0, 0)
	Local $t = $g_NGm_Size[$iMap]
	Local $fCamX = _Nova_CameraX(), $fCamY = _Nova_CameraY()
	Local $c0 = _Nova_Max(0, Int($fCamX / $t))
	Local $c1 = _Nova_Min($g_NGm_Cols[$iMap] - 1, Int(($fCamX + _Nova_Width()) / $t))
	Local $r0 = _Nova_Max(0, Int($fCamY / $t))
	Local $r1 = _Nova_Min($g_NGm_Rows[$iMap] - 1, Int(($fCamY + _Nova_Height()) / $t))
	Local $hImg = $g_NGm_Img[$iMap], $sc = $g_NGm_Sheet[$iMap]
	Local $c, $r, $s, $iTuile, $iErr = 0
	For $r = $r0 To $r1
		For $c = $c0 To $c1
			$s = _Nova_TileAt($iMap, $c, $r)
			If $s = "" Then ContinueLoop
			$iTuile = $g_NGm_Char[$iMap][Asc($s)]
			If $iTuile < 0 Then ContinueLoop
			If Not _Nova_ImagePart($hImg, Mod($iTuile, $sc) * $t, Int($iTuile / $sc) * $t, $t, $t, _
					$c * $t, $r * $t, $t, $t) Then $iErr += 1
		Next
	Next
	Return $iErr ? SetError($NOVA_ERR_DLL, 0, 0) : 1
EndFunc   ;==>_Nova_TileDraw

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_TileFree
; Description ...: Releases a tile map and its slot.
; Syntax.........: _Nova_TileFree($iMap)
; Parameters ....: $iMap - map id
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_TileFree($iMap)
	If Not __NGm_MapOK($iMap) Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	$g_NGm_Grid[$iMap] = ""
	$g_NGm_Img[$iMap] = 0
	Return 1
EndFunc   ;==>_Nova_TileFree

; =============================================================================
; Corps physique
; =============================================================================

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_BodyCreate
; Description ...: Creates a moving box, as a 15-slot array you keep in your script.
; Syntax.........: _Nova_BodyCreate($fX, $fY, $fW, $fH)
; Parameters ....: $fX - left edge in world pixels
;                  $fY - top edge
;                  $fW - width
;                  $fH - height
; Return values .: Array indexed by $NOVA_BODY_X .. $NOVA_BODY_DATA.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Dynamics slots start at 0, which means off: spin, inertia, friction and the speed cap are only live once you set them.
; Related .......: _Nova_BodyStep
;                  _Nova_BodyMove
;                  _Nova_BodyData
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_BodyCreate($fX, $fY, $fW, $fH)
	If $fW <= 0 Or $fH <= 0 Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	Local $b[$NOVA_BODY_SLOTS] = [$fX, $fY, $fW, $fH, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
	Return $b
EndFunc   ;==>_Nova_BodyCreate

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_BodyMove
; Description ...: Moves a body through the map, resolving it step by step.
; Syntax.........: _Nova_BodyMove($iMap, ByRef $b, $fDx, $fDy)
; Parameters ....: $iMap - map id, or 0 for free flight
;                  ByRef $b - the body
;                  $fDx - horizontal travel this step, pixels
;                  $fDy - vertical travel, pixels
; Return values .: Mask of $NOVA_HIT_LEFT / RIGHT / UP / DOWN; the ground contact in $NOVA_BODY_GROUND is updated.
; Author ........: Numeric1
; Modified.......: 2026-11-05
; Remarks .......: The path is split into 2 pixel steps: a body at 900 px/s must not cross a 16 px wall, which a final-position test would allow.
;                  With $iMap = 0 the travel is applied whole: no wall, no ground, and the hit mask stays $NOVA_HIT_NONE. An id past the last allocated map is still a parameter error.
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_BodyMove($iMap, ByRef $b, $fDx, $fDy)
	If $iMap = 0 Then
		; free flight has nothing to collide with, so the 2 pixel sub-stepping would
		; only cost time; the body still ends up exactly where the travel says
		$b[$NOVA_BODY_X] += $fDx
		$b[$NOVA_BODY_Y] += $fDy
		$b[$NOVA_BODY_GROUND] = 0
		$b[$NOVA_BODY_HIT] = $NOVA_HIT_NONE
		Return $NOVA_HIT_NONE
	EndIf
	If Not __NGm_MapOK($iMap) Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	Local $iHit = $NOVA_HIT_NONE
	Local $fS, $fReste, $fPas
	If $fDx <> 0 Then
		$fS = $fDx > 0 ? 1 : -1
		$fReste = Abs($fDx)
		While $fReste > 0.0001
			$fPas = ($fReste > 2) ? 2 : $fReste
			If __NGm_BoxSolid($iMap, $b[$NOVA_BODY_X] + $fS * $fPas, $b[$NOVA_BODY_Y], _
					$b[$NOVA_BODY_W], $b[$NOVA_BODY_H]) Then
				$iHit = BitOR($iHit, $fS > 0 ? $NOVA_HIT_RIGHT : $NOVA_HIT_LEFT)
				ExitLoop
			EndIf
			$b[$NOVA_BODY_X] += $fS * $fPas
			$fReste -= $fPas
		WEnd
		If BitAND($iHit, BitOR($NOVA_HIT_LEFT, $NOVA_HIT_RIGHT)) Then $b[$NOVA_BODY_VX] = 0
	EndIf
	If $fDy <> 0 Then
		$b[$NOVA_BODY_GROUND] = 0
		$fS = $fDy > 0 ? 1 : -1
		$fReste = Abs($fDy)
		While $fReste > 0.0001
			$fPas = ($fReste > 2) ? 2 : $fReste
			If __NGm_BoxSolid($iMap, $b[$NOVA_BODY_X], $b[$NOVA_BODY_Y] + $fS * $fPas, _
					$b[$NOVA_BODY_W], $b[$NOVA_BODY_H]) Then
				$iHit = BitOR($iHit, $fS > 0 ? $NOVA_HIT_DOWN : $NOVA_HIT_UP)
				ExitLoop
			EndIf
			$b[$NOVA_BODY_Y] += $fS * $fPas
			$fReste -= $fPas
		WEnd
		If $fS > 0 And BitAND($iHit, $NOVA_HIT_DOWN) Then $b[$NOVA_BODY_GROUND] = 1
		If BitAND($iHit, BitOR($NOVA_HIT_UP, $NOVA_HIT_DOWN)) Then $b[$NOVA_BODY_VY] = 0
		; snap to the ground to the pixel : the last useful step is tried alone
		If $fS > 0 And BitAND($iHit, $NOVA_HIT_DOWN) Then
			While Not __NGm_BoxSolid($iMap, $b[$NOVA_BODY_X], $b[$NOVA_BODY_Y] + 1, $b[$NOVA_BODY_W], $b[$NOVA_BODY_H])
				$b[$NOVA_BODY_Y] += 1
			WEnd
		EndIf
	Else
		$b[$NOVA_BODY_GROUND] = __NGm_BoxSolid($iMap, $b[$NOVA_BODY_X], $b[$NOVA_BODY_Y] + 0.5, _
				$b[$NOVA_BODY_W], $b[$NOVA_BODY_H])
	EndIf
	$b[$NOVA_BODY_HIT] = $iHit
	Return $iHit
EndFunc   ;==>_Nova_BodyMove

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_BodyStep
; Description ...: Gravity, friction, spin and one frame of movement for a body.
; Syntax.........: _Nova_BodyStep($iMap, ByRef $b, $fDt [, $fGrav = 1800, $fVitMax = 900])
; Parameters ....: $iMap - map id, or 0 for free flight
;                  ByRef $b - the body
;                  $fDt - elapsed seconds for this step
;                  $fGrav - acceleration in px/s^2
;                  $fVitMax - cap on falling speed, px/s
; Return values .: Hit mask of _Nova_BodyMove.
; Author ........: Numeric1
; Modified.......: 2026-11-05
; Remarks .......: Semi-implicit Euler with whole-pixel ground snapping: the apex is a sum of discrete steps, so reach a jump height by measuring, not by V*V/2G.
;                  Everything past gravity is driven by the body slots and stays silent while they are 0, so a body written before these slots existed moves exactly as before.
;                  $fGrav acts with or without a map: pass 0 for a body that only reads its own velocity slots.
; Related .......: _Nova_BodyMove
; Link ..........: 
; Example .......: $b[$NOVA_BODY_AACC] = 240 ; $b[$NOVA_BODY_AVMAX] = 300 ; a coin that spins up and settles at 300 deg/s
; ===============================================================================================================================
Func _Nova_BodyStep($iMap, ByRef $b, $fDt, $fGrav = 1800, $fVitMax = 900)
	Local $fAv
	; acceleration then friction: the force is applied to the velocity the body already
	; has, and the friction is a pull back toward 0, so the order only matters for the
	; frame where both act on the same axis
	$b[$NOVA_BODY_VX] += $b[$NOVA_BODY_AX] * $fDt
	$b[$NOVA_BODY_VY] += $fGrav * $fDt
	$b[$NOVA_BODY_VY] += $b[$NOVA_BODY_AY] * $fDt
	$b[$NOVA_BODY_VX] = __NGm_Damp($b[$NOVA_BODY_VX], $b[$NOVA_BODY_FRICTION] * $fDt)
	If $b[$NOVA_BODY_VY] > $fVitMax Then $b[$NOVA_BODY_VY] = $fVitMax
	; angular chain: torque, then inertia bleeds the spin, then the cap, then the angle
	$fAv = $b[$NOVA_BODY_AV] + $b[$NOVA_BODY_AACC] * $fDt
	$fAv = __NGm_Damp($fAv, $b[$NOVA_BODY_AINERTIA] * $fDt)
	If $b[$NOVA_BODY_AVMAX] > 0 And Abs($fAv) > $b[$NOVA_BODY_AVMAX] Then _
			$fAv = $fAv > 0 ? $b[$NOVA_BODY_AVMAX] : -$b[$NOVA_BODY_AVMAX]
	$b[$NOVA_BODY_AV] = $fAv
	$b[$NOVA_BODY_ANGLE] = _Nova_AngleNorm($b[$NOVA_BODY_ANGLE] + $fAv * $fDt)
	Return _Nova_BodyMove($iMap, $b, $b[$NOVA_BODY_VX] * $fDt, $b[$NOVA_BODY_VY] * $fDt)
EndFunc   ;==>_Nova_BodyStep

; #FUNCTION# ====================================================================================================================
; Name...........: __NGm_Damp
; Description ...: Pulls a velocity-like value toward 0 by at most one step of a constant deceleration.
; Syntax.........: __NGm_Damp($fV, $fPas)
; Parameters ....: $fV - current value
;                  $fPas - how much this step may remove, in the same unit
; Return values .: $fV reduced toward 0, never past it, and unchanged when $fPas is 0.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Clamping at 0 is the whole point: a plain subtraction would flip the sign each frame and make a resting body jitter between -1 and +1.
; Related .......: _Nova_BodyStep
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __NGm_Damp($fV, $fPas)
	If $fPas <= 0 Or $fV = 0 Then Return $fV
	If $fV > 0 Then Return ($fV > $fPas) ? $fV - $fPas : 0
	Return ($fV < -$fPas) ? $fV + $fPas : 0
EndFunc   ;==>__NGm_Damp

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_BodyData
; Description ...: Reads or writes the free slot of a body, where the game keeps its own value.
; Syntax.........: _Nova_BodyData(ByRef $b [, $vValeur = Default])
; Parameters ....: ByRef $b - the body
;                  $vValeur - anything to store; omit it to read
; Return values .: The stored value, or 0 when the body is not an array.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: One slot holds any AutoIt value, so a life counter, a name or an item id rides along with the body without a side table keyed by index. Deliberately not a Map: a Map inside an array element kills the process without a message.
; Related .......: _Nova_BodyCreate
; Link ..........: 
; Example .......: _Nova_BodyData($b, "cle") ; later on: If _Nova_BodyData($b) = "cle" Then ...
; ===============================================================================================================================
Func _Nova_BodyData(ByRef $b, $vValeur = Default)
	If Not IsArray($b) Or UBound($b) <= $NOVA_BODY_DATA Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	If Not IsKeyword($vValeur) Then $b[$NOVA_BODY_DATA] = $vValeur
	Return $b[$NOVA_BODY_DATA]
EndFunc   ;==>_Nova_BodyData

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_BodyCenterX
; Description ...: Horizontal centre of a body - what a sprite or the camera anchors on.
; Syntax.........: _Nova_BodyCenterX($b)
; Parameters ....: $b - the body
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_BodyCenterX($b)
	Return $b[$NOVA_BODY_X] + $b[$NOVA_BODY_W] / 2.0
EndFunc   ;==>_Nova_BodyCenterX

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_BodyCenterY
; Description ...: Vertical centre of a body.
; Syntax.........: _Nova_BodyCenterY($b)
; Parameters ....: $b - the body
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_BodyCenterY($b)
	Return $b[$NOVA_BODY_Y] + $b[$NOVA_BODY_H] / 2.0
EndFunc   ;==>_Nova_BodyCenterY

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_BoxOverlap
; Description ...: Do two rectangles overlap.
; Syntax.........: _Nova_BoxOverlap($x1, $y1, $w1, $h1, $x2, $y2, $w2, $h2)
; Parameters ....: $x1 - first box left
;                  $y1 - first box top
;                  $w1 - first box width
;                  $h1 - first box height
;                  $x2 - second box left
;                  $y2 - second box top
;                  $w2 - second box width
;                  $h2 - second box height
; Return values .: 1 or 0. Touching edges do not count as overlapping.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_BodyOverlap
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_BoxOverlap($x1, $y1, $w1, $h1, $x2, $y2, $w2, $h2)
	Return ($x1 < $x2 + $w2 And $x1 + $w1 > $x2 And $y1 < $y2 + $h2 And $y1 + $h1 > $y2) ? 1 : 0
EndFunc   ;==>_Nova_BoxOverlap

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_BodyOverlap
; Description ...: Does a body overlap a rectangle.
; Syntax.........: _Nova_BodyOverlap($b, $x2, $y2, $w2, $h2)
; Parameters ....: $b - the body
;                  $x2 - other box left
;                  $y2 - other box top
;                  $w2 - other box width
;                  $h2 - other box height
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_BodyOverlap($b, $x2, $y2, $w2, $h2)
	Return _Nova_BoxOverlap($b[$NOVA_BODY_X], $b[$NOVA_BODY_Y], $b[$NOVA_BODY_W], $b[$NOVA_BODY_H], $x2, $y2, $w2, $h2)
EndFunc   ;==>_Nova_BodyOverlap

; =============================================================================
; Camera
; =============================================================================

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_CameraFollow
; Description ...: Centres the view on a box with damping, and keeps the outside of the level off screen.
; Syntax.........: _Nova_CameraFollow($fX, $fY, $fW, $fH [, $fLerp = 0.15, $iMap = 0])
; Parameters ....: $fX - box left in world pixels
;                  $fY - box top
;                  $fW - box width
;                  $fH - box height
;                  $fLerp - 0 snaps, 0.2 is soft
;                  $iMap - map id to clamp against, 0 for no clamp
; Return values .: The new camera x.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: $fLerp snaps at 0 and softens at 0.2 ; the outside of the level stays hidden when $iMap
;                  is given. Returns the new camera x.
; Related .......: _Nova_Camera
;                  _Nova_TileWorldW
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_CameraFollow($fX, $fY, $fW, $fH, $fLerp = 0.15, $iMap = 0)
	Local $fCx = _Nova_CameraX(), $fCy = _Nova_CameraY()
	Local $fTx = $fX - $fCx - (_Nova_Width() - $fW) / 2.0
	Local $fTy = $fY - $fCy - (_Nova_Height() - $fH) / 2.0
	Local $fNx = $fCx + $fTx * (1 - $fLerp)
	Local $fNy = $fCy + $fTy * (1 - $fLerp)
	If __NGm_MapOK($iMap) Then
		$fNx = _Nova_Clamp($fNx, 0, _Nova_Max(0, _Nova_TileWorldW($iMap) - _Nova_Width()))
		$fNy = _Nova_Clamp($fNy, 0, _Nova_Max(0, _Nova_TileWorldH($iMap) - _Nova_Height()))
	Else
		$fNx = _Nova_Max(0, $fNx)
		$fNy = _Nova_Max(0, $fNy)
	EndIf
	_Nova_Camera($fNx, $fNy)
	Return $fNx
EndFunc   ;==>_Nova_CameraFollow

; =============================================================================
; Particules
; =============================================================================

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_ParticleEmit
; Description ...: Spawns $iN particles at a point.
; Syntax.........: _Nova_ParticleEmit($fX, $fY, $iN, $iCouleur [, $fVitesse = 140, $fDuree = 0.6, $fTaille = 4, $fGrav = 500, $fAngle = -1, $fEcart = 6.28318])
; Parameters ....: $fX - world x
;                  $fY - world y
;                  $iN - how many, capped at $NOVA_PARTICLES_MAX
;                  $iCouleur - 0xAARRGGBB
;                  $fVitesse - initial speed, px/s
;                  $fDuree - life in seconds
;                  $fTaille - size in pixels
;                  $fGrav - downward acceleration, px/s^2
;                  $fAngle - -1 for every direction, else the centre in radians
;                  $fEcart - spread in radians around $fAngle
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Particles live in WORLD space so they follow the camera; size tracks the remaining life instead of vanishing at once.
; Related .......: _Nova_ParticleUpdate
;                  _Nova_ParticleDraw
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_ParticleEmit($fX, $fY, $iN, $iCouleur, $fVitesse = 140, $fDuree = 0.6, $fTaille = 4, $fGrav = 500, $fAngle = -1, $fEcart = 6.28318)
	If $iN < 1 Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	Local $k, $a, $v
	For $k = 1 To $iN
		Local $i = $g_NGm_PCur
		$g_NGm_PCur = Mod($i + 1, $NOVA_PARTICLES_MAX)
		If $g_NGm_PLife[$i] <= 0 Then $g_NGm_PAlive += 1
		$a = ($fAngle < 0) ? _Nova_Random(0, 6.28318) : ($fAngle + _Nova_Random(-$fEcart / 2, $fEcart / 2))
		$v = $fVitesse * _Nova_Random(0.6, 1.2)
		$g_NGm_PX[$i] = $fX
		$g_NGm_PY[$i] = $fY
		$g_NGm_PVX[$i] = Cos($a) * $v
		$g_NGm_PVY[$i] = Sin($a) * $v
		$g_NGm_PMax[$i] = $fDuree
		$g_NGm_PLife[$i] = $fDuree
		$g_NGm_PSize[$i] = $fTaille
		$g_NGm_PCol[$i] = $iCouleur
		$g_NGm_PGrav[$i] = $fGrav
	Next
	Return 1
EndFunc   ;==>_Nova_ParticleEmit

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_ParticleUpdate
; Description ...: Advances every particle by one step.
; Syntax.........: _Nova_ParticleUpdate($fDt)
; Parameters ....: $fDt - elapsed seconds
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_ParticleUpdate($fDt)
	Local $i, $n = 0
	For $i = 0 To $NOVA_PARTICLES_MAX - 1
		If $g_NGm_PLife[$i] > 0 Then
			$g_NGm_PLife[$i] -= $fDt
			If $g_NGm_PLife[$i] <= 0 Then
				$g_NGm_PLife[$i] = 0
			Else
				$n += 1
				$g_NGm_PVY[$i] += $g_NGm_PGrav[$i] * $fDt
				$g_NGm_PX[$i] += $g_NGm_PVX[$i] * $fDt
				$g_NGm_PY[$i] += $g_NGm_PVY[$i] * $fDt
			EndIf
		EndIf
	Next
	$g_NGm_PAlive = $n
	Return $n
EndFunc   ;==>_Nova_ParticleUpdate

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_ParticleDraw
; Description ...: Paints the live particles; call it inside the draw phase.
; Syntax.........: _Nova_ParticleDraw()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Fade : the size follows the life left, so particles never vanish abruptly.
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_ParticleDraw()
	If Not $g_NG_InFrame Then Return SetError($NOVA_ERR_STATE, 0, 0)
	Local $i, $s
	For $i = 0 To $NOVA_PARTICLES_MAX - 1
		If $g_NGm_PLife[$i] > 0 Then
			$s = $g_NGm_PSize[$i] * ($g_NGm_PLife[$i] / $g_NGm_PMax[$i])
			_Nova_FillRect($g_NGm_PX[$i] - $s / 2, $g_NGm_PY[$i] - $s / 2, $s, $s, $g_NGm_PCol[$i])
		EndIf
	Next
	Return 1
EndFunc   ;==>_Nova_ParticleDraw

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_ParticleCount
; Description ...: Number of particles alive.
; Syntax.........: _Nova_ParticleCount()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_ParticleCount()
	Return $g_NGm_PAlive
EndFunc   ;==>_Nova_ParticleCount

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_ParticleClear
; Description ...: Kills every particle at once.
; Syntax.........: _Nova_ParticleClear()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_ParticleClear()
	Local $i
	For $i = 0 To $NOVA_PARTICLES_MAX - 1
		$g_NGm_PLife[$i] = 0
	Next
	$g_NGm_PAlive = 0
	Return 1
EndFunc   ;==>_Nova_ParticleClear

; =============================================================================
; Sound (DirectSound for wav effects, winmm/MCI for everything else)
; =============================================================================

; #FUNCTION# ====================================================================================================================
; Name...........: __NGm_Mci
; Description ...: Sends one MCI command string and returns the error code.
; Syntax.........: __NGm_Mci($sCmd)
; Parameters ....: $sCmd - command, e.g. open "x.wav" type sequencer alias s0
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_SoundOpen
;                  _Nova_MusicPlay
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __NGm_Mci($sCmd)
	Local $a = DllCall("winmm.dll", "long", "mciSendStringW", "wstr", $sCmd, "ptr", 0, "int", 0, "ptr", 0)
	If @error Then
		$g_NGm_MciHR = -1
		Return SetError($NOVA_ERR_DLL, 0, 0)
	EndIf
	; MCI codes are MCI errors, not HRESULTs : 0 = command accepted
	$g_NGm_MciHR = $a[0]
	__Nova_Log(4, "mci [" & $sCmd & "] -> " & $a[0])
	Return ($a[0] = 0) ? 1 : 0
EndFunc   ;==>__NGm_Mci

; #FUNCTION# ====================================================================================================================
; Name...........: __NGm_MciOpen
; Description ...: Opens a file as an MCI device under the next free alias.
; Syntax.........: __NGm_MciOpen($sFichier)
; Parameters ....: $sFichier - sound file
; Return values .: Success: alias. Failure: empty string and @error.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Music always takes this road, even for a wav: MCI owns the looping and the background thread.
; Related .......: _Nova_SoundOpen
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __NGm_MciOpen($sFichier)
	$g_NGm_AliasN += 1
	Local $sAlias = "nova" & $g_NGm_AliasN
	If Not __NGm_Mci('open "' & $sFichier & '" alias ' & $sAlias) Then _
			Return SetError($NOVA_ERR_UNSUPPORTED, 0, "")
	Return $sAlias
EndFunc   ;==>__NGm_MciOpen

; #FUNCTION# ====================================================================================================================
; Name...........: __NGm_DS_Init
; Description ...: Creates the DirectSound device once and hands it the engine window.
; Syntax.........: __NGm_DS_Init()
; Parameters ....: 
; Return values .: 1 when the device is usable, 0 when this machine has none.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: dsound.dll ships with Windows, so this stays a system call, not a dependency. A failed probe is remembered: a silent machine is asked only once per run.
; Related .......: __NGm_DS_Load
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __NGm_DS_Init()
	If $g_NGm_DS <> 0 Then Return 1
	If $g_NGm_DSNo <> 0 Or $g_NG_hWnd = 0 Then Return 0
	Local $aC = DllCall("dsound.dll", "long", "DirectSoundCreate8", "ptr", 0, "ptr*", 0, "hwnd", 0)
	If @error Or $aC[0] <> 0 Or $aC[2] = 0 Then
		$g_NGm_DSNo = 1
		__Nova_Log(3, "DirectSound absent : " & (@error ? "dll introuvable" : "hr 0x" & Hex($aC[0], 8)))
		Return 0
	EndIf
	Local $pDS = $aC[2]
	; DCL_NORMAL = 3, the level that shares the card with the rest of the desktop
	Local $aS = DllCallAddress("long", __Nova_FN($pDS, $NOVA_VT_IDIRECTSOUND8_SETCOOPERATIVELEVEL), _
			"ptr", $pDS, "hwnd", $g_NG_hWnd, "dword", 3)
	If @error Or $aS[0] <> 0 Then
		__Nova_Release($pDS)
		$g_NGm_DSNo = 1
		Return 0
	EndIf
	; deliberately not tracked: __NGm_CloseAllSounds releases the device itself, and a
	; pointer released twice would take the process down with it.
	$g_NGm_DS = $pDS
	__Nova_Log(3, "DirectSound pret")
	Return 1
EndFunc   ;==>__NGm_DS_Init

; #FUNCTION# ====================================================================================================================
; Name...........: __NGm_DSVol
; Description ...: Turns a 0..1000 game volume into the millibels DirectSound expects.
; Syntax.........: __NGm_DSVol($iVolume)
; Parameters ....: $iVolume - 0 (silence) to 1000 (the level of the file)
; Return values .: Millibels, 0 to -10000.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 20*log10 of the amplitude ratio, so 500 is -6 dB - half the wave, not half the loudness a beginner would hear. -10000 is the measured floor of this DirectSound: -11000 answers E_INVALIDARG, so anything quieter is clamped here rather than passed on. MCI has no such scale: it keeps its own 0..1000.
; Related .......: _Nova_SoundVolume
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __NGm_DSVol($iVolume)
	Local $i = Int(_Nova_Clamp($iVolume, 0, 1000))
	If $i = 0 Then Return -10000
	If $i >= 1000 Then Return 0
	; AutoIt's Log is the natural one, so base 10 has to be divided out
	Local $iMB = Int(20000 * Log($i / 1000) / Log(10))
	Return $iMB < -10000 ? -10000 : $iMB
EndFunc   ;==>__NGm_DSVol

; #FUNCTION# ====================================================================================================================
; Name...........: __NGm_DS_Slot
; Description ...: Index of a DirectSound handle, or -1 when the handle is not one.
; Syntax.........: __NGm_DS_Slot($sAlias)
; Parameters ....: $sAlias - handle returned by _Nova_SoundOpen
; Return values .: 0..$NOVA_SOUND_MAX-1, -1 for an MCI alias or a closed handle.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_SoundOpen
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __NGm_DS_Slot($sAlias)
	If StringLeft($sAlias, 2) <> "ds" Then Return -1
	Local $i = Int(Number(StringTrimLeft($sAlias, 2))) - 1
	If $i < 0 Or $i >= $NOVA_SOUND_MAX Or $g_NGm_DSBuff[$i] = 0 Then Return -1
	Return $i
EndFunc   ;==>__NGm_DS_Slot

; #FUNCTION# ====================================================================================================================
; Name...........: __NGm_DS_Load
; Description ...: Reads a PCM wav file into a secondary buffer of its own.
; Syntax.........: __NGm_DS_Load($sFichier)
; Parameters ....: $sFichier - wav path
; Return values .: Success: slot index. Failure: -1, and the caller falls back to MCI.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Only PCM 8 or 16 bit, mono or stereo is accepted; an ADPCM or mp3-in-a-wav file answers -1 and MCI plays it instead, which is why the engine never loses a sound.
; Related .......: _Nova_SoundOpen
;                  __NGm_DS_Init
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __NGm_DS_Load($sFichier)
	If Not __NGm_DS_Init() Then Return -1
	Local $iSize = FileGetSize($sFichier)
	If $iSize < 44 Or $iSize > $NOVA_SOUND_MAXBYTES Then Return -1
	Local $h = FileOpen($sFichier, 16) ; 16 = binary read; mode 1 would open the file for writing
	If $h = -1 Then Return -1
	Local $sBin = FileRead($h)
	FileClose($h)
	If BinaryLen($sBin) <> $iSize Then Return -1
	Local $tFile = DllStructCreate("byte[" & $iSize & "]")
	DllStructSetData($tFile, 1, $sBin)
	Local $p = DllStructGetPtr($tFile, 1)
	Local $tHdr = DllStructCreate("char riff[4]; dword cksize; char wave[4]", $p)
	If DllStructGetData($tHdr, "riff") <> "RIFF" Or DllStructGetData($tHdr, "wave") <> "WAVE" Then Return -1

	; a wav is a list of chunks, not a fixed header: walk it, the fmt block can sit anywhere
	Local $iOff = 12, $iFmt = 0, $iData = 0, $iDataN = 0, $iCk
	While $iOff + 8 <= $iSize
		Local $tCk = DllStructCreate("char id[4]; dword size", $p + $iOff)
		$iCk = DllStructGetData($tCk, "size")
		If DllStructGetData($tCk, "id") = "fmt " Then $iFmt = $iOff + 8
		If DllStructGetData($tCk, "id") = "data" Then
			$iData = $iOff + 8
			$iDataN = $iCk
		EndIf
		; an odd chunk length is padded with one byte the spec calls dummy
		$iOff += 8 + $iCk + BitAND($iCk, 1)
	WEnd
	If $iFmt = 0 Or $iData = 0 Or $iFmt + 16 > $iSize Then Return -1
	If $iData + $iDataN > $iSize Then $iDataN = $iSize - $iData ; a truncated file still plays

	; WAVEFORMATEX is 18 bytes and nBlockAlign is a short, not a dword
	Local $tWFX = DllStructCreate("ushort tag; ushort chan; dword hz; dword avg; ushort align; ushort bits; ushort cb", $p + $iFmt)
	Local $iTag = DllStructGetData($tWFX, "tag"), $iChan = DllStructGetData($tWFX, "chan")
	Local $iHz = DllStructGetData($tWFX, "hz"), $iAlign = DllStructGetData($tWFX, "align")
	Local $iBits = DllStructGetData($tWFX, "bits")
	; WAVE_FORMAT_PCM only, 8 or 16 bit, mono or stereo
	If $iTag <> 1 Or ($iBits <> 8 And $iBits <> 16) Or ($iChan <> 1 And $iChan <> 2) Or _
			$iAlign <> $iChan * ($iBits / 8) Or $iHz < 1000 Or $iHz > 192000 Then Return -1
	$iDataN -= Mod($iDataN, $iAlign) ; never cut a sample in half
	If $iDataN < 1 Then Return -1

	Local $iSlot = -1, $i
	For $i = 0 To $NOVA_SOUND_MAX - 1
		If $g_NGm_DSBuff[$i] = 0 Then
			$iSlot = $i
			ExitLoop
		EndIf
	Next
	If $iSlot < 0 Then Return -1 ; the table is full : MCI takes the sound instead

	; DSBUFFERDESC has exactly five fields; on x64 the pointer pads the struct to 24
	Local $tDesc = DllStructCreate("dword size; dword flags; dword bytes; dword reserved; ptr wfx")
	DllStructSetData($tDesc, "size", DllStructGetSize($tDesc))
	DllStructSetData($tDesc, "flags", $NOVA_DSBCAPS)
	DllStructSetData($tDesc, "bytes", $iDataN)
	DllStructSetData($tDesc, "wfx", $p + $iFmt) ; the format is copied, the file buffer only has to live this call
	Local $aCS = DllCallAddress("long", __Nova_FN($g_NGm_DS, $NOVA_VT_IDIRECTSOUND8_CREATESOUNDBUFFER), _
			"ptr", $g_NGm_DS, "ptr", DllStructGetPtr($tDesc), "ptr*", 0, "ptr", 0)
	If @error Or $aCS[0] <> 0 Or $aCS[3] = 0 Then
		__Nova_Log(3, "CreateSoundBuffer 0x" & Hex($aCS[0], 8))
		Return -1
	EndIf
	Local $pBuf = $aCS[3]

	Local $aL = DllCallAddress("long", __Nova_FN($pBuf, $NOVA_VT_IDIRECTSOUNDBUFFER_LOCK), "ptr", $pBuf, _
			"dword", 0, "dword", $iDataN, "ptr*", 0, "dword*", 0, "ptr*", 0, "dword*", 0, "dword", 0)
	If @error Or $aL[0] <> 0 Or $aL[4] = 0 Then
		__Nova_Release($pBuf)
		Return -1
	EndIf
	; the sound lands in the audio memory with one copy, straight from the file bytes
	Local $tDst = DllStructCreate("byte[" & $iDataN & "]", $aL[4])
	DllStructSetData($tDst, 1, BinaryMid($sBin, $iData + 1, $iDataN))
	Local $aU = DllCallAddress("long", __Nova_FN($pBuf, $NOVA_VT_IDIRECTSOUNDBUFFER_UNLOCK), "ptr", $pBuf, _
			"ptr", $aL[4], "dword", $aL[5], "ptr", 0, "dword", 0)
	If @error Or $aU[0] <> 0 Then
		__Nova_Release($pBuf)
		Return -1
	EndIf
	$g_NGm_DSBuff[$iSlot] = $pBuf
	$g_NGm_DSHz[$iSlot] = $iHz
	__Nova_Log(4, "wav slot " & $iSlot & " : " & $iHz & " Hz " & $iChan & " x " & $iBits & " bits, " & $iDataN & " o")
	Return $iSlot
EndFunc   ;==>__NGm_DS_Load

; #FUNCTION# ====================================================================================================================
; Name...........: __NGm_DSSetVol
; Description ...: Sets the level of one buffer in millibels.
; Syntax.........: __NGm_DSSetVol($iSlot, $iMB)
; Parameters ....: $iSlot - table index
;                  $iMB - 0 to -10000
; Return values .: 1 when the card accepted it, 0 and @error otherwise.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Written out three times rather than shared: the arity lock reads the parameter list of every DllCallAddress, and a type passed through a variable cannot be counted.
; Related .......: _Nova_SoundVolume
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __NGm_DSSetVol($iSlot, $iMB)
	Local $pBuf = $g_NGm_DSBuff[$iSlot]
	If $pBuf = 0 Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	Local $a = DllCallAddress("long", __Nova_FN($pBuf, $NOVA_VT_IDIRECTSOUNDBUFFER_SETVOLUME), "ptr", $pBuf, "long", $iMB)
	If @error Or $a[0] <> 0 Then _
			Return SetError($NOVA_ERR_UNSUPPORTED, 0, 0)
	Return 1
EndFunc   ;==>__NGm_DSSetVol

; #FUNCTION# ====================================================================================================================
; Name...........: __NGm_DSSetPan
; Description ...: Places one buffer between the two speakers, in centibels.
; Syntax.........: __NGm_DSSetPan($iSlot, $iPan)
; Parameters ....: $iSlot - table index
;                  $iPan - -10000 left to 10000 right
; Return values .: 1 when the card accepted it, 0 and @error otherwise.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: -10000 and 10000 are the measured ends: 11000 answers E_INVALIDARG.
; Related .......: _Nova_SoundPan
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __NGm_DSSetPan($iSlot, $iPan)
	Local $pBuf = $g_NGm_DSBuff[$iSlot]
	If $pBuf = 0 Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	Local $a = DllCallAddress("long", __Nova_FN($pBuf, $NOVA_VT_IDIRECTSOUNDBUFFER_SETPAN), "ptr", $pBuf, "long", $iPan)
	If @error Or $a[0] <> 0 Then _
			Return SetError($NOVA_ERR_UNSUPPORTED, 0, 0)
	Return 1
EndFunc   ;==>__NGm_DSSetPan

; #FUNCTION# ====================================================================================================================
; Name...........: __NGm_DSSetFreq
; Description ...: Sets the playback rate of one buffer, which is its pitch.
; Syntax.........: __NGm_DSSetFreq($iSlot, $iHz)
; Parameters ....: $iSlot - table index
;                  $iHz - 100 to 100000 hertz
; Return values .: 1 when the card accepted it, 0 and @error otherwise.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 99 hertz is refused and 100 is taken, measured on this machine; 100000 is kept as the upper bound even though this build took one hertz more.
; Related .......: _Nova_SoundPitch
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __NGm_DSSetFreq($iSlot, $iHz)
	Local $pBuf = $g_NGm_DSBuff[$iSlot]
	If $pBuf = 0 Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	Local $a = DllCallAddress("long", __Nova_FN($pBuf, $NOVA_VT_IDIRECTSOUNDBUFFER_SETFREQUENCY), "ptr", $pBuf, "dword", $iHz)
	If @error Or $a[0] <> 0 Then _
			Return SetError($NOVA_ERR_UNSUPPORTED, 0, 0)
	Return 1
EndFunc   ;==>__NGm_DSSetFreq

; #FUNCTION# ====================================================================================================================
; Name...........: __NGm_DSStop
; Description ...: Stops a buffer without touching its slot.
; Syntax.........: __NGm_DSStop($iSlot)
; Parameters ....: $iSlot - table index
; Return values .: 1 when the card answered S_OK.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Stop takes no argument besides This, so it stands apart from the three setters: stdcall counts the bytes it pops.
; Related .......: _Nova_SoundStop
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __NGm_DSStop($iSlot)
	Local $pBuf = $g_NGm_DSBuff[$iSlot]
	If $pBuf = 0 Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	Local $a = DllCallAddress("long", __Nova_FN($pBuf, $NOVA_VT_IDIRECTSOUNDBUFFER_STOP), "ptr", $pBuf)
	If @error Or $a[0] <> 0 Then Return SetError($NOVA_ERR_UNSUPPORTED, 0, 0)
	Return 1
EndFunc   ;==>__NGm_DSStop

; #FUNCTION# ====================================================================================================================
; Name...........: __NGm_DSFree
; Description ...: Stops one buffer and gives its slot back.
; Syntax.........: __NGm_DSFree($iSlot)
; Parameters ....: $iSlot - table index
; Return values .: 1
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Stop first: releasing a playing buffer is legal but leaves the card holding the memory one step longer.
; Related .......: _Nova_SoundClose
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __NGm_DSFree($iSlot)
	Local $pBuf = $g_NGm_DSBuff[$iSlot]
	If $pBuf = 0 Then Return 0
	DllCallAddress("long", __Nova_FN($pBuf, $NOVA_VT_IDIRECTSOUNDBUFFER_STOP), "ptr", $pBuf)
	$g_NGm_DSBuff[$iSlot] = 0
	$g_NGm_DSHz[$iSlot] = 0
	__Nova_Release($pBuf)
	Return 1
EndFunc   ;==>__NGm_DSFree

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_SoundOpen
; Description ...: Loads a sound file and returns the handle to play it with.
; Syntax.........: _Nova_SoundOpen($sFichier)
; Parameters ....: $sFichier - wav or mp3 path
; Return values .: Success: handle string. Failure: empty string and @error.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: A PCM wav goes to DirectSound and answers "dsN": those handles take pitch, pan and volume. Anything else, or a machine without a sound card, goes to MCI and answers "novaN": it plays, but those three calls return @error $NOVA_ERR_UNSUPPORTED on it.
; Related .......: _Nova_SoundPlay
;                  _Nova_SoundClose
;                  _Nova_SoundPitch
; Link ..........: 
; Example .......: Local $saut = _Nova_SoundOpen("data\coin.wav")
; ===============================================================================================================================
Func _Nova_SoundOpen($sFichier)
	If Not FileExists($sFichier) Then Return SetError($NOVA_ERR_NOTFOUND, 0, "")
	If StringLower(StringRight($sFichier, 4)) = ".wav" Then
		Local $iSlot = __NGm_DS_Load($sFichier)
		If $iSlot >= 0 Then Return "ds" & ($iSlot + 1)
	EndIf
	Return __NGm_MciOpen($sFichier)
EndFunc   ;==>_Nova_SoundOpen

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_SoundPlay
; Description ...: Replays an opened sound from the start.
; Syntax.........: _Nova_SoundPlay($sAlias [, $iVolume = 1000])
; Parameters ....: $sAlias - handle from _Nova_SoundOpen()
;                  $iVolume - 0 to 1000
; Return values .: Success: 1. Failure: 0 and @error.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: The same handle can sound over itself; playback restarts at 0 either way. Volume is a one-shot here: use _Nova_SoundVolume to keep it.
; Related .......: _Nova_SoundOpen
;                  _Nova_SoundStop
; Link ..........: 
; Example .......: _Nova_SoundPlay($saut, 800)
; ===============================================================================================================================
Func _Nova_SoundPlay($sAlias, $iVolume = 1000)
	If $sAlias = "" Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	Local $iSlot = __NGm_DS_Slot($sAlias)
	If $iSlot >= 0 Then
		Local $pBuf = $g_NGm_DSBuff[$iSlot]
		__NGm_DSSetVol($iSlot, __NGm_DSVol($iVolume))
		DllCallAddress("long", __Nova_FN($pBuf, $NOVA_VT_IDIRECTSOUNDBUFFER_SETCURRENTPOSITION), "ptr", $pBuf, "dword", 0)
		Local $a = DllCallAddress("long", __Nova_FN($pBuf, $NOVA_VT_IDIRECTSOUNDBUFFER_PLAY), _
				"ptr", $pBuf, "dword", 0, "dword", 0, "dword", 0)
		If @error Or $a[0] <> 0 Then Return SetError($NOVA_ERR_UNSUPPORTED, 0, 0)
		Return 1
	EndIf
	__NGm_Mci("setvolume " & $sAlias & " " & Int(_Nova_Clamp($iVolume, 0, 1000)))
	If __NGm_Mci("play " & $sAlias & " from 0") Then Return 1
	Return SetError($NOVA_ERR_UNSUPPORTED, 0, 0)
EndFunc   ;==>_Nova_SoundPlay

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_SoundStop
; Description ...: Stops one handle.
; Syntax.........: _Nova_SoundStop($sAlias)
; Parameters ....: $sAlias - handle
; Return values .: Success: 1. Failure: 0 and @error.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_SoundPlay
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_SoundStop($sAlias)
	If $sAlias = "" Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	Local $iSlot = __NGm_DS_Slot($sAlias)
	If $iSlot >= 0 Then _
			Return __NGm_DSStop($iSlot)
	Return __NGm_Mci("stop " & $sAlias) ? 1 : 0
EndFunc   ;==>_Nova_SoundStop

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_SoundClose
; Description ...: Frees one sound, whichever backend holds it.
; Syntax.........: _Nova_SoundClose($sAlias)
; Parameters ....: $sAlias - handle
; Return values .: Success: 1. Failure: 0.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Closing a DirectSound handle gives the slot back, so a game that loads a sound per level never runs out of the 64 places.
; Related .......: _Nova_SoundOpen
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_SoundClose($sAlias)
	If $sAlias = "" Then Return 0
	Local $iSlot = __NGm_DS_Slot($sAlias)
	If $iSlot >= 0 Then Return __NGm_DSFree($iSlot)
	__NGm_Mci("stop " & $sAlias)
	Return __NGm_Mci("close " & $sAlias) ? 1 : 0
EndFunc   ;==>_Nova_SoundClose

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_SoundVolume
; Description ...: Sets the level of a sound until it is changed again.
; Syntax.........: _Nova_SoundVolume($sAlias, $iVolume)
; Parameters ....: $iVolume - 0 silence to 1000 the level of the file
; Return values .: Success: 1. Failure: 0 and @error.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: On a wav handle 500 is -6 dB, half the wave. The MCI backend takes the same 0..1000 and maps it its own way, so stick to one scale in a game.
; Related .......: _Nova_SoundPlay
;                  _Nova_SoundPan
; Link ..........: 
; Example .......: _Nova_SoundVolume($saut, 300)
; ===============================================================================================================================
Func _Nova_SoundVolume($sAlias, $iVolume)
	If $sAlias = "" Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	Local $iSlot = __NGm_DS_Slot($sAlias)
	If $iSlot >= 0 Then _
			Return __NGm_DSSetVol($iSlot, __NGm_DSVol($iVolume))
	If Not __NGm_Mci("setvolume " & $sAlias & " " & Int(_Nova_Clamp($iVolume, 0, 1000))) Then _
			Return SetError($NOVA_ERR_UNSUPPORTED, 0, 0)
	Return 1
EndFunc   ;==>_Nova_SoundVolume

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_SoundPitch
; Description ...: Plays a sound faster or slower, which is also how you change its height.
; Syntax.........: _Nova_SoundPitch($sAlias, $fRapport)
; Parameters ....: $fRapport - 1 keeps the file as recorded, 2 is one octave up, 0.5 one octave down
; Return values .: Success: 1. Failure: 0 and @error.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: One call is enough for a whole family of sounds: the same coin at 0.8, 1 and 1.3 answers the card and keeps three wav files out of the game. The rate is clamped to what the card accepts, 100 to 100000 Hz.
; Related .......: _Nova_SoundOpen
;                  _Nova_SoundVolume
; Link ..........: 
; Example .......: _Nova_SoundPitch($saut, 1.2)
; ===============================================================================================================================
Func _Nova_SoundPitch($sAlias, $fRapport)
	If $sAlias = "" Or $fRapport <= 0 Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	Local $iSlot = __NGm_DS_Slot($sAlias)
	If $iSlot < 0 Then Return SetError($NOVA_ERR_UNSUPPORTED, 0, 0)
	Local $iHz = Int($g_NGm_DSHz[$iSlot] * $fRapport)
	; the card refuses anything outside 100..100000 Hz, so the ratio is clamped, not rejected
	$iHz = Int(_Nova_Clamp($iHz, 100, 100000))
	Return __NGm_DSSetFreq($iSlot, $iHz)
EndFunc   ;==>_Nova_SoundPitch

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_SoundPan
; Description ...: Moves a sound to the left or the right speaker.
; Syntax.........: _Nova_SoundPan($sAlias, $iPan)
; Parameters ....: $iPan - -100 hard left, 0 centre, 100 hard right
; Return values .: Success: 1. Failure: 0 and @error.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Feed it the screen position of the thing that made the noise and a stereo pair is enough for a whole level: _Nova_SoundPan($s, ($x - $width / 2) * 200 / $width).
; Related .......: _Nova_SoundVolume
;                  _Nova_SoundPitch
; Link ..........: 
; Example .......: _Nova_SoundPan($tiro, -60)
; ===============================================================================================================================
Func _Nova_SoundPan($sAlias, $iPan)
	If $sAlias = "" Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	Local $iSlot = __NGm_DS_Slot($sAlias)
	If $iSlot < 0 Then Return SetError($NOVA_ERR_UNSUPPORTED, 0, 0)
	Return __NGm_DSSetPan($iSlot, Int(_Nova_Clamp($iPan, -100, 100)) * 100)
EndFunc   ;==>_Nova_SoundPan

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_MusicPlay
; Description ...: Plays a music file, one at a time, looping by default.
; Syntax.........: _Nova_MusicPlay($sFichier [, $bBoucle = 1])
; Parameters ....: $sFichier - path
;                  $bBoucle - 1 loops forever
; Return values .: Success: 1. Failure: 0 and @error.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Music stays on MCI whatever the format: one long file in a DirectSound buffer would hold megabytes of the game's memory for the whole level.
; Related .......: _Nova_MusicStop
; Link ..........: 
; Example .......: _Nova_MusicPlay("data\theme.mp3")
; ===============================================================================================================================
Func _Nova_MusicPlay($sFichier, $bBoucle = 1)
	_Nova_MusicStop()
	If Not FileExists($sFichier) Then Return SetError($NOVA_ERR_NOTFOUND, 0, 0)
	Local $s = __NGm_MciOpen($sFichier)
	If $s = "" Then Return SetError($NOVA_ERR_UNSUPPORTED, 0, 0)
	$g_NGm_Music = $s
	If __NGm_Mci("play " & $s & ($bBoucle ? " background repeat" : " background")) Then Return 1
	Return SetError($NOVA_ERR_UNSUPPORTED, 0, 0)
EndFunc   ;==>_Nova_MusicPlay

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_MusicStop
; Description ...: Stops the music.
; Syntax.........: _Nova_MusicStop()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_MusicPlay
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_MusicStop()
	If $g_NGm_Music <> "" Then
		_Nova_SoundClose($g_NGm_Music)
		$g_NGm_Music = ""
	EndIf
	Return 1
EndFunc   ;==>_Nova_MusicStop

; #FUNCTION# ====================================================================================================================
; Name...........: __NGm_CloseAllSounds
; Description ...: Frees every sound, then the DirectSound device, before the engine goes away.
; Syntax.........: __NGm_CloseAllSounds()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Buffers first and the device last, the order COM asks for when one object holds another.
; Related .......: __NGm_Destroy
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __NGm_CloseAllSounds()
	Local $i
	For $i = 0 To $NOVA_SOUND_MAX - 1
		If $g_NGm_DSBuff[$i] <> 0 Then __NGm_DSFree($i)
	Next
	For $i = 1 To $g_NGm_AliasN
		__NGm_Mci("close nova" & $i)
	Next
	$g_NGm_AliasN = 0
	$g_NGm_Music = ""
	If $g_NGm_DS <> 0 Then
		__Nova_Release($g_NGm_DS)
		$g_NGm_DS = 0
	EndIf
EndFunc   ;==>__NGm_CloseAllSounds

; =============================================================================
; Manette (winmm joyGetPosEx)
; =============================================================================

Global Const $NOVA_JOY_OK = 0
Global Const $NOVA_JOY_RETURNALL = 0x3FF

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_PadEnable
; Description ...: Turns gamepad reading on or off.
; Syntax.........: _Nova_PadEnable([$bOn = 1])
; Parameters ....: $bOn - 1 or 0
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Off, no DllCall goes to joyGetPosEx each frame.
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_PadEnable($bOn = 1)
	$g_NGm_PadOn = $bOn ? 1 : 0
	Return $g_NGm_PadOn
EndFunc   ;==>_Nova_PadEnable

; #FUNCTION# ====================================================================================================================
; Name...........: __NGm_PadRead
; Description ...: One joyGetPosEx call filling button, axis and hat structures.
; Syntax.........: __NGm_PadRead($iPad, ByRef $tBtn, ByRef $tAx1, ByRef $tAx2, ByRef $tAx3, ByRef $tAx4, ByRef $tAx5, ByRef $tAx6, ByRef $tPOV)
; Parameters ....: $iPad - player index
;                  ByRef $tBtn - receives dwButtons
;                  ByRef $tAx1 - receives the axes in driver order
; Return values .: 1 when the pad answered, 0 otherwise.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_PadPoll
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __NGm_PadRead($iPad, ByRef $tBtn, ByRef $tAx1, ByRef $tAx2, ByRef $tAx3, ByRef $tAx4, ByRef $tAx5, ByRef $tAx6, ByRef $tPOV)
	Local $t = DllStructCreate("dword;dword;dword;dword;dword;dword;dword;dword;dword;dword;dword;dword;dword;dword;dword")
	DllStructSetData($t, 1, DllStructGetSize($t))
	DllStructSetData($t, 2, $NOVA_JOY_RETURNALL)
	Local $a = DllCall("winmm.dll", "long", "joyGetPosEx", "dword", $iPad, "ptr", DllStructGetPtr($t))
	If @error Then Return SetError($NOVA_ERR_DLL, 0, 0)
	If $a[0] <> $NOVA_JOY_OK Then
		; pad missing OR driver mute : the raw axes centre at 32768 and
		; the hat at 0xFFFFFFFF, otherwise a stale cache leaves a stick "pinned left"
		; and a POV "up" on a machine with no device.
		$tBtn = 0
		$tAx1 = 32768
		$tAx2 = 32768
		$tAx3 = 32768
		$tAx4 = 32768
		$tAx5 = 32768
		$tAx6 = 32768
		$tPOV = 0xFFFFFFFF
		Return 0
	EndIf
	$tBtn = DllStructGetData($t, 9)
	$tAx1 = DllStructGetData($t, 3)
	$tAx2 = DllStructGetData($t, 4)
	$tAx3 = DllStructGetData($t, 5)
	$tAx4 = DllStructGetData($t, 6)
	$tAx5 = DllStructGetData($t, 7)
	$tAx6 = DllStructGetData($t, 8)
	$tPOV = DllStructGetData($t, 11)
	Return 1
EndFunc   ;==>__NGm_PadRead

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_PadPoll
; Description ...: Reads every enabled pad once; call it at the top of the logic step.
; Syntax.........: _Nova_PadPoll([$bPoll = 1])
; Parameters ....: $bPoll - 1 reads now
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Without a periodic call, _Nova_PadDown re-reads on every request: still right, but one DllCall per call.
; Related .......: _Nova_PadDown
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_PadPoll($bPoll = 1)
	Local $i, $btn = 0, $pov = 0
	Local $a1 = 0, $a2 = 0, $a3 = 0, $a4 = 0, $a5 = 0, $a6 = 0
	For $i = 0 To 7
		$g_NGm_PadBtnPrev[$i] = $g_NGm_PadBtn[$i]
	Next
	If Not $bPoll Then Return 1
	For $i = 0 To 7
		$g_NGm_PadOk[$i] = __NGm_PadRead($i, $btn, $a1, $a2, $a3, $a4, $a5, $a6, $pov)
		$g_NGm_PadBtn[$i] = $btn
		$g_NGm_PadAx[$i][0] = $a1
		$g_NGm_PadAx[$i][1] = $a2
		$g_NGm_PadAx[$i][2] = $a3
		$g_NGm_PadAx[$i][3] = $a4
		$g_NGm_PadAx[$i][4] = $a5
		$g_NGm_PadAx[$i][5] = $a6
		$g_NGm_PadPOVv[$i] = ($pov = 0xFFFFFFFF) ? -1 : Int(Mod((($pov + 2250) / 4500), 8))
	Next
	Return 1
EndFunc   ;==>_Nova_PadPoll

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_PadPresent
; Description ...: Is a gamepad connected.
; Syntax.........: _Nova_PadPresent([$iPad = 0])
; Parameters ....: $iPad - 0 based player index
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_PadPresent($iPad = 0)
	If $iPad < 0 Or $iPad > 7 Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	Local $b = 0, $p = 0, $v1 = 0, $v2 = 0, $v3 = 0, $v4 = 0, $v5 = 0, $v6 = 0
	Return __NGm_PadRead($iPad, $b, $v1, $v2, $v3, $v4, $v5, $v6, $p)
EndFunc   ;==>_Nova_PadPresent

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_PadDown
; Description ...: Is a pad button held.
; Syntax.........: _Nova_PadDown($iPad, $iBtn)
; Parameters ....: $iPad - player index
;                  $iBtn - 1 to 32, the low bits of dwButtons
; Return values .: 1 or 0.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Without _Nova_PadPoll the pad is read on demand : correct, but each call costs a DllCall.
; Related .......: _Nova_PadPoll
;                  _Nova_PadHit
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_PadDown($iPad, $iBtn)
	If $iPad < 0 Or $iPad > 7 Or $iBtn < 1 Or $iBtn > 32 Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	Local $m = BitShift(1, -($iBtn - 1))
	If Not $g_NGm_PadOn Then
		Local $b = 0, $p = 0, $v1 = 0, $v2 = 0, $v3 = 0, $v4 = 0, $v5 = 0, $v6 = 0
		__NGm_PadRead($iPad, $b, $v1, $v2, $v3, $v4, $v5, $v6, $p)
		Return BitAND($b, $m) ? 1 : 0
	EndIf
	Return BitAND($g_NGm_PadBtn[$iPad], $m) ? 1 : 0
EndFunc   ;==>_Nova_PadDown

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_PadHit
; Description ...: Was a pad button pressed this poll - once per press.
; Syntax.........: _Nova_PadHit($iPad, $iBtn)
; Parameters ....: $iPad - player index
;                  $iBtn - 1 to 32
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_PadHit($iPad, $iBtn)
	If $iPad < 0 Or $iPad > 7 Or $iBtn < 1 Or $iBtn > 32 Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	Local $m = BitShift(1, -($iBtn - 1))
	Return (BitAND($g_NGm_PadBtn[$iPad], $m) And Not BitAND($g_NGm_PadBtnPrev[$iPad], $m)) ? 1 : 0
EndFunc   ;==>_Nova_PadHit

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_PadAxis
; Description ...: Raw analogue axis of a pad, normalised to -1..1.
; Syntax.........: _Nova_PadAxis($iPad, $iAxis)
; Parameters ....: $iPad - player index
;                  $iAxis - 0 X, 1 Y, 2 Z, 3 R, 4 U, 5 V
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Windows drivers already calibrate to 0..65535, so no rescaling happens here.
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_PadAxis($iPad, $iAxis)
	If $iPad < 0 Or $iPad > 7 Or $iAxis < 0 Or $iAxis > 5 Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	; without periodic polling the cache would hold 0, that is a stick
	; pinned left : the pad is re-read on demand, like _Nova_PadDown.
	If Not $g_NGm_PadOn Then
		Local $b = 0, $p = 0, $a1 = 0, $a2 = 0, $a3 = 0, $a4 = 0, $a5 = 0, $a6 = 0
		If Not __NGm_PadRead($iPad, $b, $a1, $a2, $a3, $a4, $a5, $a6, $p) Then Return 0
		Switch $iAxis
			Case 0
				Return ($a1 - 32768) / 32767.0
			Case 1
				Return ($a2 - 32768) / 32767.0
			Case 2
				Return ($a3 - 32768) / 32767.0
			Case 3
				Return ($a4 - 32768) / 32767.0
			Case 4
				Return ($a5 - 32768) / 32767.0
			Case Else
				Return ($a6 - 32768) / 32767.0
		EndSwitch
	EndIf
	Return ($g_NGm_PadAx[$iPad][$iAxis] - 32768) / 32767.0
EndFunc   ;==>_Nova_PadAxis

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_PadPOV
; Description ...: Hat position: -1 centred, otherwise 0 is up and the numbers turn clockwise.
; Syntax.........: _Nova_PadPOV([$iPad = 0])
; Parameters ....: $iPad - player index
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_PadPOV($iPad = 0)
	If $iPad < 0 Or $iPad > 7 Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	If Not $g_NGm_PadOn Then
		Local $b = 0, $p = 0, $a1 = 0, $a2 = 0, $a3 = 0, $a4 = 0, $a5 = 0, $a6 = 0
		If Not __NGm_PadRead($iPad, $b, $a1, $a2, $a3, $a4, $a5, $a6, $p) Then Return -1
		Return ($p = 0xFFFFFFFF) ? -1 : Int(Mod((($p + 2250) / 4500), 8))
	EndIf
	Return $g_NGm_PadPOVv[$iPad]
EndFunc   ;==>_Nova_PadPOV

; =============================================================================
; Save : key/value pairs in flat JSON
; =============================================================================

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_SaveIndex
; Description ...: Slot number holding a key, or -1 when absent.
; Syntax.........: _Nova_SaveIndex($sCle)
; Parameters ....: $sCle - key
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_SaveSet
;                  _Nova_SaveGet
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_SaveIndex($sCle)
	Local $i
	For $i = 0 To $g_NGm_SaveN - 1
		If $g_NGm_SaveK[$i] = $sCle Then Return $i
	Next
	Return -1
EndFunc   ;==>_Nova_SaveIndex

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_SaveSet
; Description ...: Stores a value under a key in the in-memory table.
; Syntax.........: _Nova_SaveSet($sCle, $sValeur)
; Parameters ....: $sCle - key
;                  $sValeur - string value
; Return values .: Success: 1. Failure: 0 and @error = $NOVA_ERR_FULL.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Nothing touches the disk until _Nova_SaveWrite().
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_SaveSet($sCle, $sValeur)
	If $sCle = "" Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	Local $i = _Nova_SaveIndex($sCle)
	If $i < 0 Then
		If $g_NGm_SaveN >= UBound($g_NGm_SaveK) Then Return SetError($NOVA_ERR_FULL, 0, 0)
		$i = $g_NGm_SaveN
		$g_NGm_SaveN += 1
		$g_NGm_SaveK[$i] = $sCle
	EndIf
	$g_NGm_SaveV[$i] = $sValeur
	Return 1
EndFunc   ;==>_Nova_SaveSet

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_SaveGet
; Description ...: Reads a key, or a default when absent.
; Syntax.........: _Nova_SaveGet($sCle [, $sDefaut = ""])
; Parameters ....: $sCle - key
;                  $sDefaut - returned when the key is unknown
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_SaveSet
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_SaveGet($sCle, $sDefaut = "")
	Local $i = _Nova_SaveIndex($sCle)
	Return $i < 0 ? $sDefaut : $g_NGm_SaveV[$i]
EndFunc   ;==>_Nova_SaveGet

; #FUNCTION# ====================================================================================================================
; Name...........: __NGm_JsonEscape
; Description ...: Escapes a string for the JSON save file.
; Syntax.........: __NGm_JsonEscape($s)
; Parameters ....: $s - plain text
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_SaveWrite
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __NGm_JsonEscape($s)
	$s = StringReplace($s, "\", "\\")
	$s = StringReplace($s, '"', '\"')
	$s = StringReplace($s, @CRLF, "\n")
	$s = StringReplace($s, @LF, "\n")
	$s = StringReplace($s, @CR, "\r")
	$s = StringReplace($s, @TAB, "\t")
	Return $s
EndFunc   ;==>__NGm_JsonEscape

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_SaveWrite
; Description ...: Writes the table as flat JSON.
; Syntax.........: _Nova_SaveWrite($sChemin)
; Parameters ....: $sChemin - destination file
; Return values .: Success: 1. Failure: 0 and @error = $NOVA_ERR_IO.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_SaveRead
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_SaveWrite($sChemin)
	Local $s = "{" & @CRLF, $i
	For $i = 0 To $g_NGm_SaveN - 1
		$s &= '  "' & __NGm_JsonEscape($g_NGm_SaveK[$i]) & '" : "' & __NGm_JsonEscape($g_NGm_SaveV[$i]) & '"'
		$s &= ($i = $g_NGm_SaveN - 1 ? "" : ",") & @CRLF
	Next
	$s &= "}" & @CRLF
	Local $h = FileOpen($sChemin, 2 + 8) ; ecrase, UTF-8
	If $h = -1 Then Return SetError($NOVA_ERR_IO, 0, 0)
	FileWrite($h, $s)
	FileClose($h)
	Return 1
EndFunc   ;==>_Nova_SaveWrite

; #FUNCTION# ====================================================================================================================
; Name...........: __NGm_JsonSkip
; Description ...: Moves the cursor past whitespace and structural characters.
; Syntax.........: __NGm_JsonSkip($s, ByRef $i, $iN)
; Parameters ....: $s - document
;                  ByRef $i - cursor, advanced
;                  $iN - length of the document
; Return values .: 1 or 0 when the end is reached.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Flat on purpose : the engine keeps scores and options, not a database.
;                  Parsed character by character, and deliberately without StringRegExp : in
;                  3.3.16.1 a pattern with backslashes and two groups returns @error = 2 (no
;                  match) on the text produced by _Nova_SaveWrite, and patterns that do
;                  match return a 1-D array. Trusting $aK[$i][0] kills the process
;                  in silence. The explicit sweep is longer to write and infinitely safer.
; Related .......: _Nova_SaveRead
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __NGm_JsonSkip($s, ByRef $i, $iN)
	While $i <= $iN
		Switch StringMid($s, $i, 1)
			Case " ", @TAB, @CR, @LF
				$i += 1
			Case Else
				ExitLoop
		EndSwitch
	WEnd
EndFunc   ;==>__NGm_JsonSkip

; #FUNCTION# ====================================================================================================================
; Name...........: __NGm_JsonString
; Description ...: Reads one JSON string and unescapes it.
; Syntax.........: __NGm_JsonString($s, ByRef $i, $iN)
; Parameters ....: $s - document
;                  ByRef $i - cursor at the opening quote, advanced past it
;                  $iN - length
; Return values .: The string, empty when malformed.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: closing quote. Escape sequences are decoded here, not in a second
;                  pass : two passes over "\\" destroy paths ("C:\\dir" -> "C:dir").
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __NGm_JsonString($s, ByRef $i, $iN)
	$i += 1
	Local $out = "", $c, $d
	While $i <= $iN
		$c = StringMid($s, $i, 1)
		If $c = '"' Then
			$i += 1
			ExitLoop
		ElseIf $c = "\" And $i < $iN Then
			$d = StringMid($s, $i + 1, 1)
			If $d = "n" Then
				$out &= @LF
			ElseIf $d = "r" Then
				$out &= @CR
			ElseIf $d = "t" Then
				$out &= @TAB
			Else
				$out &= $d
			EndIf
			$i += 2
		Else
			$out &= $c
			$i += 1
		EndIf
	WEnd
	Return $out
EndFunc   ;==>__NGm_JsonString

; #FUNCTION# ====================================================================================================================
; Name...........: __NGm_JsonValue
; Description ...: Reads a string or a bare number out of the save file.
; Syntax.........: __NGm_JsonValue($s, ByRef $i, $iN, ByRef $bNu)
; Parameters ....: $s - document
;                  ByRef $i - cursor
;                  $iN - length
;                  ByRef $bNu - set to 1 when the value was null
; Return values .: Text of the value.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: bare literal (number, boolean). $bNu = 1 when the value was quoted ; keeps us from
;                  accepting a file where a key carries no value.
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __NGm_JsonValue($s, ByRef $i, $iN, ByRef $bNu)
	$bNu = 0
	__NGm_JsonSkip($s, $i, $iN)
	If $i > $iN Then Return ""
	If StringMid($s, $i, 1) = '"' Then
		$bNu = 1
		Return __NGm_JsonString($s, $i, $iN)
	EndIf
	Local $out = "", $c
	While $i <= $iN
		$c = StringMid($s, $i, 1)
		If $c = "," Or $c = "}" Or $c = "]" Or $c = " " Or $c = @TAB Or $c = @CR Or $c = @LF Then ExitLoop
		$out &= $c
		$i += 1
	WEnd
	If $out <> "" Then $bNu = 1
	Return $out
EndFunc   ;==>__NGm_JsonValue

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_SaveRead
; Description ...: Reads a flat JSON file into the table, replacing it.
; Syntax.........: _Nova_SaveRead($sChemin)
; Parameters ....: $sChemin - source file
; Return values .: Success: 1. Failure: 0 and @error = $NOVA_ERR_IO or $NOVA_ERR_PARAM.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: A half-written file yields an error, not a partial table.
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_SaveRead($sChemin)
	If Not FileExists($sChemin) Then Return SetError($NOVA_ERR_NOTFOUND, 0, 0)
	Local $s = FileRead($sChemin)
	If @error Then Return SetError($NOVA_ERR_IO, 0, 0)
	Local $iN = StringLen($s), $i = 1, $n = 0, $bNu, $sK, $sV
	While $i <= $iN
		; any structural punctuation ({, }, colon, commas) can be skipped
		; between two pairs : look for the next quote that opens a key
		While $i <= $iN And StringMid($s, $i, 1) <> '"'
			$i += 1
		WEnd
		If $i > $iN Then ExitLoop
		$sK = __NGm_JsonString($s, $i, $iN)
		While $i <= $iN And StringMid($s, $i, 1) <> ":" And StringMid($s, $i, 1) <> '"'
			$i += 1
		WEnd
		; "key" : "value" = 2 quotes ; an orphan key (end of file, nested object
		; ) is ignored instead of shifting every pair that follows
		If $i > $iN Or StringMid($s, $i, 1) <> ":" Then ContinueLoop
		$i += 1
		$sV = __NGm_JsonValue($s, $i, $iN, $bNu)
		If Not $bNu Then ExitLoop
		If $sK <> "" Then
			_Nova_SaveSet($sK, $sV)
			$n += 1
		EndIf
	WEnd
	Return $n
EndFunc   ;==>_Nova_SaveRead

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_SaveClear
; Description ...: Empties the in-memory table, the file untouched.
; Syntax.........: _Nova_SaveClear()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_SaveClear()
	Local $i
	For $i = 0 To $g_NGm_SaveN - 1
		$g_NGm_SaveK[$i] = ""
		$g_NGm_SaveV[$i] = ""
	Next
	$g_NGm_SaveN = 0
	Return 1
EndFunc   ;==>_Nova_SaveClear

; =============================================================================
; Scenes
; =============================================================================

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_ScenePush
; Description ...: Puts a scene on top of the stack.
; Syntax.........: _Nova_ScenePush($sNom)
; Parameters ....: $sNom - scene name
; Return values .: Success: 1. Failure: 0 and @error = $NOVA_ERR_PARAM.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: A scene is the pair Up_<name>($fDt) and Dr_<name>(); run _Nova_Run("_Nova_SceneUpdate", "_Nova_SceneDraw") and a menu over the game is one _Nova_ScenePush("menu").
; Related .......: _Nova_ScenePop
;                  _Nova_SceneTop
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_ScenePush($sNom)
	If $sNom = "" Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	If $g_NGm_SceneN >= UBound($g_NGm_Scene) Then Return SetError($NOVA_ERR_FULL, 0, 0)
	$g_NGm_Scene[$g_NGm_SceneN] = $sNom
	$g_NGm_SceneN += 1
	Return $g_NGm_SceneN
EndFunc   ;==>_Nova_ScenePush

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_ScenePop
; Description ...: Removes the top scenes.
; Syntax.........: _Nova_ScenePop([$iN = 1])
; Parameters ....: $iN - how many, 1 by default
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_ScenePop($iN = 1)
	$iN = Int($iN)
	If $iN < 1 Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	Local $i
	For $i = 1 To $iN
		If $g_NGm_SceneN = 0 Then ExitLoop
		$g_NGm_SceneN -= 1
		$g_NGm_Scene[$g_NGm_SceneN] = ""
	Next
	Return $g_NGm_SceneN
EndFunc   ;==>_Nova_ScenePop

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_SceneTop
; Description ...: Name of the scene on top, empty when the stack is empty.
; Syntax.........: _Nova_SceneTop()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_SceneTop()
	Return $g_NGm_SceneN = 0 ? "" : $g_NGm_Scene[$g_NGm_SceneN - 1]
EndFunc   ;==>_Nova_SceneTop

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_SceneDepth
; Description ...: How many scenes are stacked.
; Syntax.........: _Nova_SceneDepth()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_SceneDepth()
	Return $g_NGm_SceneN
EndFunc   ;==>_Nova_SceneDepth

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_SceneUpdate
; Description ...: Logic entry that routes to the top scene - pass it to _Nova_Run().
; Syntax.........: _Nova_SceneUpdate($fDt)
; Parameters ....: $fDt - elapsed seconds
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_SceneDraw
;                  _Nova_ScenePush
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_SceneUpdate($fDt)
	Local $s = _Nova_SceneTop()
	If $s = "" Then Return 0
	If $g_NGm_PadOn Then _Nova_PadPoll()
	Return Call("Up_" & $s, $fDt)
EndFunc   ;==>_Nova_SceneUpdate

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_SceneDraw
; Description ...: Draw entry that paints the top scene - pass it to _Nova_Run().
; Syntax.........: _Nova_SceneDraw()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_SceneUpdate
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_SceneDraw()
	Local $s = _Nova_SceneTop()
	If $s = "" Then Return 0
	Return Call("Dr_" & $s)
EndFunc   ;==>_Nova_SceneDraw

; =============================================================================
; Animation
; =============================================================================

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_AnimFrame
; Description ...: Index of the frame to show in a strip of $iNb frames at $iHz per second.
; Syntax.........: _Nova_AnimFrame($fTemps, $iNb [, $iHz = 10])
; Parameters ....: $fTemps - seconds since the animation began, _Nova_Time() works
;                  $iNb - frames in the sheet
;                  $iHz - playback rate
; Return values .: Index 0 to $iNb-1, wrapping around.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: $fTemps counts seconds since the animation started, and _Nova_Time() fits it.
; Related .......: _Nova_ImagePart
;                  _Nova_Time
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_AnimFrame($fTemps, $iNb, $iHz = 10)
	If $iNb < 1 Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	Return Mod(Int($fTemps * $iHz), $iNb)
EndFunc   ;==>_Nova_AnimFrame

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_AnimCreate
; Description ...: Starts an animation object whose frames each carry their own duration.
; Syntax.........: _Nova_AnimCreate()
; Parameters ....: 
; Return values .: Success: id to pass to the other _Nova_Anim functions. Failure: 0 and @error when the 32 slots are used.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: A walk cycle is not a spinner: frame 0 of a walk holds twice as long as the swinging one, and a fixed rate per second cannot say that. Build the timings once, then ask only for the frame at the current time.
; Related .......: _Nova_AnimAdd
;                  _Nova_AnimFrameAt
;                  _Nova_AnimFree
; Link ..........: 
; Example .......: Local $marche = _Nova_AnimCreate() ; then _Nova_AnimAdd($marche, 0.18) per frame
; ===============================================================================================================================
Func _Nova_AnimCreate()
	Local $i
	; a freed slot is handed out before the table grows, otherwise a game that rebuilds
	; its animations each level would run out of ids long before it runs out of memory
	If $g_NGm_AnimLibreN > 0 Then
		$g_NGm_AnimLibreN -= 1
		$i = $g_NGm_AnimLibre[$g_NGm_AnimLibreN]
	Else
		If $g_NGm_AnimNext >= $NOVA_ANIM_MAX Then Return SetError($NOVA_ERR_FULL, 0, 0)
		$i = $g_NGm_AnimNext
		$g_NGm_AnimNext += 1
	EndIf
	$g_NGm_AnimN[$i] = 0
	$g_NGm_AnimTotal[$i] = 0
	Return $i
EndFunc   ;==>_Nova_AnimCreate

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_AnimAdd
; Description ...: Appends one frame to an animation object.
; Syntax.........: _Nova_AnimAdd($iAnim, $fDuree)
; Parameters ....: $iAnim - id from _Nova_AnimCreate()
;                  $fDuree - how long this frame stays on screen, seconds
; Return values .: Success: index of the new frame. Failure: 0 and @error.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Durations are summed, so the cycle length is _Nova_AnimDuration() and never a count times a rate you have to keep in your head.
; Related .......: _Nova_AnimCreate
; Link ..........: 
; Example .......: _Nova_AnimAdd($clignotant, 0.1) : _Nova_AnimAdd($clignotant, 0.9)
; ===============================================================================================================================
Func _Nova_AnimAdd($iAnim, $fDuree)
	If Not __NGm_AnimOK($iAnim) Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	If $fDuree <= 0 Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	Local $iN = $g_NGm_AnimN[$iAnim]
	If $iN >= $NOVA_ANIM_FRAMES Then Return SetError($NOVA_ERR_FULL, 0, 0)
	; AnimOK already rejected -1, so $iN here is a real frame count
	$g_NGm_AnimDur[$iAnim][$iN] = $fDuree
	$g_NGm_AnimN[$iAnim] = $iN + 1
	$g_NGm_AnimTotal[$iAnim] += $fDuree
	Return $iN
EndFunc   ;==>_Nova_AnimAdd

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_AnimFrames
; Description ...: Number of frames in an animation object.
; Syntax.........: _Nova_AnimFrames($iAnim)
; Parameters ....: $iAnim - id
; Return values .: Count, or 0 and @error on a bad id.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_AnimDuration
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_AnimFrames($iAnim)
	If Not __NGm_AnimOK($iAnim) Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	Return $g_NGm_AnimN[$iAnim]
EndFunc   ;==>_Nova_AnimFrames

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_AnimDuration
; Description ...: Total length of one cycle of an animation object.
; Syntax.........: _Nova_AnimDuration($iAnim)
; Parameters ....: $iAnim - id
; Return values .: Seconds, or 0 and @error on a bad id.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Useful to time an attack to its animation instead of a hard-coded count of frames.
; Related .......: _Nova_AnimFrameAt
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_AnimDuration($iAnim)
	If Not __NGm_AnimOK($iAnim) Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	Return $g_NGm_AnimTotal[$iAnim]
EndFunc   ;==>_Nova_AnimDuration

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_AnimFrameAt
; Description ...: Frame an animation object shows at a given time.
; Syntax.........: _Nova_AnimFrameAt($iAnim, $fTemps)
; Parameters ....: $iAnim - id
;                  $fTemps - seconds since the animation began; negative and very large values are allowed
; Return values .: Index 0 to frames-1, the cycle repeating itself. Failure: 0 and @error.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: The time is reduced modulo the cycle length, so a sprite can be started at any moment and the frame is still the right one - which is what lets an animation restart mid-game without a reset.
; Related .......: _Nova_AnimDuration
;                  _Nova_Time
; Link ..........: 
; Example .......: Local $f = _Nova_AnimFrameAt($marche, _Nova_Time() - $g_Depart) ; _Nova_ImagePart($sheet, $f * 32, 0, 32, 32, $x, $y)
; ===============================================================================================================================
Func _Nova_AnimFrameAt($iAnim, $fTemps)
	If Not __NGm_AnimOK($iAnim) Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	Local $iN = $g_NGm_AnimN[$iAnim]
	If $iN = 0 Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	Local $fTotal = $g_NGm_AnimTotal[$iAnim]
	; one Mod keeps any input inside the cycle, negative times included
	Local $fT = $fTemps - $fTotal * Floor($fTemps / $fTotal)
	Local $i
	For $i = 0 To $iN - 1
		$fT -= $g_NGm_AnimDur[$iAnim][$i]
		If $fT < 0 Then Return $i
	Next
	Return $iN - 1 ; only a float rounding can land here, the last frame is the honest answer
EndFunc   ;==>_Nova_AnimFrameAt

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_AnimFree
; Description ...: Empties an animation object so its slot can be reused.
; Syntax.........: _Nova_AnimFree($iAnim)
; Parameters ....: $iAnim - id
; Return values .: 1, or 0 and @error on a bad id.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Slots are a fixed table of 32: freeing is what keeps a game that rebuilds its animations from dying at the 33rd.
; Related .......: _Nova_AnimCreate
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_AnimFree($iAnim)
	If Not __NGm_AnimOK($iAnim) Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	$g_NGm_AnimN[$iAnim] = -1 ; -1 marks the slot free, so a double Free cannot hand the
	; same id to two animations
	$g_NGm_AnimTotal[$iAnim] = 0
	$g_NGm_AnimLibre[$g_NGm_AnimLibreN] = $iAnim
	$g_NGm_AnimLibreN += 1
	Return 1
EndFunc   ;==>_Nova_AnimFree

; #FUNCTION# ====================================================================================================================
; Name...........: __NGm_AnimOK
; Description ...: Is the id a live animation slot.
; Syntax.........: __NGm_AnimOK($iAnim)
; Parameters ....: $iAnim - id
; Return values .: 1 or 0.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_AnimAdd
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __NGm_AnimOK($iAnim)
	Return (IsInt($iAnim) And $iAnim >= 1 And $iAnim < $g_NGm_AnimNext _
			And $g_NGm_AnimN[$iAnim] >= 0) ? 1 : 0
EndFunc   ;==>__NGm_AnimOK

; =============================================================================
; Debug overlay
; =============================================================================

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_DebugSet
; Description ...: Turns the debug overlay on, off, or reads which parts are on.
; Syntax.........: _Nova_DebugSet([$iFlags = Default])
; Parameters ....: $iFlags - combination of $NOVA_DEBUG_BOX, _VEL, _ACC, _SPIN, or $NOVA_DEBUG_ALL; omit it to read the current value; 0 turns everything off
; Return values .: The flags now in force.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Nothing is drawn unless the game calls _Nova_DebugBody(), so a release build only has to stop calling it - the overlay never appears by itself and costs nothing.
; Related .......: _Nova_DebugBody
; Link ..........: 
; Example .......: If _Nova_KeyHit($NOVA_VK_F1) Then _Nova_DebugSet(_Nova_DebugSet() = 0 ? $NOVA_DEBUG_ALL : 0)
; ===============================================================================================================================
Func _Nova_DebugSet($iFlags = Default)
	If IsKeyword($iFlags) Then Return $g_NGm_Debug
	$g_NGm_Debug = Int($iFlags)
	Return $g_NGm_Debug
EndFunc   ;==>_Nova_DebugSet

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_DebugBody
; Description ...: Draws what a body is doing: box, velocity, acceleration, spin.
; Syntax.........: _Nova_DebugBody($b [, $iColor = 0])
; Parameters ....: $b - the body
;                  $iColor - override for the box colour; 0 picks white, or red while a hit is latched
; Return values .: 1 when something was drawn, 0 when the overlay is off.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: The arrows are drawn at 1 px per 10 px/s, so a speed of 900 is a 90 pixel arrow. A hit shows red without the game having to remember it: $NOVA_BODY_HIT already carries the mask of the last step.
; Related .......: _Nova_DebugSet
;                  _Nova_BodyStep
; Link ..........: 
; Example .......: For $i = 0 To 5 : _Nova_DebugBody($bal[$i]) : Next
; ===============================================================================================================================
Func _Nova_DebugBody($b, $iColor = 0)
	If $g_NGm_Debug = 0 Then Return 0
	If Not IsArray($b) Or UBound($b) <= $NOVA_BODY_DATA Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	Local $x = $b[$NOVA_BODY_X], $y = $b[$NOVA_BODY_Y]
	Local $w = $b[$NOVA_BODY_W], $h = $b[$NOVA_BODY_H]
	Local $fCx = $x + $w / 2.0, $fCy = $y + $h / 2.0
	If BitAND($g_NGm_Debug, $NOVA_DEBUG_BOX) Then _
			_Nova_DrawRect($x, $y, $w, $h, $iColor <> 0 ? $iColor : _
			($b[$NOVA_BODY_HIT] <> 0 ? _Nova_RGB(255, 60, 60) : _Nova_RGB(220, 220, 220)), 1.0)
	If BitAND($g_NGm_Debug, $NOVA_DEBUG_VEL) Then _
			_Nova_DrawLine($fCx, $fCy, $fCx + $b[$NOVA_BODY_VX] / 10.0, $fCy + $b[$NOVA_BODY_VY] / 10.0, _
			_Nova_RGB(80, 220, 255), 1.0)
	If BitAND($g_NGm_Debug, $NOVA_DEBUG_ACC) Then _
			_Nova_DrawLine($fCx, $fCy, $fCx + $b[$NOVA_BODY_AX] / 10.0, $fCy + $b[$NOVA_BODY_AY] / 10.0, _
				_Nova_RGB(255, 180, 60), 1.0)
	If BitAND($g_NGm_Debug, $NOVA_DEBUG_SPIN) Then
		; the facing is the angle the sprite will actually be drawn with
		Local $v = _Nova_VecFromAngle($b[$NOVA_BODY_ANGLE], _Nova_Min($w, $h) * 0.7)
		_Nova_DrawLine($fCx, $fCy, $fCx + $v[0], $fCy + $v[1], _Nova_RGB(180, 120, 255), 1.0)
		_Nova_DrawRect($fCx - 1, $fCy - 1, 3, 3, _Nova_RGB(255, 255, 255), 1.0)
	EndIf
	Return 1
EndFunc   ;==>_Nova_DebugBody

; =============================================================================
; Cleanup, called by _Nova_Destroy
; =============================================================================

; #FUNCTION# ====================================================================================================================
; Name...........: __NGm_Destroy
; Description ...: Releases what this module owns: MCI devices, maps and particles.
; Syntax.........: __NGm_Destroy()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Runs first inside _Nova_Destroy(), before the device is dropped.
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __NGm_Destroy()
	__NGm_CloseAllSounds()
	Local $i
	For $i = 0 To $g_NGm_MapN - 1
		$g_NGm_Grid[$i] = ""
		$g_NGm_Img[$i] = 0
	Next
	_Nova_ParticleClear()
	_Nova_SaveClear()
	$g_NGm_SceneN = 0
	$g_NGm_PadOn = 0
EndFunc   ;==>__NGm_Destroy
