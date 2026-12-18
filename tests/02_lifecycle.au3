; #INDEX# =======================================================================================================================
; Title .........: Nova - lifecycle and API contract
; AutoIt Version : 3.3.16.1
; Language ......: English
; Description ...: Calls every public function through the states it must tolerate: before
;                  _Nova_Create, twice in a row, after _Nova_Destroy. A wrong @error here is a
;                  contract break, so the count of checks is printed for the suite to read.
; Author(s) .....: Numeric1
; Copyright .....: (C) 2026 Numeric1
; License .......: MIT - see the LICENSE file at the package root
; ===============================================================================================================================
#include "../Nova.au3"


; #CURRENT# =====================================================================================================================
;Dr_miroir
;Dr_test
;Up_miroir
;Up_test
; ===============================================================================================================================

; #INTERNAL# ====================================================================================================================
;__Life_AvantInit
;__Life_Camera
;__Life_Cycle
;__Life_Dynamique
;__Life_Ecrire
;__Life_Entrees
;__Life_Geometrie
;__Life_Hasard
;__Life_Moteur
;__Life_Niveau
;__Life_Ok
;__Life_Particules
;__Life_Physique
;__Life_Sauvegarde
;__Life_Scenes
;__Life_Son
;__Life_Tuiles
; ===============================================================================================================================
Global $g_iVerif = 0, $g_iEchec = 0, $g_sDet = ""
Global $g_iUpTest = 0, $g_iDrTest = 0
Global $g_hTuiles = 0, $g_iMap = 0
Global $g_Chemin = @ScriptDir & "\_life_save.json"
Global $g_Son = ""

; #FUNCTION# ====================================================================================================================
; Name...........: __Life_Niveau
; Description ...: Small level used by the tile and physics sections.
; Syntax.........: __Life_Niveau()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: solid ground on rows 6 and 7. Everything is read by hand on this grid :
;                  the top of the ground sits at y = 96, the left edge of the wall at x = 48.
; Related .......: _Nova_TileCreate
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Life_Niveau()
	Local $a[8] = ["        ", _
			"        ", _
			"   #    ", _
			"   #    ", _
			"   #    ", _
			"        ", _
			"########", _
			"########"]
	Local $s = "", $i
	For $i = 0 To 7
		$s &= $a[$i] & @LF
	Next
	; the trailing @LF is wanted : that is exactly what a level file written by
	; hand produces. It must not create a ninth empty row.
	Return $s
EndFunc   ;==>__Life_Niveau

; #FUNCTION# ====================================================================================================================
; Name...........: __Life_Ok
; Description ...: Counts one check and remembers the failures.
; Syntax.........: __Life_Ok($bCondition, $sNom [, $sNote = ""])
; Parameters ....: $bCondition - what must hold
;                  $sNom - name printed on failure
;                  $sNote - extra detail
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Life_Ok($bCondition, $sNom, $sNote = "")
	$g_iVerif += 1
	If $bCondition Then Return 1
	$g_iEchec += 1
	$g_sDet &= "echec #" & $g_iVerif & " : " & $sNom
	If $sNote <> "" Then $g_sDet &= "  [" & $sNote & "]"
	$g_sDet &= @LF
	Return 0
EndFunc   ;==>__Life_Ok

; #FUNCTION# ====================================================================================================================
; Name...........: __Life_Ecrire
; Description ...: Writes the bilan line the suite reads.
; Syntax.........: __Life_Ecrire()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Life_Ecrire()
	Local $h = FileOpen(@ScriptDir & "\_lifecycle_out.txt", 2 + 8)
	If $h = -1 Then Return 0
	FileWriteLine($h, "verifs=" & $g_iVerif & " echecs=" & $g_iEchec)
	If $g_sDet <> "" Then FileWrite($h, $g_sDet)
	FileClose($h)
	Return 1
EndFunc   ;==>__Life_Ecrire

; -----------------------------------------------------------------------------
; 1. refusal before initialisation
; -----------------------------------------------------------------------------
; #FUNCTION# ====================================================================================================================
; Name...........: __Life_AvantInit
; Description ...: Every public call must refuse politely before the engine exists.
; Syntax.........: __Life_AvantInit()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: __Nova_NeedInit
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Life_AvantInit()
	_Nova_FillRect(0, 0, 10, 10, 0)
	__Life_Ok(@error = $NOVA_ERR_STATE, "FillRect avant Create", "@error=" & @error)
	Local $hImg = _Nova_LoadImage(@ScriptDir & "\inexistant.png")
	__Life_Ok($hImg = 0 And @error = $NOVA_ERR_INIT, "LoadImage avant Create", "@error=" & @error)
	__Life_Ok(_Nova_ImageFree(0) = 0, "ImageFree(0) refuse", "@error=" & @error)
	__Life_Ok(_Nova_ScenePush("") = 0, "ScenePush nom vide", "@error=" & @error)
	__Life_Ok(_Nova_ScenePop(0) = 0, "ScenePop(0)", "@error=" & @error)
	__Life_Ok(_Nova_ParticleEmit(0, 0, 0, 0) = 0, "ParticleEmit zero particule", "@error=" & @error)
	__Life_Ok(_Nova_BodyCreate(0, 0, 0, 10) = 0, "BodyCreate largeur nulle", "@error=" & @error)
	__Life_Ok(_Nova_SaveSet("", "x") = 0, "SaveSet cle vide", "@error=" & @error)
	__Life_Ok(_Nova_SoundPlay("") = 0, "SoundPlay alias vide", "@error=" & @error)
	__Life_Ok(_Nova_SoundStop("") = 0, "SoundStop alias vide", "@error=" & @error)
	__Life_Ok(_Nova_Key(999) = 0, "Key vk hors plage", "@error=" & @error)
	__Life_Ok(_Nova_KeyHit(-1) = 0, "KeyHit vk negatif", "@error=" & @error)
	__Life_Ok(_Nova_MouseDown(9) = 0, "MouseDown bouton inconnu", "@error=" & @error)
	__Life_Ok(_Nova_TileAt(0, 0, 0) = "", "TileAt carte inconnue", "@error=" & @error)
	__Life_Ok(_Nova_RandomInt(1, 1) = 1, "RandomInt plage reduite a un point", "n=" & _Nova_RandomInt(1, 1))
EndFunc   ;==>__Life_AvantInit

; -----------------------------------------------------------------------------
; 2. engine, image handles, drawing state
; -----------------------------------------------------------------------------
; #FUNCTION# ====================================================================================================================
; Name...........: __Life_Moteur
; Description ...: Create, double create, size getters and the destroy path.
; Syntax.........: __Life_Moteur()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_Create
;                  _Nova_Destroy
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Life_Moteur()
	__Life_Ok(_Nova_Create("Nova - lifecycle", 640, 400, 0) = 1, "Create 640x400", _Nova_LastError())
	__Life_Ok(_Nova_Width() = 640 And _Nova_Height() = 400, "dimensions revendiquees", _Nova_Width() & "x" & _Nova_Height())
	; a second Create must not open two windows : it returns already-created
	Local $i = _Nova_Create("encore", 100, 100, 0)
	__Life_Ok($i = 1 And @error = $NOVA_ERR_STATE, "Create appele deux fois", "@error=" & @error)
	$g_hTuiles = _Nova_LoadImage(@ScriptDir & "\data\tiles16.png")
	__Life_Ok($g_hTuiles >= 1, "LoadImage data/tiles16.png", "poignee=" & $g_hTuiles)
	Local $iN = _Nova_ImageCount()
	__Life_Ok($iN >= 1, "ImageCount apres un chargement", "n=" & $iN)
	; handles are 1-based and the pool recycles : the freed slot still counts
	__Life_Ok(_Nova_ImageFree($g_hTuiles) = 1, "ImageFree", "@error=" & @error)
	__Life_Ok(_Nova_ImageCount() = $iN - 1, "ImageCount apres liberation", "n=" & _Nova_ImageCount())
	$g_hTuiles = _Nova_LoadImage(@ScriptDir & "\data\tiles16.png")
	__Life_Ok($g_hTuiles >= 1, "rechargement apres liberation", "poignee=" & $g_hTuiles)
	$g_iMap = _Nova_TileCreate(__Life_Niveau(), $g_hTuiles, 16, 8)
	__Life_Ok($g_iMap >= 1, "TileCreate", "poignee=" & $g_iMap)
	; outside BeginDraw every emit is refused : nothing is painted at random
	__Life_Ok(_Nova_TileDraw($g_iMap) = 0 And @error = $NOVA_ERR_STATE, "TileDraw hors frame", "@error=" & @error)
	__Life_Ok(_Nova_TileDefine($g_iMap + 999, "#", 1, 1) = 0, "TileDefine carte inconnue", "@error=" & @error)
EndFunc   ;==>__Life_Moteur

; -----------------------------------------------------------------------------
; 3. tile map
; -----------------------------------------------------------------------------
; #FUNCTION# ====================================================================================================================
; Name...........: __Life_Tuiles
; Description ...: Tile map: dimensions, lookups, solid flags and out-of-range ids.
; Syntax.........: __Life_Tuiles()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_TileAt
;                  _Nova_TileSolid
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Life_Tuiles()
	__Life_Ok(_Nova_TileCols($g_iMap) = 8, "TileCols", "n=" & _Nova_TileCols($g_iMap))
	__Life_Ok(_Nova_TileRows($g_iMap) = 8, "TileRows : le @LF final ne compte pas", "n=" & _Nova_TileRows($g_iMap))
	__Life_Ok(_Nova_TileSize($g_iMap) = 16, "TileSize", "t=" & _Nova_TileSize($g_iMap))
	__Life_Ok(_Nova_TileWorldW($g_iMap) = 128, "TileWorldW", "w=" & _Nova_TileWorldW($g_iMap))
	__Life_Ok(_Nova_TileWorldH($g_iMap) = 128, "TileWorldH", "h=" & _Nova_TileWorldH($g_iMap))
	__Life_Ok(_Nova_TileAt($g_iMap, 3, 2) = "#", "TileAt dans le mur")
	__Life_Ok(_Nova_TileAt($g_iMap, 0, 6) = "#", "TileAt dans le sol")
	__Life_Ok(_Nova_TileAt($g_iMap, 8, 0) = "", "TileAt hors colonne")
	__Life_Ok(_Nova_TileAt($g_iMap, 0, 8) = "", "TileAt hors ligne")
	__Life_Ok(_Nova_TileAtPx($g_iMap, 3 * 16 + 4, 6 * 16 + 4) = "#", "TileAtPx")
	__Life_Ok(_Nova_TileSolid($g_iMap, 3, 2) = 0, "TileSolid avant TileDefine", "s=" & _Nova_TileSolid($g_iMap, 3, 2))
	_Nova_TileDefine($g_iMap, "#", 1, 1)
	__Life_Ok(_Nova_TileSolid($g_iMap, 3, 2) = 1, "TileSolid apres TileDefine")
	__Life_Ok(_Nova_TileSolid($g_iMap, 0, 0) = 0, "TileSolid case vide")
	_Nova_TilePut($g_iMap, 0, 0, "#")
	__Life_Ok(_Nova_TileAt($g_iMap, 0, 0) = "#", "TilePut puis TileAt")
	__Life_Ok(_Nova_TileSolid($g_iMap, 0, 0) = 1, "TilePut rend la case solide")
	_Nova_TilePut($g_iMap, 0, 0, " ")
	__Life_Ok(_Nova_TileAt($g_iMap, 0, 0) = " ", "TilePut inverse")
	; reread from a file : same grid, same dimensions
	Local $sFichier = @ScriptDir & "\_life_niveau.txt"
	Local $h = FileOpen($sFichier, 2 + 8)
	If $h <> -1 Then
		FileWrite($h, __Life_Niveau())
		FileClose($h)
	EndIf
	Local $iMap2 = _Nova_TileMap($sFichier, $g_hTuiles, 16, 8)
	__Life_Ok($iMap2 >= 1, "TileMap depuis fichier", "poignee=" & $iMap2)
	__Life_Ok(_Nova_TileRows($iMap2) = 8, "TileMap : 8 rangees", "n=" & _Nova_TileRows($iMap2))
	__Life_Ok(_Nova_TileAt($iMap2, 3, 2) = "#", "TileMap : contenu")
	__Life_Ok(_Nova_TileMap(@ScriptDir & "\_life_absent.txt", $g_hTuiles, 16, 8) = 0, "TileMap fichier absent", "@error=" & @error)
	__Life_Ok(_Nova_TileFree($iMap2) = 1, "TileFree")
	__Life_Ok(_Nova_TileAt($iMap2, 3, 2) = "", "TileAt apres TileFree", "@error=" & @error)
EndFunc   ;==>__Life_Tuiles

; #FUNCTION# ====================================================================================================================
; Name...........: __Life_Physique
; Description ...: Bodies fall, land, stop and cannot pass through a wall.
; Syntax.........: __Life_Physique()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_BodyStep
;                  _Nova_BodyMove
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Life_Physique()
	; free fall onto the ground : row 6 = y 96, body 14 tall -> stops at 82
	Local $b = _Nova_BodyCreate(16, 20, 12, 14)
	__Life_Ok(IsArray($b) And UBound($b) = $NOVA_BODY_SLOTS, "BodyCreate : 17 champs", "n=" & UBound($b))
	Local $i, $iPas = 0
	For $i = 1 To 600
		$iPas += 1
		_Nova_BodyStep($g_iMap, $b, 1 / 60, 1800, 900)
		If $b[$NOVA_BODY_GROUND] Then ExitLoop
	Next
	__Life_Ok($b[$NOVA_BODY_GROUND] = 1, "BodyStep : contact au sol", "pas=" & $iPas)
	__Life_Ok($b[$NOVA_BODY_Y] = 82, "collage au sol au pixel pres", "y=" & $b[$NOVA_BODY_Y])
	__Life_Ok($b[$NOVA_BODY_VY] = 0, "vitesse annulee au contact", "vy=" & $b[$NOVA_BODY_VY])
	; the body stays grounded : one more step does not push it through
	_Nova_BodyStep($g_iMap, $b, 1 / 60, 1800, 900)
	__Life_Ok($b[$NOVA_BODY_Y] = 82 And $b[$NOVA_BODY_GROUND] = 1, "reste au sol", "y=" & $b[$NOVA_BODY_Y])
	; wall at column 3 : left edge at x = 48, a body 8 wide stops at 40
	Local $m = _Nova_BodyCreate(16, 40, 8, 8)
	Local $iHit = _Nova_BodyMove($g_iMap, $m, 300, 0)
	__Life_Ok($iHit = $NOVA_HIT_RIGHT, "BodyMove : masque_hit droit", "hit=" & $iHit)
	__Life_Ok($m[$NOVA_BODY_X] = 40, "BodyMove : arrete au bord du mur", "x=" & $m[$NOVA_BODY_X])
	__Life_Ok($m[$NOVA_BODY_VX] = 0, "BodyMove : vitesse horizontale annulee", "vx=" & $m[$NOVA_BODY_VX])
	; 300 pixels at once, a 16 px wall : without sub-steps the crossing would pass.
	; TileAtPx returns " " for an empty cell INSIDE the level and "" only off the map :
	; it is the solidity of the cell that says whether the body crossed the wall.
	__Life_Ok(_Nova_TileAtPx($g_iMap, $m[$NOVA_BODY_X] + 4, 44) <> "#" And _
			_Nova_TileSolid($g_iMap, 2, 2) = 0, "pas de traverse : le corps est reste cote libre", _
			"case=[" & _Nova_TileAtPx($g_iMap, $m[$NOVA_BODY_X] + 4, 44) & "]")
	Local $c = _Nova_BodyCreate(48, 80, 8, 8)
	__Life_Ok(_Nova_BodyMove($g_iMap, $c, 0, -100) = $NOVA_HIT_UP, "BodyMove : plafond", "hit=" & $c[$NOVA_BODY_HIT])
	__Life_Ok($c[$NOVA_BODY_Y] = 80, "BodyMove : arrete sous le plafond", "y=" & $c[$NOVA_BODY_Y])
	__Life_Ok(_Nova_BoxOverlap(0, 0, 10, 10, 5, 5, 10, 10) = 1, "BoxOverlap qui se touche")
	__Life_Ok(_Nova_BoxOverlap(0, 0, 10, 10, 20, 20, 10, 10) = 0, "BoxOverlap loin")
	__Life_Ok(_Nova_BoxOverlap(0, 0, 10, 10, 10, 0, 10, 10) = 0, "BoxOverlap bord a bord = pas de recouvrement")
	__Life_Ok(_Nova_BodyOverlap($m, 44, 40, 8, 8) = 1, "BodyOverlap sur le mur")
	__Life_Ok(_Nova_BodyCenterX($m) = 44 And _Nova_BodyCenterY($m) = 44, "centres du corps", _Nova_BodyCenterX($m) & "," & _Nova_BodyCenterY($m))
	; invalid map : physics must refuse, not invent a resolution
	__Life_Ok(_Nova_BodyMove(999, $m, 10, 0) = 0 And @error = $NOVA_ERR_PARAM, "BodyMove carte inconnue", "@error=" & @error)
EndFunc   ;==>__Life_Physique


; -----------------------------------------------------------------------------
; 5. camera : follows a target then locks at the level edges
; -----------------------------------------------------------------------------
; #FUNCTION# ====================================================================================================================
; Name...........: __Life_Camera
; Description ...: Camera follows, clamps to the level and reads back.
; Syntax.........: __Life_Camera()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_CameraFollow
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Life_Camera()
	_Nova_Camera(300, 300)
	__Life_Ok(_Nova_CameraX() = 300 And _Nova_CameraY() = 300, "Camera pose ses valeurs", _Nova_CameraX() & "," & _Nova_CameraY())
	; 128x128 level inside a 640x400 window : the world is smaller than
	; the screen, the camera must never move at all
	__Life_Ok(_Nova_CameraFollow(64, 64, 10, 10, 0.15, $g_iMap) = 0, "CameraFollow borne a 0")
	__Life_Ok(_Nova_CameraX() = 0 And _Nova_CameraY() = 0, "CameraFollow : deux axes bloques", _Nova_CameraX() & "," & _Nova_CameraY())
EndFunc   ;==>__Life_Camera

; -----------------------------------------------------------------------------
; 6. particles : ring buffer, lifetime, ceiling
; -----------------------------------------------------------------------------
; #FUNCTION# ====================================================================================================================
; Name...........: __Life_Particules
; Description ...: Particles emit, age, count and clear.
; Syntax.........: __Life_Particules()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_ParticleEmit
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Life_Particules()
	_Nova_ParticleClear()
	__Life_Ok(_Nova_ParticleCount() = 0, "ParticleClear remet la reserve a vide", "n=" & _Nova_ParticleCount())
	__Life_Ok(_Nova_ParticleEmit(100, 100, 10, _Nova_RGB(255, 0, 0)) = 1, "ParticleEmit 10")
	__Life_Ok(_Nova_ParticleCount() = 10, "ParticleCount apres emission", "n=" & _Nova_ParticleCount())
	__Life_Ok(_Nova_ParticleUpdate(0.1) = 10, "Update 0.1 s : les 10 vivent encore", "n=" & _Nova_ParticleCount())
	__Life_Ok(_Nova_ParticleUpdate(1.0) = 0, "Update 1.0 s : duree 0.6 depassee", "n=" & _Nova_ParticleCount())
	__Life_Ok(_Nova_ParticleEmit(0, 0, 6000, 0) = 1, "ParticleEmit au-dela de la reserve")
	__Life_Ok(_Nova_ParticleCount() <= $NOVA_PARTICLES_MAX, "le plafond de reserve tient", "n=" & _Nova_ParticleCount())
	_Nova_ParticleClear()
EndFunc   ;==>__Life_Particules

; -----------------------------------------------------------------------------
; 7. save : faithful round trip, including awkward characters
; -----------------------------------------------------------------------------
; #FUNCTION# ====================================================================================================================
; Name...........: __Life_Sauvegarde
; Description ...: Save table survives a write and a read, including escaped text.
; Syntax.........: __Life_Sauvegarde()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_SaveWrite
;                  _Nova_SaveRead
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Life_Sauvegarde()
	_Nova_SaveClear()
	__Life_Ok(_Nova_SaveSet("score", "120") = 1, "SaveSet")
	__Life_Ok(_Nova_SaveGet("score") = "120", "SaveGet relit la cle")
	__Life_Ok(_Nova_SaveGet("absent", "defaut") = "defaut", "SaveGet valeur par defaut")
	__Life_Ok(_Nova_SaveIndex("score") = 0, "SaveIndex premier")
	_Nova_SaveSet("score", "340")
	__Life_Ok(_Nova_SaveIndex("score") = 0 And _Nova_SaveGet("score") = "340", "SaveSet ecrase sans dupliquer")
	; three values that break a hastily written JSON
	_Nova_SaveSet("chemin", "C:\Games\save")
	_Nova_SaveSet("cite", 'un "chat"')
	_Nova_SaveSet("tab", "a" & @TAB & "b")
	__Life_Ok(_Nova_SaveWrite($g_Chemin) = 1, "SaveWrite", $g_Chemin)
	_Nova_SaveClear()
	__Life_Ok(_Nova_SaveGet("score") = "", "SaveClear vide la table")
	Local $n = _Nova_SaveRead($g_Chemin)
	__Life_Ok($n = 4, "SaveRead : nombre de cles", "n=" & $n)
	__Life_Ok(_Nova_SaveGet("score") = "340", "SaveRead : valeur simple")
	__Life_Ok(_Nova_SaveGet("chemin") = "C:\Games\save", "SaveRead : antislash preserve", "[" & _Nova_SaveGet("chemin") & "]")
	__Life_Ok(_Nova_SaveGet("cite") = 'un "chat"', "SaveRead : guillemet preserve", "[" & _Nova_SaveGet("cite") & "]")
	__Life_Ok(_Nova_SaveGet("tab") = "a" & @TAB & "b", "SaveRead : tabulation preserve")
	__Life_Ok(_Nova_SaveRead(@ScriptDir & "\_life_absent.json") = 0, "SaveRead fichier absent", "@error=" & @error)
	__Life_Ok(_Nova_SaveWrite("Q:\_nova_impossible\sauve.json") = 0, "SaveWrite chemin impossible", "@error=" & @error)
	FileDelete($g_Chemin)
EndFunc   ;==>__Life_Sauvegarde

; -----------------------------------------------------------------------------
; 8. scenes : the stack routes to Up_<name> and Dr_<name>
; -----------------------------------------------------------------------------
; #FUNCTION# ====================================================================================================================
; Name...........: __Life_Scenes
; Description ...: Scene stack pushes, tops, pops and reports depth.
; Syntax.........: __Life_Scenes()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_ScenePush
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Life_Scenes()
	_Nova_ScenePop(99)
	__Life_Ok(_Nova_SceneDepth() = 0, "pile vide en entree", "n=" & _Nova_SceneDepth())
	__Life_Ok(_Nova_SceneUpdate(0.016) = 0, "Update sur pile vide n'appelle rien")
	__Life_Ok(_Nova_ScenePush("test") = 1, "ScenePush renvoie la profondeur")
	__Life_Ok(_Nova_SceneTop() = "test", "SceneTop")
	__Life_Ok(_Nova_SceneDepth() = 1, "SceneDepth 1")
	; Up_test counts its calls and pops itself on the second : the stack must drain
	; on its own, without the script touching any internal array
	$g_iUpTest = 0
	$g_iDrTest = 0
	Local $iR = _Nova_SceneUpdate(0.25)
	__Life_Ok($iR = 1 And $g_iUpTest = 1, "Update route vers Up_test", "r=" & $iR & " n=" & $g_iUpTest)
	__Life_Ok(_Nova_SceneDepth() = 1, "la scene reste posee tant qu'elle rend 1", "n=" & _Nova_SceneDepth())
	$iR = _Nova_SceneUpdate(0.25)
	__Life_Ok($iR = 0 And _Nova_SceneDepth() = 0, "la scene qui rend 0 se deinote elle-meme", "r=" & $iR)
	; a scene stacked on another : only the top one receives the frame
	_Nova_ScenePush("test")
	_Nova_ScenePush("miroir")
	__Life_Ok(_Nova_SceneDepth() = 2 And _Nova_SceneTop() = "miroir", "deux scenes empilees")
	_Nova_SceneDraw()
	__Life_Ok($g_iDrTest = 0, "Draw : seule la surface dessine", "n=" & $g_iDrTest)
	_Nova_ScenePop(1)
	__Life_Ok(_Nova_SceneTop() = "test", "ScenePop ramene la scene du dessous")
	_Nova_SceneDraw()
	__Life_Ok($g_iDrTest = 1, "Draw : la surface changee dessine", "n=" & $g_iDrTest)
	_Nova_ScenePop(1)
	__Life_Ok(_Nova_SceneDepth() = 0, "pile videe")
EndFunc   ;==>__Life_Scenes

; -----------------------------------------------------------------------------
; 9. reproducible randomness and animation
; -----------------------------------------------------------------------------
; #FUNCTION# ====================================================================================================================
; Name...........: __Life_Hasard
; Description ...: The same seed must give the same sequence of numbers.
; Syntax.........: __Life_Hasard()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_Seed
;                  _Nova_Random
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Life_Hasard()
	_Nova_Seed(20261104)
	Local $a = _Nova_Random(0, 1) & "|" & _Nova_Random(0, 1) & "|" & _Nova_RandomInt(1, 6)
	_Nova_Seed(20261104)
	Local $b = _Nova_Random(0, 1) & "|" & _Nova_Random(0, 1) & "|" & _Nova_RandomInt(1, 6)
	__Life_Ok($a = $b, "Seed : la meme graine redonne la meme suite", $a & " / " & $b)
	_Nova_Seed(7)
	__Life_Ok(_Nova_Random(10, 20) >= 10 And _Nova_Random(10, 20) <= 20, "Random respecte ses bornes")
	Local $i, $j = 0, $bMin = 99, $bMax = -99
	For $i = 1 To 400
		$j = _Nova_RandomInt(3, 7)
		If $j < $bMin Then $bMin = $j
		If $j > $bMax Then $bMax = $j
	Next
	__Life_Ok($bMin >= 3 And $bMax <= 7, "RandomInt reste dans [3;7]", $bMin & ".." & $bMax)
	__Life_Ok($bMin = 3 And $bMax = 7, "RandomInt couvre toute la plage", $bMin & ".." & $bMax)
	__Life_Ok(_Nova_AnimFrame(0, 4, 10) = 0, "AnimFrame premiere image")
	__Life_Ok(_Nova_AnimFrame(0.1, 4, 10) = 1, "AnimFrame apres 1/10 s", "f=" & _Nova_AnimFrame(0.1, 4, 10))
	__Life_Ok(_Nova_AnimFrame(0.4, 4, 10) = 0, "AnimFrame boucle sur iNb", "f=" & _Nova_AnimFrame(0.4, 4, 10))
	__Life_Ok(_Nova_AnimFrame(1, 0) = 0 And @error = $NOVA_ERR_PARAM, "AnimFrame sans image", "@error=" & @error)
EndFunc   ;==>__Life_Hasard

; -----------------------------------------------------------------------------
; 10. scripted input : the base of pixel-reproducible tests
; -----------------------------------------------------------------------------
; #FUNCTION# ====================================================================================================================
; Name...........: __Life_Entrees
; Description ...: Injected keys read back as pressed, held and released.
; Syntax.........: __Life_Entrees()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_KeyInject
;                  _Nova_KeyHit
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Life_Entrees()
	__Life_Ok(_Nova_InputScript(1) = 1, "InputScript active le mode scripte")
	__Life_Ok(_Nova_KeyInject($NOVA_VK_RIGHT, 1) = 1, "KeyInject enfonce")
	__Life_Ok(_Nova_Key($NOVA_VK_RIGHT) = 1, "Key voit la touche injectee")
	__Life_Ok(_Nova_KeyHit($NOVA_VK_RIGHT) = 1, "KeyHit sur un nouvel appui")
	__Nova_PollKeyStates()
	__Life_Ok(_Nova_Key($NOVA_VK_RIGHT) = 1 And _Nova_KeyHit($NOVA_VK_RIGHT) = 0, "maintenue : Key oui, KeyHit non")
	__Life_Ok(_Nova_KeyInject($NOVA_VK_RIGHT, 0) = 1, "KeyInject relache")
	__Life_Ok(_Nova_KeyUp($NOVA_VK_RIGHT) = 1, "KeyUp sur un relachement")
	__Nova_PollKeyStates()
	__Life_Ok(_Nova_KeyUp($NOVA_VK_RIGHT) = 0, "KeyUp ne persiste pas")
	__Life_Ok(_Nova_KeyInject(999, 1) = 0, "KeyInject vk hors plage", "@error=" & @error)
	__Life_Ok(_Nova_InputScript(0) = 0, "InputScript rend la main au clavier")
	; gamepad : with no device nothing may move and nothing may crash
	__Life_Ok(_Nova_PadEnable(1) = 1, "PadEnable")
	__Life_Ok(_Nova_PadPoll() >= 0, "PadPoll sans manette")
	__Life_Ok(_Nova_PadPresent(0) = 0 Or _Nova_PadPresent(0) = 1, "PadPresent renvoie 0 ou 1", "p=" & _Nova_PadPresent(0))
	__Life_Ok(_Nova_PadAxis(0, 0) = 0, "PadAxis sans manette = 0", "a=" & _Nova_PadAxis(0, 0))
	__Life_Ok(_Nova_PadDown(0, 1) = 0, "PadDown sans manette")
	__Life_Ok(_Nova_PadHit(0, 1) = 0, "PadHit sans manette")
	__Life_Ok(_Nova_PadPOV(0) = -1, "PadPOV sans manette = -1", "p=" & _Nova_PadPOV(0))
EndFunc   ;==>__Life_Entrees

; -----------------------------------------------------------------------------
; 11. sound : MCI is not guaranteed on a machine with no audio device
; -----------------------------------------------------------------------------
; #FUNCTION# ====================================================================================================================
; Name...........: __Life_Son
; Description ...: MCI opens, plays, stops and closes without leaking aliases.
; Syntax.........: __Life_Son()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_SoundOpen
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Life_Son()
	$g_Son = _Nova_SoundOpen(@ScriptDir & "\data\coin.wav")
	If $g_Son = "" Then
		; the machine refuses both backends : the engine must say so, not pretend it played
		__Life_Ok(@error = $NOVA_ERR_UNSUPPORTED Or @error = $NOVA_ERR_NOTFOUND, "SoundOpen sans backend : erreur explicite", "@error=" & @error)
		__Life_Ok(_Nova_SoundPlay("nova1") = 0, "SoundPlay sur alias inconnu", "@error=" & @error)
		__Life_Ok(_Nova_SoundClose("nova1") = 0, "SoundClose sur alias inconnu")
		Return
	EndIf
	; a PCM wav answers "dsN" and owns pitch, pan and volume ; anything else answers "novaN"
	Local $bDS = StringLeft($g_Son, 2) = "ds"
	__Life_Ok($bDS Or StringLeft($g_Son, 4) = "nova", "SoundOpen rend un handle de l un des deux backends", $g_Son)
	__Life_Ok(_Nova_SoundPlay($g_Son, 500) = 1, "SoundPlay")
	__Life_Ok(_Nova_SoundStop($g_Son) = 1, "SoundStop")
	__Life_Ok(_Nova_SoundPitch($g_Son, 1.5) = ($bDS ? 1 : 0), "SoundPitch : " & ($bDS ? "accepte" : "dit non"), "@error=" & @error)
	__Life_Ok(_Nova_SoundPan($g_Son, -60) = ($bDS ? 1 : 0), "SoundPan : " & ($bDS ? "accepte" : "dit non"), "@error=" & @error)
	__Life_Ok(_Nova_SoundVolume($g_Son, 300) = ($bDS ? 1 : 0), "SoundVolume : " & ($bDS ? "accepte" : "dit non"), "@error=" & @error)
	__Life_Ok(_Nova_SoundPan("inconnu1", 50) = 0 And @error = $NOVA_ERR_UNSUPPORTED, "SoundPan sur un handle qui n est pas un wav", "@error=" & @error)
	__Life_Ok(_Nova_SoundPitch($g_Son, 0) = 0 And @error = $NOVA_ERR_PARAM, "SoundPitch : un rapport nul est refuse", "@error=" & @error)
	__Life_Ok(__NGm_DSVol(1000) = 0 And __NGm_DSVol(0) = -10000, "DSVol : les deux bouts de la course")
	__Life_Ok(Abs(__NGm_DSVol(500) + 6020) < 2, "DSVol : la moitie vaut -6 dB", "mB=" & __NGm_DSVol(500))
	__Life_Ok(_Nova_SoundClose($g_Son) = 1, "SoundClose")
	__Life_Ok(_Nova_SoundPitch($g_Son, 2) = 0 And @error = $NOVA_ERR_UNSUPPORTED, "SoundPitch apres fermeture", "@error=" & @error)
	; the slot freed above is handed straight back to the next wav
	Local $s2 = _Nova_SoundOpen(@ScriptDir & "\data\coin.wav")
	__Life_Ok($bDS ? $s2 = $g_Son : StringLeft($s2, 4) = "nova", "SoundOpen : le slot libre est redonne", "h=" & $s2)
	__Life_Ok(_Nova_SoundPlay($s2) = 1, "SoundPlay sur le slot recycle")
	__Life_Ok(_Nova_SoundClose($s2) = 1, "SoundClose du slot recycle")
	__Life_Ok(_Nova_SoundOpen(@ScriptDir & "\data\absent.wav") = 0, "SoundOpen fichier absent", "@error=" & @error)
	__Life_Ok(_Nova_MusicPlay(@ScriptDir & "\data\absent.wav") = 0 And @error = $NOVA_ERR_NOTFOUND, "MusicPlay fichier absent", "@error=" & @error)
	__Life_Ok(_Nova_MusicStop() = 1, "MusicStop sans musique")
EndFunc   ;==>__Life_Son


; -----------------------------------------------------------------------------
; 10b. dynamics: spin, caps, friction, per-body data, timed animations
; -----------------------------------------------------------------------------
; #FUNCTION# ====================================================================================================================
; Name...........: __Life_Dynamique
; Description ...: Checks the body dynamics slots and the animation objects against hand-computed values.
; Syntax.........: __Life_Dynamique()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_BodyStep
;                  _Nova_AnimFrameAt
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Life_Dynamique()
	Local $fDt = 1 / 60, $i

	; linear friction: 100 px/s losing 200 px/s^2 stops after exactly half a second
	Local $b = _Nova_BodyCreate(0, 0, 4, 4)
	$b[$NOVA_BODY_VX] = 100
	$b[$NOVA_BODY_FRICTION] = 200
	_Nova_BodyStep(0, $b, $fDt, 0, 900)
	__Life_Ok(Abs($b[$NOVA_BODY_VX] - (100 - 200 / 60.0)) < 0.000001, "Friction : un pas de 200 px/s^2", "vx=" & $b[$NOVA_BODY_VX])
	For $i = 1 To 60
		_Nova_BodyStep(0, $b, $fDt, 0, 900)
	Next
	__Life_Ok($b[$NOVA_BODY_VX] = 0, "Friction : jamais de franchissement de 0", "vx=" & $b[$NOVA_BODY_VX])

	; angular acceleration with no inertia: av gains aacc*dt every step
	$b = _Nova_BodyCreate(0, 0, 4, 4)
	$b[$NOVA_BODY_AACC] = 60
	For $i = 1 To 10
		_Nova_BodyStep(0, $b, $fDt, 0, 900)
	Next
	; av = 10 * (60/60) = 10 deg/s, angle = (1+2+...+10)/60 = 55/60
	__Life_Ok(Abs($b[$NOVA_BODY_AV] - 10) < 0.000001, "Acceleration angulaire : av apres 10 pas", "av=" & $b[$NOVA_BODY_AV])
	__Life_Ok(Abs($b[$NOVA_BODY_ANGLE] - 55 / 60.0) < 0.000001, "Acceleration angulaire : angle integre", "a=" & $b[$NOVA_BODY_ANGLE])

	; the cap holds even while the torque keeps pushing
	$b = _Nova_BodyCreate(0, 0, 4, 4)
	$b[$NOVA_BODY_AACC] = 600
	$b[$NOVA_BODY_AVMAX] = 50
	For $i = 1 To 200
		_Nova_BodyStep(0, $b, $fDt, 0, 900)
	Next
	__Life_Ok($b[$NOVA_BODY_AV] = 50, "Vitesse angulaire max : plafonnee", "av=" & $b[$NOVA_BODY_AV])

	; angular inertia alone brings a spinning body down, and stops there
	$b = _Nova_BodyCreate(0, 0, 4, 4)
	$b[$NOVA_BODY_AV] = 100
	$b[$NOVA_BODY_AINERTIA] = 1200
	For $i = 1 To 30
		_Nova_BodyStep(0, $b, $fDt, 0, 900)
	Next
	__Life_Ok($b[$NOVA_BODY_AV] = 0, "Inertie angulaire : retour a 0 sans trembler", "av=" & $b[$NOVA_BODY_AV])

	; the angle stays inside 0..359 after many turns
	$b = _Nova_BodyCreate(0, 0, 4, 4)
	$b[$NOVA_BODY_AV] = 10800 ; 30 turns per second
	For $i = 1 To 60
		_Nova_BodyStep(0, $b, $fDt, 0, 900)
	Next
	__Life_Ok($b[$NOVA_BODY_ANGLE] >= 0 And $b[$NOVA_BODY_ANGLE] < 360, "Angle : toujours plie dans 0..359", "a=" & $b[$NOVA_BODY_ANGLE])

	; linear acceleration slots feed the velocity, gravity stays a parameter
	$b = _Nova_BodyCreate(0, 0, 4, 4)
	$b[$NOVA_BODY_AX] = 300
	$b[$NOVA_BODY_AY] = -600
	_Nova_BodyStep(0, $b, $fDt, 0, 900)
	__Life_Ok(Abs($b[$NOVA_BODY_VX] - 5) < 0.000001 And Abs($b[$NOVA_BODY_VY] + 10) < 0.000001, _
			"AX/AY : forces appliquees a la vitesse", "vx=" & $b[$NOVA_BODY_VX] & " vy=" & $b[$NOVA_BODY_VY])

	; free flight: the documentation promises map 0, and until 2026-11-05 the body
	; only read its velocity slots while the position stayed exactly where it was
	$b = _Nova_BodyCreate(100, 100, 4, 4)
	$b[$NOVA_BODY_VY] = 400
	For $i = 1 To 60
		_Nova_BodyStep(0, $b, $fDt, 0, 900)
	Next
	__Life_Ok(Abs($b[$NOVA_BODY_X] - 100) < 0.001 And Abs($b[$NOVA_BODY_Y] - 500) < 0.001, _
			"Vol libre : BodyStep(0) deplace vraiment le corps", "x=" & $b[$NOVA_BODY_X] & " y=" & $b[$NOVA_BODY_Y])
	__Life_Ok($b[$NOVA_BODY_GROUND] = 0 And $b[$NOVA_BODY_HIT] = $NOVA_HIT_NONE, _
			"Vol libre : ni sol, ni mur, ni masque de collision", "hit=" & $b[$NOVA_BODY_HIT])
	__Life_Ok(_Nova_BodyMove(0, $b, -37.5, 0) = $NOVA_HIT_NONE And @error = 0 And _
			Abs($b[$NOVA_BODY_X] - 62.5) < 0.001, "Vol libre : BodyMove(0) accepte le deplacement", _
			"x=" & $b[$NOVA_BODY_X] & " @error=" & @error)

	; the data slot carries anything the game wants, including the number 0
	$b = _Nova_BodyCreate(0, 0, 4, 4)
	__Life_Ok(_Nova_BodyData($b) = 0, "BodyData : case libre au depart", "v=" & _Nova_BodyData($b))
	_Nova_BodyData($b, "cle")
	__Life_Ok(_Nova_BodyData($b) = "cle", "BodyData : une chaine", "v=" & _Nova_BodyData($b))
	_Nova_BodyData($b, 0)
	__Life_Ok(_Nova_BodyData($b) = 0 And @error = 0, "BodyData : le chiffre 0 est bien une ecriture", "v=" & _Nova_BodyData($b))
	_Nova_BodyData($b, -1)
	__Life_Ok(_Nova_BodyData($b) = -1, "BodyData : -1 passe pour une valeur", "v=" & _Nova_BodyData($b))

	; animations with their own per-frame durations
	Local $a = _Nova_AnimCreate()
	__Life_Ok($a >= 1, "AnimCreate : id different de 0", "id=" & $a)
	__Life_Ok(_Nova_AnimAdd($a, 0.25) = 0 And _Nova_AnimAdd($a, 0.125) = 1 And _Nova_AnimAdd($a, 0.5) = 2, _
			"AnimAdd : trois frames rangees", "@error=" & @error)
	__Life_Ok(_Nova_AnimFrames($a) = 3, "AnimFrames", "n=" & _Nova_AnimFrames($a))
	__Life_Ok(Abs(_Nova_AnimDuration($a) - 0.875) < 0.000001, "AnimDuration : somme des frames", "t=" & _Nova_AnimDuration($a))
	__Life_Ok(_Nova_AnimAdd($a, 0) = 0, "AnimAdd : duree nulle refusee", "@error=" & @error)
	; every duration below is exact in binary (0.25, 0.125, 0.5) so the seams are provable
	__Life_Ok(_Nova_AnimFrameAt($a, 0) = 0, "AnimFrameAt : t=0 -> 0")
	__Life_Ok(_Nova_AnimFrameAt($a, 0.24) = 0, "AnimFrameAt : juste avant la charniere -> 0")
	__Life_Ok(_Nova_AnimFrameAt($a, 0.25) = 1, "AnimFrameAt : la charniere appartient a la frame suivante -> 1")
	__Life_Ok(_Nova_AnimFrameAt($a, 0.37) = 1, "AnimFrameAt : au milieu de la deuxieme -> 1")
	__Life_Ok(_Nova_AnimFrameAt($a, 0.375) = 2, "AnimFrameAt : t=0.375 -> 2")
	__Life_Ok(_Nova_AnimFrameAt($a, 0.87) = 2, "AnimFrameAt : juste avant la boucle -> 2")
	__Life_Ok(_Nova_AnimFrameAt($a, 0.875) = 0, "AnimFrameAt : un cycle plus loin -> 0")
	__Life_Ok(_Nova_AnimFrameAt($a, 1.75) = 0, "AnimFrameAt : deux cycles -> 0")
	__Life_Ok(_Nova_AnimFrameAt($a, 1.25) = 2, "AnimFrameAt : un cycle et 0.375 -> 2", "f=" & _Nova_AnimFrameAt($a, 1.25))
	__Life_Ok(_Nova_AnimFrameAt($a, -0.1) = 2, "AnimFrameAt : temps negatif remonte le cycle", "f=" & _Nova_AnimFrameAt($a, -0.1))
	__Life_Ok(_Nova_AnimFree($a) = 1 And _Nova_AnimFrames($a) = 0, "AnimFree : la table est videe")
	__Life_Ok(_Nova_AnimFrameAt($a, 0) = 0 And @error = $NOVA_ERR_PARAM, "AnimFrameAt sur animation libre", "@error=" & @error)
	__Life_Ok(_Nova_AnimCreate() = $a, "AnimCreate : le slot libre est redonne", "id=" & $a)

	; the overlay stays silent unless the game asks for it
	__Life_Ok(_Nova_DebugSet() = 0, "DebugSet : eteint par defaut", "d=" & _Nova_DebugSet())
	__Life_Ok(_Nova_DebugBody($b) = 0, "DebugBody : rien ne se dessine sans drapeaux")
	__Life_Ok(_Nova_DebugSet($NOVA_DEBUG_ALL) = 15, "DebugSet : tous les drapeaux", "d=" & _Nova_DebugSet())
	__Life_Ok(_Nova_DebugBody($b) = 1, "DebugBody : dessine quand le mode est actif")
	__Life_Ok(_Nova_DebugBody("pas un corps") = 0 And @error = $NOVA_ERR_PARAM, "DebugBody : refus d'un faux corps", "@error=" & @error)
	_Nova_DebugSet(0)
EndFunc   ;==>__Life_Dynamique

; #FUNCTION# ====================================================================================================================
; Name...........: __Life_Geometrie
; Description ...: Checks the angle and vector helpers against values computed by hand.
; Syntax.........: __Life_Geometrie()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_Angle
;                  _Nova_VecFromAngle
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Life_Geometrie()
	__Life_Ok(_Nova_Angle(0, 0, 10, 0) = 0, "Angle : droite = 0", "a=" & _Nova_Angle(0, 0, 10, 0))
	__Life_Ok(_Nova_Angle(0, 0, 0, 10) = 90, "Angle : bas = 90 (y descend)", "a=" & _Nova_Angle(0, 0, 0, 10))
	__Life_Ok(_Nova_Angle(0, 0, -10, 0) = 180, "Angle : gauche = 180", "a=" & _Nova_Angle(0, 0, -10, 0))
	__Life_Ok(_Nova_Angle(0, 0, 0, -10) = 270, "Angle : haut = 270", "a=" & _Nova_Angle(0, 0, 0, -10))
	__Life_Ok(Abs(_Nova_Angle(0, 0, 10, 10) - 45) < 0.000001, "Angle : diagonale = 45", "a=" & _Nova_Angle(0, 0, 10, 10))
	__Life_Ok(_Nova_Angle(5, 5, 5, 5) = 0, "Angle : point sur point = 0 par convention")
	__Life_Ok(_Nova_AngleNorm(-10) = 350, "AngleNorm : -10 -> 350", "a=" & _Nova_AngleNorm(-10))
	__Life_Ok(_Nova_AngleNorm(720) = 0, "AngleNorm : tour complet -> 0", "a=" & _Nova_AngleNorm(720))
	__Life_Ok(_Nova_AngleNorm(360) = 0, "AngleNorm : 360 ne reste pas a 360", "a=" & _Nova_AngleNorm(360))
	__Life_Ok(_Nova_AngleNorm(449.5) = 89.5, "AngleNorm : au-dela d'un tour", "a=" & _Nova_AngleNorm(449.5))
	__Life_Ok(_Nova_AngleDiff(350, 10) = 20, "AngleDiff : 350 vers 10 = +20", "d=" & _Nova_AngleDiff(350, 10))
	__Life_Ok(_Nova_AngleDiff(10, 350) = -20, "AngleDiff : le chemin inverse", "d=" & _Nova_AngleDiff(10, 350))
	__Life_Ok(_Nova_AngleDiff(0, 181) = -179, "AngleDiff : jamais plus de 180", "d=" & _Nova_AngleDiff(0, 181))
	__Life_Ok(_Nova_AngleDiff(-90, 90) = -180, "AngleDiff : demi-tour, le sens est donne par la convention", "d=" & _Nova_AngleDiff(-90, 90))
	__Life_Ok(_Nova_AngleFromVec(-1, 0) = 180, "AngleFromVec : vecteur vers la gauche")
	__Life_Ok(_Nova_AngleFromVec(0, 0) = 0, "AngleFromVec : vecteur nul = 0")
	Local $v = _Nova_VecFromAngle(0, 10)
	__Life_Ok(Abs($v[0] - 10) < 0.000001 And Abs($v[1]) < 0.000001, "VecFromAngle : 0 degre = +x", "x=" & $v[0] & " y=" & $v[1])
	$v = _Nova_VecFromAngle(90, 10)
	__Life_Ok(Abs($v[0]) < 0.000001 And Abs($v[1] - 10) < 0.000001, "VecFromAngle : 90 degre = +y", "x=" & $v[0] & " y=" & $v[1])
	$v = _Nova_VecFromAngle(225, 4)
	__Life_Ok(Abs($v[0] + 2.8284271) < 0.0001 And Abs($v[1] + 2.8284271) < 0.0001, "VecFromAngle : 225 degres", "x=" & $v[0] & " y=" & $v[1])
	__Life_Ok(Abs(_Nova_Dist(1, 2, 4, 6) - 5) < 0.000001, "Dist : triangle 3-4-5", "d=" & _Nova_Dist(1, 2, 4, 6))
	; round trip: angle, then vector, then angle again
	Local $w = _Nova_VecFromAngle(137, 3)
	__Life_Ok(Abs(_Nova_AngleDiff(137, _Nova_AngleFromVec($w[0], $w[1]))) < 0.000001, "Aller-retour angle -> vecteur -> angle")
EndFunc   ;==>__Life_Geometrie

; -----------------------------------------------------------------------------
; 12. shutdown then restart inside the SAME process
; -----------------------------------------------------------------------------
; #FUNCTION# ====================================================================================================================
; Name...........: __Life_Cycle
; Description ...: The engine can be created again after being destroyed.
; Syntax.........: __Life_Cycle()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_Destroy
;                  _Nova_Create
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Life_Cycle()
	__Life_Ok(_Nova_Destroy() = 1, "Destroy")
	__Life_Ok(_Nova_Destroy() = 1, "Destroy deux fois : rien ne casse", "@error=" & @error)
	_Nova_FillRect(0, 0, 4, 4, 0)
	__Life_Ok(@error = $NOVA_ERR_STATE, "FillRect apres Destroy", "@error=" & @error)
	__Life_Ok(_Nova_LoadImage(@ScriptDir & "\data\tiles16.png") = 0, "LoadImage apres Destroy", "@error=" & @error)
	__Life_Ok(_Nova_TileAt($g_iMap, 3, 2) = "", "les cartes sont videes par Destroy")
	__Life_Ok(_Nova_ImageCount() = 0, "plus aucune image declaree", "n=" & _Nova_ImageCount())
	; second life : the vtable survived, everything must start again
	__Life_Ok(_Nova_Create("Nova - lifecycle 2", 320, 240, 0) = 1, "Create apres Destroy", _Nova_LastError())
	__Life_Ok(_Nova_Width() = 320 And _Nova_Height() = 240, "nouvelles dimensions", _Nova_Width() & "x" & _Nova_Height())
	$g_hTuiles = _Nova_LoadImage(@ScriptDir & "\data\tiles16.png")
	__Life_Ok($g_hTuiles >= 1, "LoadImage apres rallumage", "poignee=" & $g_hTuiles)
	_Nova_Destroy()
EndFunc   ;==>__Life_Cycle

; -----------------------------------------------------------------------------
; Scenes used by the stack test : they draw nothing, they count
; -----------------------------------------------------------------------------
; #FUNCTION# ====================================================================================================================
; Name...........: Up_test
; Description ...: Logic step used while the loop runs.
; Syntax.........: Up_test($fDt)
; Parameters ....: $fDt - elapsed seconds
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func Up_test($fDt)
	$g_iUpTest += 1
	; on the second call the scene removes itself
	If $g_iUpTest >= 2 Then Return _Nova_ScenePop()
	Return 1
EndFunc   ;==>Up_test

; #FUNCTION# ====================================================================================================================
; Name...........: Dr_test
; Description ...: Draw step used while the loop runs.
; Syntax.........: Dr_test()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func Dr_test()
	$g_iDrTest += 1
	Return 1
EndFunc   ;==>Dr_test

; #FUNCTION# ====================================================================================================================
; Name...........: Up_miroir
; Description ...: Logic of the mirror scene, drawn twice for the pixel comparison.
; Syntax.........: Up_miroir($fDt)
; Parameters ....: $fDt - elapsed seconds
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: Dr_miroir
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func Up_miroir($fDt)
	Return 1
EndFunc   ;==>Up_miroir

; #FUNCTION# ====================================================================================================================
; Name...........: Dr_miroir
; Description ...: Draw of the mirror scene, the same pixels on GPU and on the capture target.
; Syntax.........: Dr_miroir()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_Capture
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func Dr_miroir()
	Return 1
EndFunc   ;==>Dr_miroir

; -----------------------------------------------------------------------------
; Body of the test
; -----------------------------------------------------------------------------
__Life_AvantInit()
__Life_Moteur()
__Life_Tuiles()
__Life_Physique()
__Life_Camera()
__Life_Particules()
__Life_Sauvegarde()
__Life_Scenes()
__Life_Hasard()
__Life_Dynamique()
__Life_Geometrie()
__Life_Entrees()
__Life_Son()
__Life_Cycle()
__Life_Ecrire()
Exit $g_iEchec
