; #INDEX# =======================================================================================================================
; Title .........: Nova - core services
; AutoIt Version : 3.3.16.1
; Language ......: English
; Description ...: Shared engine services: vtable access, interface identifiers, HRESULT names,
;                  the journal, 0xAARRGGBB colours, numeric helpers and struct pools.
;                  Vtable indexes come from NovaABI.au3, generated from the official headers -
;                  no positional tags, so a method can never be called at the wrong slot.
; Author(s) .....: Numeric1
; Copyright .....: (C) 2026 Numeric1
; License .......: MIT - see the LICENSE file at the package root
; ===============================================================================================================================
#include-once

#include "NovaABI.au3"


; #CURRENT# =====================================================================================================================
;_Nova_Alpha
;_Nova_Angle
;_Nova_AngleDiff
;_Nova_AngleFromVec
;_Nova_AngleNorm
;_Nova_Clamp
;_Nova_Dist
;_Nova_FreeLibs
;_Nova_HRText
;_Nova_LastError
;_Nova_Lerp
;_Nova_LoadCoreLibs
;_Nova_LoadLib
;_Nova_Max
;_Nova_Min
;_Nova_RGB
;_Nova_RGBA
;_Nova_SetLog
;_Nova_Sign
;_Nova_Sqrt
;_Nova_VecFromAngle
;_Nova_Version
; ===============================================================================================================================

; #INTERNAL# ====================================================================================================================
;__Nova_AddRef
;__Nova_ColorSplit
;__Nova_ColorToStruct
;__Nova_Fail
;__Nova_FN
;__Nova_FNC
;__Nova_GUIDPool
;__Nova_HiWord
;__Nova_HRName
;__Nova_IID
;__Nova_Log
;__Nova_LoWord
;__Nova_NeedInit
;__Nova_Pool
;__Nova_PoolAt
;__Nova_QI
;__Nova_Release
;__Nova_ReleaseAllTracked
;__Nova_S16
;__Nova_Track
; ===============================================================================================================================
Global Const $NOVA_VERSION = "1.0.0"
Global Const $NOVA_BUILD = 1

; ---- error codes: every _Nova_* function returns 0 and sets @error ----
Global Const $NOVA_ERR_PARAM = 1        ; invalid parameter
Global Const $NOVA_ERR_INIT = 2         ; engine not initialised
Global Const $NOVA_ERR_DLL = 3          ; DLL call failed
Global Const $NOVA_ERR_HR = 4           ; negative HRESULT (COM failure)
Global Const $NOVA_ERR_NOMEM = 5        ; pool exhausted
Global Const $NOVA_ERR_NOTFOUND = 6     ; unknown resource
Global Const $NOVA_ERR_STATE = 7        ; call in the wrong state (drawing outside BeginDraw)
Global Const $NOVA_ERR_FULL = 8         ; capacity reached
Global Const $NOVA_ERR_IO = 9           ; unreadable file
Global Const $NOVA_ERR_UNSUPPORTED = 10 ; not available on this system

Global Const $NOVA_D2DERR_RECREATE_TARGET = -2121521164 ; 0x8899000C
Global Const $NOVA_DXGI_ERROR_DEVICE_REMOVED = -2005398524 ; 0x887A0004
Global Const $NOVA_DXGI_ERROR_DEVICE_RESET = -2005398523 ; 0x887A0005

; ---- global state (one engine instance per script: a deliberate choice,
;      it is what keeps the API easy to pick up) ----
Global $g_NOVA_Init = 0
Global $g_NOVA_Verbose = 2
Global $g_NOVA_LogFile = ""
Global $g_NOVA_LastError = ""
Global $g_NOVA_Cleanups[64]
Global $g_NOVA_CleanupN = 0

; IID pool: one block of 16*128 bytes, used round robin. An IID must never
; outlive the call that consumes it (QueryInterface, CreateFactory).
Global $g_NOVA_GUIDPool = 0
Global $g_NOVA_GUIDNext = 0
Global Const $NOVA_GUID_SLOTS = 128

; Native pointer width and maximum Windows structure alignment.
Global Const $NOVA_PTR = (@AutoItX64 ? 8 : 4)
Global Const $NOVA_STRUCT_ALIGN = "align 8;"

; =============================================================================
; Journal
; =============================================================================

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_SetLog
; Description ...: Routes the engine journal to a file and chooses how much detail it keeps.
; Syntax.........: _Nova_SetLog($sChemin [, $iNiveau = 2])
; Parameters ....: $sChemin - full path of the journal file (UTF-8, replaced on each call)
;                  $iNiveau - 0 = off, 1 = errors only, 2 = errors and warnings (default), 3 = full trace
; Return values .: Success: 1.
;                  Failure: 0 and @error = $NOVA_ERR_IO when the file cannot be created.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Level 0 only switches logging off, no file is touched. May be called before _Nova_Create().
; Related .......: _Nova_LastError
;                  __Nova_Log
; Link ..........: 
; Example .......: _Nova_SetLog(@ScriptDir & "\nova.log", 3)
; ===============================================================================================================================
Func _Nova_SetLog($sChemin, $iNiveau = 2)
	$g_NOVA_LogFile = $sChemin
	$g_NOVA_Verbose = $iNiveau
	If $iNiveau = 0 Then Return 1
	Local $h = FileOpen($sChemin, 2 + 8 + 1) ; overwrite + UTF-8
	If $h = -1 Then Return SetError($NOVA_ERR_IO, 0, 0)
	FileWriteLine($h, "Nova " & $NOVA_VERSION & " - log du " & @YEAR & "-" & @MON & "-" & @MDAY)
	FileClose($h)
	Return 1
EndFunc   ;==>_Nova_SetLog

; #FUNCTION# ====================================================================================================================
; Name...........: __Nova_Log
; Description ...: Appends one timestamped line when the message level is enabled.
; Syntax.........: __Nova_Log($iNiveau, $sMsg)
; Parameters ....: $iNiveau - severity of this line, compared to $iNiveau given to _Nova_SetLog()
;                  $sMsg - text without line break
; Return values .: Success: 1. Failure: 0 when logging is off or the file is unavailable.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_SetLog
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Nova_Log($iNiveau, $sMsg)
	If $g_NOVA_Verbose < $iNiveau Or $g_NOVA_LogFile = "" Then Return 0
	Local $h = FileOpen($g_NOVA_LogFile, 1 + 8) ; append, binaire-sans-troncature
	If $h = -1 Then Return 0
	FileWriteLine($h, "[" & @HOUR & ":" & @MIN & ":" & @SEC & "." & @MSEC & "] " & $sMsg)
	FileClose($h)
	Return 1
EndFunc   ;->__Nova_Log

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_LastError
; Description ...: Returns the last engine failure as a sentence a developer can read.
; Syntax.........: _Nova_LastError()
; Parameters ....: (none)
; Return values .: String - empty as long as nothing failed since _Nova_Create().
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Every public function that gives up writes its reason here before returning 0, so read it right after the failing call.
; Related .......: _Nova_SetLog
;                  __Nova_Fail
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_LastError()
	Return $g_NOVA_LastError
EndFunc   ;==>_Nova_LastError

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_Version
; Description ...: Returns the engine version as a dotted string.
; Syntax.........: _Nova_Version()
; Parameters ....: (none)
; Return values .: String - for example 1.0.0.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: $NOVA_VERSION
;                  $NOVA_BUILD
; Link ..........: 
; Example .......: ConsoleWrite(_Nova_Version() & @LF)
; ===============================================================================================================================
Func _Nova_Version()
	Return $NOVA_VERSION
EndFunc   ;==>_Nova_Version

; =============================================================================
; HRESULT
; =============================================================================

; #FUNCTION# ====================================================================================================================
; Name...........: __Nova_HRName
; Description ...: Translates a COM HRESULT into its symbolic name.
; Syntax.........: __Nova_HRName($hr)
; Parameters ....: $hr - signed return code of a COM call
; Return values .: String - symbolic name, or the hexadecimal code when it is not known.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Only the codes this engine can actually meet are listed; anything else shows as 0x........ so an unknown code stays visible instead of looking like success.
; Related .......: _Nova_HRText
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Nova_HRName($hr)
	$hr = BitAND($hr, 0xFFFFFFFF)
	Switch $hr
		Case 0x00000000
			Return "S_OK"
		Case 0x00000001
			Return "S_FALSE"
		Case 0x80004001
			Return "E_NOTIMPL"
		Case 0x80004002
			Return "E_NOINTERFACE"
		Case 0x80004003
			Return "E_POINTER"
		Case 0x80004005
			Return "E_FAIL"
		Case 0x80070057
			Return "E_INVALIDARG"
		Case 0x8007000E
			Return "E_OUTOFMEMORY"
		Case 0x80070002
			Return "ERROR_FILE_NOT_FOUND"
		Case 0x80070005
			Return "E_ACCESSDENIED"
		Case 0x88990001
			Return "D2DERR_WRONG_STATE"
		Case 0x88990002
			Return "D2DERR_NOT_INITIALIZED"
		Case 0x8899000C
			Return "D2DERR_RECREATE_TARGET"
		Case 0x88990013
			Return "D2DERR_INVALID_CALL"
		Case 0x887A0001
			Return "DXGI_ERROR_UNSUPPORTED"
		Case 0x887A0004
			Return "DXGI_ERROR_DEVICE_REMOVED"
		Case 0x887A0005
			Return "DXGI_ERROR_DEVICE_RESET"
		Case 0x887A0006
			Return "DXGI_ERROR_DEVICE_HUNG"
		Case 0x887A000A
			Return "DXGI_ERROR_INVALID_CALL"
		Case Else
			Return "0x" & Hex($hr, 8)
	EndSwitch
EndFunc   ;->__Nova_HRName

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_HRText
; Description ...: Describes a COM HRESULT or a Win32 error code in plain text.
; Syntax.........: _Nova_HRText($hr)
; Parameters ....: $hr - code returned by COM, or a Win32 error from @error after DllCall()
; Return values .: String - name and hexadecimal code.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: A positive code beyond 1 is a Win32 error (GetLastError), not an HRESULT : the label says so.
; Related .......: __Nova_HRName
;                  __Nova_Fail
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_HRText($hr)
	If $hr > 1 Then Return "code Win32 " & $hr & " (0x" & Hex($hr, 8) & ")"
	Return __Nova_HRName($hr) & " (0x" & Hex(BitAND($hr, 0xFFFFFFFF), 8) & ")"
EndFunc   ;==>_Nova_HRText

; #FUNCTION# ====================================================================================================================
; Name...........: __Nova_Fail
; Description ...: Records a failure, then hands back the SetError() call the caller must return.
; Syntax.........: __Nova_Fail($sContexte, $hr [, $iErr = $NOVA_ERR_HR])
; Parameters ....: $sContexte - prefix naming the failing call site
;                  $hr - COM or Win32 code to describe
;                  $iErr - @error value the caller should hand to the user ($NOVA_ERR_HR by default)
; Return values .: Always 0. Write it as: Return __Nova_Fail(...)
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_LastError
;                  _Nova_HRText
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Nova_Fail($sContexte, $hr, $iErr = $NOVA_ERR_HR)
	$g_NOVA_LastError = $sContexte & " : " & _Nova_HRText($hr)
	__Nova_Log(1, $g_NOVA_LastError)
	Return SetError($iErr, $hr, 0)
EndFunc   ;->__Nova_Fail

; =============================================================================
; Graphics libraries
; DllCall maps the DLL for the call only, and never registers it in the
; process module list: the vtables of the created objects then point at
; unmapped pages (ReadProcessMemory -> error 299) and the first method
; call is an access violation. LoadLibraryExW BEFORE the first DllCall
; is therefore mandatory for d2d1 / d3d11 / dxgi / dwrite / windowscodecs.
; =============================================================================

Global $g_NOVA_LibName[8]
Global $g_NOVA_LibHandle[8]
Global $g_NOVA_LibN = 0

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_LoadLib
; Description ...: Loads a system DLL once and hands back the same handle on every later call.
; Syntax.........: _Nova_LoadLib($sDll)
; Parameters ....: $sDll - file name only, for example d2d1.dll
; Return values .: Success: module handle.
;                  Failure: 0 and @error = $NOVA_ERR_PARAM (empty name), $NOVA_ERR_FULL (8 modules already loaded) or $NOVA_ERR_DLL (file missing).
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Never call FreeLibrary() on the result: _Nova_FreeLibs() owns those handles.
; Related .......: _Nova_LoadCoreLibs
;                  _Nova_FreeLibs
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_LoadLib($sDll)
	If $sDll = "" Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	Local $i
	For $i = 0 To $g_NOVA_LibN - 1
		If $g_NOVA_LibName[$i] = $sDll Then Return $g_NOVA_LibHandle[$i]
	Next
	If $g_NOVA_LibN >= 8 Then Return SetError($NOVA_ERR_FULL, 0, 0)
	Local $a = DllCall("kernel32.dll", "handle", "LoadLibraryExW", "wstr", $sDll, "ptr", 0, "dword", 0)
	If @error Or Not IsArray($a) Or $a[0] = 0 Then
		$g_NOVA_LastError = "_Nova_LoadLib : " & $sDll & " introuvable sur ce systeme"
		__Nova_Log(1, $g_NOVA_LastError)
		Return SetError($NOVA_ERR_DLL, 0, 0)
	EndIf
	$g_NOVA_LibName[$g_NOVA_LibN] = $sDll
	$g_NOVA_LibHandle[$g_NOVA_LibN] = $a[0]
	$g_NOVA_LibN += 1
	__Nova_Log(3, "LoadLibrary " & $sDll & " -> 0x" & Hex($a[0]))
	Return $a[0]
EndFunc   ;==>_Nova_LoadLib

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_LoadCoreLibs
; Description ...: Loads the five DLLs the engine needs: d3d11, dxgi, d2d1, dwrite and windowscodecs.
; Syntax.........: _Nova_LoadCoreLibs()
; Parameters ....: (none)
; Return values .: Success: 1. Failure: 0 and @error = $NOVA_ERR_UNSUPPORTED.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: _Nova_LastError() names the missing library, which is how a user finds out the machine lacks the Media Feature Pack.
; Related .......: _Nova_LoadLib
;                  _Nova_Create
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_LoadCoreLibs()
	Local $aNeed[5] = ["d3d11.dll", "dxgi.dll", "d2d1.dll", "dwrite.dll", "windowscodecs.dll"]
	Local $i, $nManquant = 0
	For $i = 0 To 4
		If _Nova_LoadLib($aNeed[$i]) = 0 Then $nManquant += 1
	Next
	Return $nManquant = 0 ? 1 : SetError($NOVA_ERR_UNSUPPORTED, 0, 0)
EndFunc   ;==>_Nova_LoadCoreLibs

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_FreeLibs
; Description ...: Releases every handle taken by _Nova_LoadLib(), last loaded first.
; Syntax.........: _Nova_FreeLibs()
; Parameters ....: (none)
; Return values .: Always 1.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Called by _Nova_Destroy(); running it twice is harmless.
; Related .......: _Nova_LoadLib
;                  _Nova_Destroy
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_FreeLibs()
	Local $i
	For $i = $g_NOVA_LibN - 1 To 0 Step -1
		If $g_NOVA_LibHandle[$i] <> 0 Then DllCall("kernel32.dll", "bool", "FreeLibrary", "handle", $g_NOVA_LibHandle[$i])
		$g_NOVA_LibName[$i] = ""
		$g_NOVA_LibHandle[$i] = 0
	Next
	$g_NOVA_LibN = 0
	Return 1
EndFunc   ;==>_Nova_FreeLibs

; =============================================================================
; IID
; =============================================================================

; #FUNCTION# ====================================================================================================================
; Name...........: __Nova_GUIDPool
; Description ...: Reserves, once and for all, the memory that holds the GUID structs.
; Syntax.........: __Nova_GUIDPool()
; Parameters ....: (none)
; Return values .: Success: DllStruct covering the whole pool. Failure: 0 when the allocation fails.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: One block instead of a DllStructCreate per COM call: the render loop never allocates.
; Related .......: __Nova_IID
;                  __Nova_Pool
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Nova_GUIDPool()
	If $g_NOVA_GUIDPool = 0 Then
		$g_NOVA_GUIDPool = DllStructCreate("byte[" & (16 * $NOVA_GUID_SLOTS) & "]")
		If @error Or $g_NOVA_GUIDPool = 0 Then Return 0
		$g_NOVA_GUIDNext = 0
	EndIf
	Return $g_NOVA_GUIDPool
EndFunc   ;->__Nova_GUIDPool

; #FUNCTION# ====================================================================================================================
; Name...........: __Nova_IID
; Description ...: Turns a GUID string into a pointer to the bytes COM expects.
; Syntax.........: __Nova_IID($sGuid)
; Parameters ....: $sGuid - {XXXXXXXX-XXXX-XXXX-XXXX-XXXXXXXXXXXX} or the 32 bare hex digits
; Return values .: Success: pointer to 16 bytes.
;                  Failure: 0 - bad format or allocation refused.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Data1, Data2 and Data3 are stored little endian, Data4 keeps written order. Pool slots are reused round robin, so the pointer is only good until $NOVA_GUID_SLOTS further calls: copy it if you keep it.
; Related .......: __Nova_GUIDPool
;                  __Nova_QI
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Nova_IID($sGuid)
	Local $s = StringStripWS($sGuid, 8)
	$s = StringReplace($s, "{", "")
	$s = StringReplace($s, "}", "")
	$s = StringReplace($s, "-", "")
	If StringLen($s) <> 32 Then Return 0
	Local $t = __Nova_GUIDPool()
	If $t = 0 Then Return 0
	Local $p = DllStructGetPtr($t) + $g_NOVA_GUIDNext * 16
	$g_NOVA_GUIDNext = Mod($g_NOVA_GUIDNext + 1, $NOVA_GUID_SLOTS)
	Local $i, $b
	; Data1: 4 bytes, least significant byte first (positions 7-8, 5-6, 3-4, 1-2)
	For $i = 0 To 3
		$b = Number("0x" & StringMid($s, 7 - $i * 2, 2))
		DllStructSetData(DllStructCreate("byte", $p + $i), 1, $b)
	Next
	; Data2, Data3: 2 bytes each, same rule
	For $i = 0 To 1
		DllStructSetData(DllStructCreate("byte", $p + 4 + (1 - $i)), 1, Number("0x" & StringMid($s, 9 + $i * 2, 2)))
		DllStructSetData(DllStructCreate("byte", $p + 6 + (1 - $i)), 1, Number("0x" & StringMid($s, 13 + $i * 2, 2)))
	Next
	; Data4: 8 bytes in written order
	For $i = 0 To 7
		DllStructSetData(DllStructCreate("byte", $p + 8 + $i), 1, Number("0x" & StringMid($s, 17 + $i * 2, 2)))
	Next
	Return $p
EndFunc   ;->__Nova_IID

; =============================================================================
; Virtual method tables
; =============================================================================

; #FUNCTION# ====================================================================================================================
; Name...........: __Nova_FN
; Description ...: Reads the address of one COM method out of an object vtable.
; Syntax.........: __Nova_FN($pObj, $iSlot)
; Parameters ....: $pObj - pointer to the interface
;                  $iSlot - method index taken from NovaABI.au3, for example $NOVA_VT_IUNKNOWN_RELEASE
; Return values .: Success: function pointer to pass to DllCallAddress().
;                  Failure: 0 for a null object or a null table.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: The slot is a named constant, never a guessed position: a wrong index would call an adjacent method and corrupt memory instead of failing.
; Related .......: __Nova_FNC
;                  $NOVA_VT_IUNKNOWN_QUERYINTERFACE
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Nova_FN($pObj, $iSlot)
	If $pObj = 0 Then Return 0
	Local $pVtbl = DllStructGetData(DllStructCreate("ptr", $pObj), 1)
	If $pVtbl = 0 Then Return 0
	Return DllStructGetData(DllStructCreate("ptr", $pVtbl + $iSlot * $NOVA_PTR), 1)
EndFunc   ;->__Nova_FN

; Cached variant: prefer it when resolving many slots on the SAME object
; (engine startup). It changes no result, only the number of memory reads.
Global $g_NOVA_VtCacheObj = 0
Global $g_NOVA_VtCacheTbl = 0
Global $g_NOVA_VtCache = 0, $g_NOVA_VtCacheSlots = 0

; #FUNCTION# ====================================================================================================================
; Name...........: __Nova_FNC
; Description ...: Same as __Nova_FN but reuses a pointer-array view for the last object seen.
; Syntax.........: __Nova_FNC($pObj, $iSlot)
; Parameters ....: $pObj - pointer to the interface
;                  $iSlot - method index from NovaABI.au3
; Return values .: Success: function pointer. Failure: 0.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Meant for the draw loop: the vtable view grows only when a higher slot is first requested. __Nova_Release() drops it before the table can stop existing.
; Related .......: __Nova_FN
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Nova_FNC($pObj, $iSlot)
	If $pObj = 0 Or $iSlot < 0 Then Return 0
	If $pObj <> $g_NOVA_VtCacheObj Then
		$g_NOVA_VtCacheObj = $pObj
		$g_NOVA_VtCacheTbl = $pObj ? DllStructGetData(DllStructCreate("ptr", $pObj), 1) : 0
		$g_NOVA_VtCache = 0
		$g_NOVA_VtCacheSlots = 0
		If $g_NOVA_VtCacheTbl = 0 Then Return 0
	EndIf
	If $iSlot >= $g_NOVA_VtCacheSlots Then
		$g_NOVA_VtCacheSlots = $iSlot + 1
		$g_NOVA_VtCache = DllStructCreate("ptr[" & $g_NOVA_VtCacheSlots & "]", $g_NOVA_VtCacheTbl)
		If @error Then
			$g_NOVA_VtCache = 0
			$g_NOVA_VtCacheSlots = 0
			Return 0
		EndIf
	EndIf
	Return DllStructGetData($g_NOVA_VtCache, 1, $iSlot + 1)
EndFunc   ;->__Nova_FNC

; #FUNCTION# ====================================================================================================================
; Name...........: __Nova_QI
; Description ...: Asks a COM object for a different interface (IUnknown::QueryInterface).
; Syntax.........: __Nova_QI($pObj, $sIID, ByRef $pOut)
; Parameters ....: $pObj - interface the object already answers to
;                  $sIID - GUID of the interface being asked for
;                  $pOut - receives the new pointer, forced to 0 before the call
; Return values .: Success: 1.
;                  Failure: 0 and @error = $NOVA_ERR_PARAM, $NOVA_ERR_STATE or $NOVA_ERR_DLL.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: The new pointer already owns a reference: hand it to __Nova_Track() so shutdown releases it.
; Related .......: __Nova_FN
;                  __Nova_Track
;                  __Nova_IID
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Nova_QI($pObj, $sIID, ByRef $pOut)
	$pOut = 0
	If $pObj = 0 Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	Local $pGuid = __Nova_IID($sIID)
	If $pGuid = 0 Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	Local $tOut = DllStructCreate("ptr")
	Local $pFn = __Nova_FN($pObj, $NOVA_VT_IUNKNOWN_QUERYINTERFACE)
	If $pFn = 0 Then Return SetError($NOVA_ERR_STATE, 0, 0)
	Local $a = DllCallAddress("long", $pFn, "ptr", $pObj, "ptr", $pGuid, "ptr", DllStructGetPtr($tOut))
	If @error Or Not IsArray($a) Then Return SetError($NOVA_ERR_DLL, 0, 0)
	If $a[0] < 0 Then Return __Nova_Fail("QueryInterface", $a[0])
	$pOut = DllStructGetData($tOut, 1)
	Return 1
EndFunc   ;->__Nova_QI

; #FUNCTION# ====================================================================================================================
; Name...........: __Nova_AddRef
; Description ...: Increases the reference count of a COM object.
; Syntax.........: __Nova_AddRef($pObj)
; Parameters ....: $pObj - pointer to the interface
; Return values .: New count, 0 when the pointer is null or the call failed.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: __Nova_Release
;                  __Nova_FN
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Nova_AddRef($pObj)
	If $pObj = 0 Then Return 0
	Local $a = DllCallAddress("dword", __Nova_FN($pObj, $NOVA_VT_IUNKNOWN_ADDREF), "ptr", $pObj)
	Return @error ? 0 : $a[0]
EndFunc   ;->__Nova_AddRef

; #FUNCTION# ====================================================================================================================
; Name...........: __Nova_Release
; Description ...: Decreases the reference count and lets COM destroy the object at zero.
; Syntax.........: __Nova_Release($pObj)
; Parameters ....: $pObj - pointer to the interface
; Return values .: Remaining count, 0 when the pointer is null or the call failed.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Do not release a pointer the engine still owns; register it with __Nova_Track() and let _Nova_Destroy() order the releases.
; Related .......: __Nova_AddRef
;                  __Nova_Track
;                  __Nova_ReleaseAllTracked
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Nova_Release($pObj)
	If $pObj = 0 Then Return 0
	Local $a = DllCallAddress("dword", __Nova_FN($pObj, $NOVA_VT_IUNKNOWN_RELEASE), "ptr", $pObj)
	$g_NOVA_VtCacheObj = 0 ; the table may no longer exist
	$g_NOVA_VtCacheTbl = 0
	$g_NOVA_VtCache = 0
	$g_NOVA_VtCacheSlots = 0
	Return @error ? 0 : $a[0]
EndFunc   ;->__Nova_Release

; #FUNCTION# ====================================================================================================================
; Name...........: __Nova_Track
; Description ...: Registers a COM pointer so shutdown releases it automatically.
; Syntax.........: __Nova_Track($pObj [, $sNom = ""])
; Parameters ....: $pObj - pointer to register
;                  $sNom - label used by the journal only
; Return values .: The pointer it was given, 0 if it was null.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Release order is the reverse of creation, which is what COM needs when objects hold each other.
; Related .......: __Nova_ReleaseAllTracked
;                  __Nova_QI
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Nova_Track($pObj, $sNom = "")
	If $pObj = 0 Then Return 0
	ReDim $g_NOVA_Cleanups[$g_NOVA_CleanupN + 1]
	$g_NOVA_Cleanups[$g_NOVA_CleanupN] = $pObj & "|" & $sNom
	$g_NOVA_CleanupN += 1
	Return $pObj
EndFunc   ;->__Nova_Track

; #FUNCTION# ====================================================================================================================
; Name...........: __Nova_ReleaseAllTracked
; Description ...: Releases every tracked pointer, newest first, then empties the list.
; Syntax.........: __Nova_ReleaseAllTracked()
; Parameters ....: (none)
; Return values .: None.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Also reached when the process dies by accident, through the OnExit hook.
; Related .......: __Nova_Track
;                  _Nova_Destroy
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Nova_ReleaseAllTracked()
	Local $i, $s, $p, $bar
	For $i = $g_NOVA_CleanupN - 1 To 0 Step -1
		$s = $g_NOVA_Cleanups[$i] & ""
		$bar = StringInStr($s, "|")
		$p = $bar ? Number(StringLeft($s, $bar - 1)) : Number($s)
		If $p <> 0 Then __Nova_Release($p)
	Next
	$g_NOVA_CleanupN = 0
	ReDim $g_NOVA_Cleanups[64]
EndFunc   ;->__Nova_ReleaseAllTracked

; =============================================================================
; Struct pools (keeps DllStructCreate out of the render loop)
; =============================================================================

; #FUNCTION# ====================================================================================================================
; Name...........: __Nova_Pool
; Description ...: Reserves one memory block able to hold $n structs of the same layout.
; Syntax.........: __Nova_Pool($sForm, $n)
; Parameters ....: $sForm - DllStruct layout, for example float[4]
;                  $n - number of structs
; Return values .: Success: DllStruct of $n * sizeof($sForm) bytes. Failure: 0 for an unreadable layout.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Built at startup, then only reused. Measuring found DllStructCreate inside the draw loop costlier than a plain call.
; Related .......: __Nova_PoolAt
;                  __Nova_GUIDPool
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Nova_Pool($sForm, $n)
	Local $sz = DllStructGetSize(DllStructCreate($sForm))
	If @error Or $sz = 0 Then Return 0
	Return DllStructCreate("byte[" & ($sz * $n) & "]")
EndFunc   ;->__Nova_Pool

; #FUNCTION# ====================================================================================================================
; Name...........: __Nova_PoolAt
; Description ...: Maps struct number $i of a pool made by __Nova_Pool().
; Syntax.........: __Nova_PoolAt($tPool, $sForm, $i)
; Parameters ....: $tPool - the pool struct
;                  $sForm - layout, must match the one given to __Nova_Pool()
;                  $i - index, 0 based
; Return values .: Success: DllStruct sharing the pool memory. Failure: 0 when the pool is missing.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: The result borrows the pool: keep the pool alive as long as you read the struct.
; Related .......: __Nova_Pool
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Nova_PoolAt($tPool, $sForm, $i)
	If $tPool = 0 Then Return 0
	Local $sz = DllStructGetSize(DllStructCreate($sForm))
	Return DllStructCreate($sForm, DllStructGetPtr($tPool) + $i * $sz)
EndFunc   ;->__Nova_PoolAt

; =============================================================================
; Colours, packed 0xAARRGGBB
; Direct2D wants channels PREMULTIPLIED by alpha: otherwise a white halo
; appears around every translucent colour.
; =============================================================================

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_Alpha
; Description ...: Extracts the alpha channel of a 0xAARRGGBB colour as a float.
; Syntax.........: _Nova_Alpha($iABGR)
; Parameters ....: $iABGR - colour packed as 0xAARRGGBB
; Return values .: Number from 0.0 (fully transparent) to 1.0 (opaque).
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_RGBA
;                  __Nova_ColorSplit
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_Alpha($iABGR)
	Return BitAND(BitShift($iABGR, 24), 0xFF) / 255.0
EndFunc   ;==>_Nova_Alpha

; #FUNCTION# ====================================================================================================================
; Name...........: __Nova_ColorToStruct
; Description ...: Writes a 0xAARRGGBB colour into a D2D_COLOR_F struct, premultiplied by alpha.
; Syntax.........: __Nova_ColorToStruct($tColor, $iABGR)
; Parameters ....: $tColor - struct of four floats: r, g, b, a
;                  $iABGR - colour packed as 0xAARRGGBB
; Return values .: Success: 1. Failure: 0 when $tColor is missing.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Direct2D reads premultiplied channels. Passing plain channels leaves a white halo around every translucent colour.
; Related .......: __Nova_ColorSplit
;                  _Nova_RGBA
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Nova_ColorToStruct($tColor, $iABGR)
	If $tColor = 0 Then Return 0
	Local $a = BitAND(BitShift($iABGR, 24), 0xFF) / 255.0
	Local $r = BitAND(BitShift($iABGR, 16), 0xFF) / 255.0
	Local $g = BitAND(BitShift($iABGR, 8), 0xFF) / 255.0
	Local $b = BitAND($iABGR, 0xFF) / 255.0
	DllStructSetData($tColor, 1, $r * $a)
	DllStructSetData($tColor, 2, $g * $a)
	DllStructSetData($tColor, 3, $b * $a)
	DllStructSetData($tColor, 4, $a)
	Return 1
EndFunc   ;->__Nova_ColorToStruct

; #FUNCTION# ====================================================================================================================
; Name...........: __Nova_ColorSplit
; Description ...: Decodes a 0xAARRGGBB colour into four floats, with alpha kept separate.
; Syntax.........: __Nova_ColorSplit($iABGR, ByRef $fA, ByRef $fR, ByRef $fG, ByRef $fB)
; Parameters ....: $iABGR - colour packed as 0xAARRGGBB
;                  $fA - receives alpha 0.0 to 1.0
;                  $fR - receives red, not premultiplied
;                  $fG - receives green, not premultiplied
;                  $fB - receives blue, not premultiplied
; Return values .: Always 1; the four values come back through ByRef.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Used where opacity must travel apart from the colour, such as gradients and fades.
; Related .......: __Nova_ColorToStruct
;                  _Nova_Alpha
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Nova_ColorSplit($iABGR, ByRef $fA, ByRef $fR, ByRef $fG, ByRef $fB)
	$fA = BitAND(BitShift($iABGR, 24), 0xFF) / 255.0
	$fR = BitAND(BitShift($iABGR, 16), 0xFF) / 255.0
	$fG = BitAND(BitShift($iABGR, 8), 0xFF) / 255.0
	$fB = BitAND($iABGR, 0xFF) / 255.0
	Return 1
EndFunc   ;->__Nova_ColorSplit

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_RGB
; Description ...: Builds an opaque 0xAARRGGBB colour from red, green and blue.
; Syntax.........: _Nova_RGB($r, $g, $b)
; Parameters ....: $r - red, 0 to 255
;                  $g - green, 0 to 255
;                  $b - blue, 0 to 255
; Return values .: Integer colour with alpha FF.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_RGBA
;                  _Nova_ClearColor
; Link ..........: 
; Example .......: _Nova_ClearColor(_Nova_RGB(58, 110, 176))
; ===============================================================================================================================
Func _Nova_RGB($r, $g, $b)
	Return BitOR(BitShift($r, -16), BitShift($g, -8), $b, 0xFF000000)
EndFunc   ;==>_Nova_RGB

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_RGBA
; Description ...: Builds a 0xAARRGGBB colour with an explicit alpha byte.
; Syntax.........: _Nova_RGBA($r, $g, $b, $a)
; Parameters ....: $r - red, 0 to 255
;                  $g - green, 0 to 255
;                  $b - blue, 0 to 255
;                  $a - alpha, 0 to 255
; Return values .: Integer colour.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Alpha here is a byte, not a float: _Nova_RGBA(0, 0, 0, 128) is half transparent.
; Related .......: _Nova_RGB
;                  _Nova_Alpha
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_RGBA($r, $g, $b, $a)
	Return BitOR(BitShift($a, -24), BitShift($r, -16), BitShift($g, -8), $b)
EndFunc   ;==>_Nova_RGBA

; =============================================================================
; Numbers
; =============================================================================

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_Clamp
; Description ...: Limits a value to a range.
; Syntax.........: _Nova_Clamp($v, $lo, $hi)
; Parameters ....: $v - value to keep inside
;                  $lo - lower bound
;                  $hi - upper bound
; Return values .: $v inside the range, otherwise the nearest bound.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_Lerp
; Link ..........: 
; Example .......: $alpha = _Nova_Clamp($alpha, 0, 1)
; ===============================================================================================================================
Func _Nova_Clamp($v, $lo, $hi)
	Return $v < $lo ? $lo : ($v > $hi ? $hi : $v)
EndFunc   ;==>_Nova_Clamp

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_Lerp
; Description ...: Linear interpolation between two values.
; Syntax.........: _Nova_Lerp($a, $b, $t)
; Parameters ....: $a - value reached at $t = 0
;                  $b - value reached at $t = 1
;                  $t - position between the two
; Return values .: Number. Not clamped: a $t outside 0 to 1 extrapolates.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Feed it the delta time given to Update() so a mix stays identical whatever the frame rate.
; Related .......: _Nova_Clamp
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_Lerp($a, $b, $t)
	Return $a + ($b - $a) * $t
EndFunc   ;==>_Nova_Lerp

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_Sign
; Description ...: Returns the sign of a value as -1, 0 or 1.
; Syntax.........: _Nova_Sign($v)
; Parameters ....: $v - value to test
; Return values .: 1 above zero, -1 below, 0 for zero.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_Clamp
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_Sign($v)
	Return $v > 0 ? 1 : ($v < 0 ? -1 : 0)
EndFunc   ;==>_Nova_Sign

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_Min
; Description ...: Returns the smaller of two values.
; Syntax.........: _Nova_Min($a, $b)
; Parameters ....: $a - first value
;                  $b - second value
; Return values .: The smaller, or either one when they match.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: AutoIt has Min() and Max() already; this exists so engine code stays readable and works the same with strings of digits.
; Related .......: _Nova_Max
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_Min($a, $b)
	Return $a < $b ? $a : $b
EndFunc   ;==>_Nova_Min

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_Max
; Description ...: Returns the larger of two values.
; Syntax.........: _Nova_Max($a, $b)
; Parameters ....: $a - first value
;                  $b - second value
; Return values .: The larger, or either one when they match.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_Min
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_Max($a, $b)
	Return $a > $b ? $a : $b
EndFunc   ;==>_Nova_Max

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_Sqrt
; Description ...: Square root that never fails on a negative input.
; Syntax.........: _Nova_Sqrt($v)
; Parameters ....: $v - value to square root
; Return values .: Square root, or 0 when $v is negative.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: A rounded length can come back as -0.0000001; a plain ^ 0.5 would turn that into a string and poison the arithmetic downstream.
; Related .......: _Nova_Dist
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_Sqrt($v)
	Return $v > 0 ? $v ^ 0.5 : 0
EndFunc   ;==>_Nova_Sqrt

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_Dist
; Description ...: Euclidean distance between two points.
; Syntax.........: _Nova_Dist($x1, $y1, $x2, $y2)
; Parameters ....: $x1 - first point, horizontal
;                  $y1 - first point, vertical
;                  $x2 - second point, horizontal
;                  $y2 - second point, vertical
; Return values .: Number, always positive or zero.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_Sqrt
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_Dist($x1, $y1, $x2, $y2)
	Local $dx = $x2 - $x1, $dy = $y2 - $y1
	Return _Nova_Sqrt($dx * $dx + $dy * $dy)
EndFunc   ;==>_Nova_Dist

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_AngleNorm
; Description ...: Wraps any angle to the 0..359 range the engine stores.
; Syntax.........: _Nova_AngleNorm($fAngle)
; Parameters ....: $fAngle - degrees, any value including negative and above 360
; Return values .: Number from 0 to 359.999...
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: A turret that keeps adding 15 deg/s would grow to 5400 after six minutes of play; every comparison then needs this wrap, so it is one call instead of a Mod written wrong in each game.
; Related .......: _Nova_AngleDiff
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_AngleNorm($fAngle)
	Local $f = $fAngle - 360 * Floor($fAngle / 360)
	; Floor already maps -0.0001 to 359.9999; the guard only catches the 360 that a
	; float division can hand back for an exact multiple.
	Return $f >= 360 ? $f - 360 : $f
EndFunc   ;==>_Nova_AngleNorm

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_Angle
; Description ...: Direction from one point to another, in degrees.
; Syntax.........: _Nova_Angle($x1, $y1, $x2, $y2)
; Parameters ....: $x1 - from, horizontal
;                  $y1 - from, vertical
;                  $x2 - to, horizontal
;                  $y2 - to, vertical
; Return values .: 0..359. 0 points right, 90 points down (the y axis grows downwards), 180 left, 270 up.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: ATan() takes a ratio, so it cannot tell opposite quadrants apart: the four cases are handled here once. Same convention as the sprite rotation of _Nova_Image.
; Related .......: _Nova_AngleNorm
;                  _Nova_VecFromAngle
; Link ..........: 
; Example .......: Local $a = _Nova_Angle(_Nova_BodyCenterX($b), _Nova_BodyCenterY($b), $sourisX, $sourisY)
; ===============================================================================================================================
Func _Nova_Angle($x1, $y1, $x2, $y2)
	Local $dx = $x2 - $x1, $dy = $y2 - $y1
	If $dx = 0 And $dy = 0 Then Return 0
	If $dx = 0 Then Return $dy > 0 ? 90 : 270
	; ATan(dy/dx) is the math convention (counter-clockwise, y up); on a screen y grows
	; downwards, which flips the sign of the vertical component.
	Return _Nova_AngleNorm(57.29577951308232 * ATan($dy / $dx) + ($dx > 0 ? 0 : 180))
EndFunc   ;==>_Nova_Angle

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_AngleDiff
; Description ...: Shortest signed turn from one angle to another.
; Syntax.........: _Nova_AngleDiff($fA, $fB)
; Parameters ....: $fA - angle to leave, degrees
;                  $fB - angle to reach, degrees
; Return values .: -180..180 degrees; positive turns clockwise on screen.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 359 to 1 is 3 degrees apart, not 358: a turret that steers with the raw subtraction spins the long way round and looks broken.
;                  A straight half turn is the one case with no shortest way, so the sign of the raw subtraction is kept.
; Related .......: _Nova_AngleNorm
; Link ..........: 
; Example .......: Local $degr = _Nova_AngleDiff($angle, _Nova_Angle($x, $y, $visX, $visY))
; ===============================================================================================================================
Func _Nova_AngleDiff($fA, $fB)
	Local $d = _Nova_AngleNorm($fB) - _Nova_AngleNorm($fA)
	If $d > 180 Then $d -= 360
	If $d < -180 Then $d += 360
	Return $d
EndFunc   ;==>_Nova_AngleDiff

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_AngleFromVec
; Description ...: Direction of a velocity or displacement vector, in degrees.
; Syntax.........: _Nova_AngleFromVec($fX, $fY)
; Parameters ....: $fX - horizontal component
;                  $fY - vertical component
; Return values .: 0..359, same convention as _Nova_Angle.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: A zero vector has no direction: 0 is returned instead of an error, because a sprite that is not moving shows its resting angle.
; Related .......: _Nova_Angle
;                  _Nova_VecFromAngle
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_AngleFromVec($fX, $fY)
	If $fX = 0 And $fY = 0 Then Return 0
	Return _Nova_Angle(0, 0, $fX, $fY)
EndFunc   ;==>_Nova_AngleFromVec

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_VecFromAngle
; Description ...: Turns an angle into a vector, ready to add to a position.
; Syntax.........: _Nova_VecFromAngle($fAngle [, $fLong = 1])
; Parameters ....: $fAngle - degrees, any value
;                  $fLong - length of the vector (speed, distance)
; Return values .: Array of 2: [0] = x, [1] = y. Failure: 0 and @error on a bad length.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Length 0 gives the zero vector, a negative length points the other way - both are useful, so neither is rejected.
; Related .......: _Nova_AngleFromVec
; Link ..........: 
; Example .......: Local $v = _Nova_VecFromAngle($angleCanon, 480) ; $v[0] and $v[1] are the speed
; ===============================================================================================================================
Func _Nova_VecFromAngle($fAngle, $fLong = 1)
	If Not IsNumber($fLong) Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	Local $r = _Nova_AngleNorm($fAngle) * 0.0174532925199433
	Local $v[2] = [$fLong * Cos($r), $fLong * Sin($r)]
	Return $v
EndFunc   ;==>_Nova_VecFromAngle

; #FUNCTION# ====================================================================================================================
; Name...........: __Nova_S16
; Description ...: Reinterprets an unsigned 16-bit word as a signed one.
; Syntax.........: __Nova_S16($v)
; Parameters ....: $v - word from 0 to 65535
; Return values .: Number from -32768 to 32767.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Mouse wheels and gamepad axes arrive unsigned: 0xFFFF means -1, and comparing it raw makes a scroll down look like a huge scroll up.
; Related .......: __Nova_LoWord
;                  __Nova_HiWord
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Nova_S16($v)
	Return $v >= 0x8000 ? $v - 0x10000 : $v
EndFunc   ;->__Nova_S16

; #FUNCTION# ====================================================================================================================
; Name...........: __Nova_LoWord
; Description ...: Reads the low 16 bits of a value holding two packed words.
; Syntax.........: __Nova_LoWord($v)
; Parameters ....: $v - packed value, typically a wParam or lParam
; Return values .: Unsigned word, 0 to 65535.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Not signed; chain __Nova_S16(__Nova_LoWord($l)) when the word can be negative.
; Related .......: __Nova_HiWord
;                  __Nova_S16
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Nova_LoWord($v)
	Return BitAND($v, 0xFFFF)
EndFunc   ;->__Nova_LoWord

; #FUNCTION# ====================================================================================================================
; Name...........: __Nova_HiWord
; Description ...: Reads the high 16 bits of a value holding two packed words.
; Syntax.........: __Nova_HiWord($v)
; Parameters ....: $v - packed value, typically a wParam or lParam
; Return values .: Unsigned word, 0 to 65535.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: __Nova_LoWord
;                  __Nova_S16
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Nova_HiWord($v)
	Return BitAND(BitShift($v, 16), 0xFFFF)
EndFunc   ;->__Nova_HiWord

; =============================================================================
; State guards: every module runs this before touching the graphics object.
; =============================================================================

; #FUNCTION# ====================================================================================================================
; Name...........: __Nova_NeedInit
; Description ...: Guard every public function runs before it touches the graphics state.
; Syntax.........: __Nova_NeedInit($sFonction)
; Parameters ....: $sFonction - name of the calling function, used in the error text
; Return values .: Success: 1.
;                  Failure: 0, @error = $NOVA_ERR_INIT, and _Nova_LastError() names the function.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Costs one global comparison and turns a null pointer call into a message the developer can print.
; Related .......: _Nova_Create
;                  _Nova_Destroy
;                  _Nova_LastError
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Nova_NeedInit($sFonction)
	If $g_NOVA_Init = 0 Then
		$g_NOVA_LastError = $sFonction & " : le moteur n'est pas initialise (appeler _Nova_Create d'abord)"
		Return SetError($NOVA_ERR_INIT, 0, 0)
	EndIf
	Return 1
EndFunc   ;->__Nova_NeedInit
