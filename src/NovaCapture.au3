; #INDEX# =======================================================================================================================
; Title .........: Nova - capture and PNG encoding
; AutoIt Version : 3.3.16.1
; Language ......: English
; Description ...: Rebuilds a scene on a software render target sitting on a DIB section,
;                  then writes the pixels as a PNG through GDI+.
;                  The WIC encoders are unusable from AutoIt, which is why the encoder here
;                  is Gdiplus; decoding stays on the WIC side, in NovaGfx.au3.
; Author(s) .....: Numeric1
; Copyright .....: (C) 2026 Numeric1
; License .......: MIT - see the LICENSE file at the package root
; ===============================================================================================================================
#include-once

; -----------------------------------------------------------------------------
; State of the capture rig
; -----------------------------------------------------------------------------

; #CURRENT# =====================================================================================================================
;_Nova_Capture
;_Nova_CaptureSize
; ===============================================================================================================================

; #INTERNAL# ====================================================================================================================
;__NC_FindCodec
;__NC_GdipPng
;__NC_GdipStart
;__NC_SafeW
;__Nova_CapBitmap
;__Nova_CapFree
;__Nova_CapRig
; ===============================================================================================================================
Global $g_NC_Rig = 0, $g_NC_W = 0, $g_NC_H = 0, $g_NC_Pitch = 0
Global $g_NC_hMem = 0, $g_NC_hBmp = 0, $g_NC_hOld = 0
Global $g_NC_pBits = 0, $g_NC_pRT = 0
Global $g_NC_tBMI = DllStructCreate("dword;long;long;word;word;dword;dword;long;long;dword;dword")
Global $g_NC_tRtP = DllStructCreate("int;uint;uint;float;float;uint;uint")
Global $g_NC_tRC = DllStructCreate("long;long;long;long")
Global $g_NC_tBits = DllStructCreate("ptr")
Global $g_NC_tOut2 = DllStructCreate("ptr")
Global $g_NC_tHr2 = DllStructCreate("long")
Global $g_NC_tTag2 = DllStructCreate("ptr")

; GDI+ : startup token and PNG encoder CLSID, remembered once
Global $g_NC_GdipTok = DllStructCreate("ptr"), $g_NC_GdipOk = 0
Global $g_NC_tPngClsid = DllStructCreate("byte[16]"), $g_NC_ClsidOk = 0

; =============================================================================
; Aides
; =============================================================================

; #FUNCTION# ====================================================================================================================
; Name...........: __NC_SafeW
; Description ...: Reads up to $iMax wide characters from a pointer, stopping at the first nul.
; Syntax.........: __NC_SafeW($p [, $iMax = 32])
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: A pointer into freed memory must not turn a diagnostic into a crash.
; Related .......: __NC_GdipPng
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __NC_SafeW($p, $iMax = 32)
	If $p = 0 Then Return ""
	Local $a = DllCall("kernel32.dll", "bool", "IsBadReadPtr", "ptr", $p, "uint", 2)
	If @error Or Not IsArray($a) Or $a[0] <> 0 Then Return ""
	Local $t = DllStructCreate("wchar[" & $iMax & "]", $p)
	If @error Then Return ""
	Return DllStructGetData($t, 1) & ""
EndFunc   ;==>__NC_SafeW

; =============================================================================
; GDI+ : demarrage, codeur PNG, ecriture
; =============================================================================

; #FUNCTION# ====================================================================================================================
; Name...........: __NC_GdipStart
; Description ...: Starts GDI+ once and keeps the token shutdown needs.
; Syntax.........: __NC_GdipStart()
; Parameters ....: 
; Return values .: Success: 1. Failure: 0 and @error = $NOVA_ERR_DLL.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __NC_GdipStart()
	If $g_NC_GdipOk Then Return 1
	; every DLL must be loaded with LoadLibrary BEFORE the first DllCall, otherwise
	; the tables of returned objects point at non-committed pages
	_Nova_LoadLib("gdiplus.dll")
	Local $tIn = DllStructCreate($NOVA_STRUCT_ALIGN & "uint;ptr;bool;bool")
	DllStructSetData($tIn, 1, 1) ; version 1 de GdiplusStartupInput
	Local $a = DllCall("gdiplus.dll", "int", "GdiplusStartup", "struct*", $g_NC_GdipTok, _
			"ptr", DllStructGetPtr($tIn), "ptr", 0)
	If @error Or Not IsArray($a) Then Return SetError($NOVA_ERR_DLL, 0, 0)
	If $a[0] <> 0 Then Return __Nova_Fail("GdiplusStartup", $a[0])
	$g_NC_GdipOk = 1
	__Nova_Log(3, "GDI+ demarre (jeton 0x" & Hex(DllStructGetData($g_NC_GdipTok, 1)) & ")")
	Return 1
EndFunc   ;==>__NC_GdipStart

; #FUNCTION# ====================================================================================================================
; Name...........: __NC_FindCodec
; Description ...: Asks GDI+ for the PNG encoder class id and writes it into $tClsid.
; Syntax.........: __NC_FindCodec($sMime, ByRef $tClsid)
; Parameters ....: 
; Return values .: Success: 1. Failure: 0 when no PNG encoder is registered.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 6 DWORD) followed by one shared string block. The step the announced size
;                  suggests (size/count = 208 here) is WRONG : it reads garbage and crashes
;                  on the second entry. We therefore sweep in 4 byte steps and keep an
;                  entry only when the three signatures agree.
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __NC_FindCodec($sMime, ByRef $tClsid)
	If Not __NC_GdipStart() Then Return 0
	Local $tNum = DllStructCreate("uint"), $tSize = DllStructCreate("uint")
	Local $a = DllCall("gdiplus.dll", "int", "GdipGetImageEncodersSize", _
			"ptr", DllStructGetPtr($tNum), "ptr", DllStructGetPtr($tSize))
	If @error Or Not IsArray($a) Then Return SetError($NOVA_ERR_DLL, 0, 0)
	If $a[0] <> 0 Or DllStructGetData($tNum, 1) = 0 Then _
			Return __Nova_Fail("GdipGetImageEncodersSize", $a[0])
	Local $iNum = DllStructGetData($tNum, 1), $iSize = DllStructGetData($tSize, 1)
	Local $sCodecLayout = $NOVA_STRUCT_ALIGN & "byte[16];byte[16];ptr;ptr;ptr;ptr;ptr;dword;dword;dword;dword;ptr;ptr"
	Local $tCodecLayout = DllStructCreate($sCodecLayout), $iStride = DllStructGetSize($tCodecLayout)
	If $iSize < $iNum * $iStride Then Return __Nova_Fail("GdipGetImageEncodersSize returned an invalid table", 0, $NOVA_ERR_DLL)
	Local $tBuf = DllStructCreate("byte[" & $iSize & "]")
	$a = DllCall("gdiplus.dll", "int", "GdipGetImageEncoders", "uint", $iNum, "uint", $iSize, _
			"ptr", DllStructGetPtr($tBuf))
	If @error Or Not IsArray($a) Then Return SetError($NOVA_ERR_DLL, 0, 0)
	If $a[0] <> 0 Then Return __Nova_Fail("GdipGetImageEncoders", $a[0])

	Local $i, $sM, $tCodec
	For $i = 0 To $iNum - 1
		$tCodec = DllStructCreate($sCodecLayout, DllStructGetPtr($tBuf) + $i * $iStride)
		$sM = __NC_SafeW(DllStructGetData($tCodec, 7))
		If $sM = "" Then ContinueLoop
		__Nova_Log(3, "codeur GDI+ +" & $i * $iStride & " : " & $sM & " (" & _
				__NC_SafeW(DllStructGetData($tCodec, 6)) & ")")
		If $sM = $sMime Then
			DllCall("kernel32.dll", "none", "RtlMoveMemory", "ptr", DllStructGetPtr($tClsid), _
					"ptr", DllStructGetPtr($tCodec), "dword", 16)
			__Nova_Log(2, "CLSID " & $sMime & " releve dans la table GDI+ (offset +" & $i * $iStride & ")")
			Return 1
		EndIf
	Next
	$g_NOVA_LastError = "__NC_FindCodec : " & $sMime & " absent des codeurs GDI+ installes"
	__Nova_Log(1, $g_NOVA_LastError)
	Return SetError($NOVA_ERR_NOTFOUND, 0, 0)
EndFunc   ;==>__NC_FindCodec

; #FUNCTION# ====================================================================================================================
; Name...........: __NC_GdipPng
; Description ...: Writes a BGRA pixel block to a PNG file through GDI+.
; Syntax.........: __NC_GdipPng($sPath, $pPixels, $iPitch, $iW, $iH)
; Parameters ....: $sPath - destination file
;                  $pPixels - pointer to the first pixel row
;                  $iPitch - bytes per row, padding included
;                  $iW - width in pixels
;                  $iH - height in pixels
; Return values .: Success: 1. Failure: 0 and @error = $NOVA_ERR_IO or $NOVA_ERR_HR.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: GDI+ builds the bitmap from a memory DC, so the pitch must be handed over as it is.
; Related .......: _Nova_Capture
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __NC_GdipPng($sPath, $pPixels, $iPitch, $iW, $iH)
	If $pPixels = 0 Or $iW < 1 Or $iH < 1 Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	If Not $g_NC_ClsidOk Then
		If Not __NC_FindCodec("image/png", $g_NC_tPngClsid) Then Return 0
		$g_NC_ClsidOk = 1
	EndIf
	Local $a = DllCall("gdiplus.dll", "int", "GdipCreateBitmapFromScan0", "int", $iW, "int", $iH, _
			"int", $iPitch, "int", $NOVA_GDIP_PIXELFORMAT_32BPPARGB, "ptr", $pPixels, "struct*", $g_NC_tOut2)
	If @error Or Not IsArray($a) Then Return SetError($NOVA_ERR_DLL, 0, 0)
	Local $pGp = DllStructGetData($g_NC_tOut2, 1)
	If $a[0] <> 0 Or $pGp = 0 Then
		__Nova_Fail("GdipCreateBitmapFromScan0(" & $iW & "x" & $iH & ")", $a[0])
		Return 0
	EndIf
	If FileExists($sPath) Then FileDelete($sPath)
	$a = DllCall("gdiplus.dll", "int", "GdipSaveImageToFile", "ptr", $pGp, "wstr", $sPath, _
			"ptr", DllStructGetPtr($g_NC_tPngClsid), "ptr", 0)
	DllCall("gdiplus.dll", "none", "GdipDisposeImage", "ptr", $pGp)
	If @error Or Not IsArray($a) Then Return SetError($NOVA_ERR_DLL, 0, 0)
	If $a[0] <> 0 Then Return __Nova_Fail("GdipSaveImageToFile(" & $sPath & ")", $a[0])
	Return 1
EndFunc   ;==>__NC_GdipPng

; =============================================================================
; Capture rig : DIB section + software Direct2D target
; =============================================================================

; #FUNCTION# ====================================================================================================================
; Name...........: __Nova_CapRig
; Description ...: Builds the software target and its DIB section for a capture of $iW by $iH.
; Syntax.........: __Nova_CapRig($iW, $iH)
; Parameters ....: 
; Return values .: Success: 1. Failure: 0 and @error = $NOVA_ERR_HR.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Reused between captures; only a different size forces a rebuild.
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Nova_CapRig($iW, $iH)
	If $iW < 2 Or $iH < 2 Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	If Not ($g_NC_Rig And $g_NC_W = $iW And $g_NC_H = $iH) Then
		__Nova_CapFree()

		; ---- section DIB 32 bpp top-down ----
		DllStructSetData($g_NC_tBMI, 1, 40) ; biSize
		DllStructSetData($g_NC_tBMI, 2, $iW)
		DllStructSetData($g_NC_tBMI, 3, -$iH) ; hauteur negative = ligne 0 en haut
		DllStructSetData($g_NC_tBMI, 4, 1) ; biPlanes
		DllStructSetData($g_NC_tBMI, 5, 32) ; biBitCount
		DllStructSetData($g_NC_tBMI, 6, 0) ; BI_RGB

		; memory DC compatible with the screen ; nothing else left to free
		Local $a = DllCall("gdi32.dll", "handle", "CreateCompatibleDC", "handle", 0)
		If @error Or Not IsArray($a) Then Return SetError($NOVA_ERR_DLL, 0, 0)
		$g_NC_hMem = $a[0]
		If $g_NC_hMem = 0 Then Return __Nova_Fail("CreateCompatibleDC", 0, $NOVA_ERR_DLL)

		$a = DllCall("gdi32.dll", "handle", "CreateDIBSection", "handle", $g_NC_hMem, "struct*", $g_NC_tBMI, _
				"uint", 0, "struct*", $g_NC_tBits, "handle", 0, "uint", 0)
		If @error Or Not IsArray($a) Then
			DllCall("gdi32.dll", "bool", "DeleteDC", "handle", $g_NC_hMem)
			$g_NC_hMem = 0
			Return SetError($NOVA_ERR_DLL, 0, 0)
		EndIf
		$g_NC_hBmp = $a[0]
		$g_NC_pBits = DllStructGetData($g_NC_tBits, 1)
		If $g_NC_hBmp = 0 Or $g_NC_pBits = 0 Then
			__Nova_CapFree()
			Return __Nova_Fail("CreateDIBSection " & $iW & "x" & $iH, 0, $NOVA_ERR_NOMEM)
		EndIf
		$a = DllCall("gdi32.dll", "handle", "SelectObject", "handle", $g_NC_hMem, "handle", $g_NC_hBmp)
		$g_NC_hOld = (Not @error And IsArray($a)) ? $a[0] : 0
		$g_NC_Pitch = $iW * 4
		$g_NC_W = $iW
		$g_NC_H = $iH
		$g_NC_Rig = 1
	EndIf

	If Not $g_NC_pRT Then
		; ---- cible Direct2D logicielle ----
		; D2D1_RENDER_TARGET_PROPERTIES = type, pixelFormat{format, alphaMode}, dpiX,
		; dpiY, usage, maxLevel. The four documented combinations were swept
		; on this machine : only one is accepted for a DIB target,
		; type=SOFTWARE(1) format=87 alpha=IGNORE(3) usage=0.
		DllStructSetData($g_NC_tRtP, 1, $NOVA_D2D1_RENDER_TARGET_TYPE_SOFTWARE)
		DllStructSetData($g_NC_tRtP, 2, $NOVA_DXGI_FORMAT_B8G8R8A8_UNORM)
		DllStructSetData($g_NC_tRtP, 3, $NOVA_D2D1_ALPHA_MODE_IGNORE)
		DllStructSetData($g_NC_tRtP, 4, 96.0)
		DllStructSetData($g_NC_tRtP, 5, 96.0)
		DllStructSetData($g_NC_tRtP, 6, 0)
		DllStructSetData($g_NC_tRtP, 7, 0)

		Local $a = DllCallAddress("long", __Nova_Addr($g_NG_pD2DFac, $NOVA_VT_ID2D1FACTORY_CREATEDCRENDERTARGET, "CreateDCRenderTarget"), _
				"ptr", $g_NG_pD2DFac, "ptr", DllStructGetPtr($g_NC_tRtP), "struct*", $g_NC_tOut2)
		$g_NC_pRT = DllStructGetData($g_NC_tOut2, 1)
		If __Nova_HR($a) < 0 Or $g_NC_pRT = 0 Then
			__Nova_CapFree()
			Return __Nova_Fail("ID2D1Factory::CreateDCRenderTarget", __Nova_HR($a))
		EndIf

		DllStructSetData($g_NC_tRC, 1, 0)
		DllStructSetData($g_NC_tRC, 2, 0)
		DllStructSetData($g_NC_tRC, 3, $g_NC_W)
		DllStructSetData($g_NC_tRC, 4, $g_NC_H)
		$a = DllCallAddress("long", __Nova_Addr($g_NC_pRT, $NOVA_VT_ID2D1DCRENDERTARGET_BINDDC, "BindDC"), _
				"ptr", $g_NC_pRT, "handle", $g_NC_hMem, "ptr", DllStructGetPtr($g_NC_tRC))
		If __Nova_HR($a) < 0 Then
			__Nova_CapFree()
			Return __Nova_Fail("ID2D1DCRenderTarget::BindDC", __Nova_HR($a))
		EndIf
	EndIf
	__Nova_Log(3, "dispositif de capture " & $g_NC_W & "x" & $g_NC_H & " (DIB 0x" & Hex($g_NC_pBits) & _
			", cible 0x" & Hex($g_NC_pRT) & ")")
	Return 1
EndFunc   ;==>__Nova_CapRig

; #FUNCTION# ====================================================================================================================
; Name...........: __Nova_CapFree
; Description ...: Releases the capture rig, keeping the DIB when another capture follows.
; Syntax.........: __Nova_CapFree([$iKeepDib = 0])
; Parameters ....: $iKeepDib - 1 leaves the DIB section allocated
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Called by _Nova_Capture at the end of a capture : the target is dead, its bitmaps too.
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Nova_CapFree($iKeepDib = 0)
	If $g_NC_pRT Then
		__Nova_Release($g_NC_pRT)
		$g_NC_pRT = 0
	EndIf
	; the software bitmaps followed that target : they died with it
	Local $i
	For $i = 0 To $g_NG_ImgN - 1
		If $g_NG_ImgCpu[$i] Then
			__Nova_Release($g_NG_ImgCpu[$i])
			$g_NG_ImgCpu[$i] = 0
		EndIf
	Next
	If $iKeepDib Then Return 1
	$g_NC_Rig = 0
	If $g_NC_hBmp Then
		; the bitmap must not stay selected in the DC we are about to destroy
		If $g_NC_hMem And $g_NC_hOld Then _
				DllCall("gdi32.dll", "handle", "SelectObject", "handle", $g_NC_hMem, "handle", $g_NC_hOld)
		DllCall("gdi32.dll", "bool", "DeleteObject", "handle", $g_NC_hBmp)
		$g_NC_hBmp = 0
	EndIf
	If $g_NC_hMem Then
		DllCall("gdi32.dll", "bool", "DeleteDC", "handle", $g_NC_hMem)
		$g_NC_hMem = 0
	EndIf
	$g_NC_hOld = 0
	$g_NC_pBits = 0
	$g_NC_W = 0
	$g_NC_H = 0
	$g_NC_Pitch = 0
EndFunc   ;==>__Nova_CapFree

; #FUNCTION# ====================================================================================================================
; Name...........: __Nova_CapBitmap
; Description ...: Returns the software twin of a GPU bitmap, decoding its file again if needed.
; Syntax.........: __Nova_CapBitmap($hImg)
; Parameters ....: $hImg - image handle from _Nova_LoadImage()
; Return values .: Success: pointer to an ID2D1Bitmap living on the capture target. Failure: 0.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: An ID2D1Bitmap only draws on the target that created it, so capture needs its own copy.
; Related .......: _Nova_LoadImage
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Nova_CapBitmap($hImg)
	If $hImg < 1 Or $hImg >= $g_NG_ImgN Then Return 0
	If $g_NG_ImgCpu[$hImg] Then Return $g_NG_ImgCpu[$hImg]
	If $g_NG_pWic = 0 Or $g_NC_pRT = 0 Then Return 0
	If $g_NG_ImgPath[$hImg] = "" Then
		$g_NOVA_LastError = "image " & $hImg & " sans fichier source : capture impossible pour ce sprite"
		Return 0
	EndIf

	Local $a = DllCallAddress("long", __Nova_Addr($g_NG_pWic, _
			$NOVA_VT_IWICIMAGINGFACTORY_CREATEDECODERFROMFILENAME, "CreateDecoderFromFilename"), _
			"ptr", $g_NG_pWic, "wstr", $g_NG_ImgPath[$hImg], "ptr", 0, "dword", $NOVA_WIC_ACCESS_READ, _
			"int", $NOVA_WIC_METADATA_ONLOAD, "struct*", $g_NC_tOut2)
	Local $pDec = DllStructGetData($g_NC_tOut2, 1)
	If __Nova_HR($a) < 0 Or $pDec = 0 Then Return __Nova_Fail("capture : decodeur WIC", __Nova_HR($a))

	$a = DllCallAddress("long", __Nova_Addr($pDec, $NOVA_VT_IWICBITMAPDECODER_GETFRAME, "GetFrame"), _
			"ptr", $pDec, "uint", 0, "struct*", $g_NC_tOut2)
	Local $pFrame = DllStructGetData($g_NC_tOut2, 1)
	If __Nova_HR($a) < 0 Or $pFrame = 0 Then
		__Nova_Release($pDec)
		Return __Nova_Fail("capture : IWICBitmapDecoder::GetFrame", __Nova_HR($a))
	EndIf

	$a = DllCallAddress("long", __Nova_Addr($g_NG_pWic, _
			$NOVA_VT_IWICIMAGINGFACTORY_CREATEFORMATCONVERTER, "CreateFormatConverter"), _
			"ptr", $g_NG_pWic, "struct*", $g_NC_tOut2)
	Local $pConv = DllStructGetData($g_NC_tOut2, 1)
	If __Nova_HR($a) < 0 Or $pConv = 0 Then
		__Nova_Release($pFrame)
		__Nova_Release($pDec)
		Return __Nova_Fail("capture : CreateFormatConverter", __Nova_HR($a))
	EndIf

	$a = DllCallAddress("long", __Nova_Addr($pConv, $NOVA_VT_IWICFORMATCONVERTER_INITIALIZE, "Initialize"), _
			"ptr", $pConv, "ptr", $pFrame, "ptr", __Nova_IID($NOVA_GUID_WICPIXELFORMAT32BPPPBGRA), _
			"int", $NOVA_WIC_DITHER_NONE, "ptr", 0, "double", 0.0, "int", $NOVA_WIC_PALETTE_CUSTOM)
	If __Nova_HR($a) < 0 Then
		__Nova_Release($pConv)
		__Nova_Release($pFrame)
		__Nova_Release($pDec)
		Return __Nova_Fail("capture : IWICFormatConverter::Initialize", __Nova_HR($a))
	EndIf

	; D2D1_BITMAP_PROPERTIES (version ID2D1RenderTarget) = format, alphaMode,
	; dpiX, dpiY, extendMode -- no colorContext, that is variant 1 of the
	; device context that does carry one.
	Local $tP = DllStructCreate("uint;uint;float;float;uint")
	DllStructSetData($tP, 1, $NOVA_DXGI_FORMAT_B8G8R8A8_UNORM)
	DllStructSetData($tP, 2, $NOVA_D2D1_ALPHA_MODE_PREMULTIPLIED)
	DllStructSetData($tP, 3, 96.0)
	DllStructSetData($tP, 4, 96.0)
	DllStructSetData($tP, 5, 0) ; D2D1_EXTEND_MODE_CLAMP

	Local $tO = DllStructCreate("ptr")
	$a = DllCallAddress("long", __Nova_Addr($g_NC_pRT, _
			$NOVA_VT_ID2D1DCRENDERTARGET_CREATEBITMAPFROMWICBITMAP, "CreateBitmapFromWicBitmap"), _
			"ptr", $g_NC_pRT, "ptr", $pConv, "ptr", DllStructGetPtr($tP), "struct*", $tO)
	$g_NG_ImgCpu[$hImg] = DllStructGetData($tO, 1)
	__Nova_Release($pConv)
	__Nova_Release($pFrame)
	__Nova_Release($pDec)
	__Nova_Log(3, "TEMP capbmp hr=" & __Nova_HR($a) & " pConv=" & $pConv & " pBmp=" & $g_NG_ImgCpu[$hImg] & " pRT=" & $g_NC_pRT)
	If __Nova_HR($a) < 0 Or $g_NG_ImgCpu[$hImg] = 0 Then _
			Return __Nova_Fail("capture : CreateBitmapFromWicBitmap", __Nova_HR($a))
	Return $g_NG_ImgCpu[$hImg]
EndFunc   ;==>__Nova_CapBitmap

; =============================================================================
; API publique
; =============================================================================

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_Capture
; Description ...: Writes a faithful PNG of the scene by replaying the draw function on the software target.
; Syntax.........: _Nova_Capture($sPath [, $sScene = ""])
; Parameters ....: $sPath - destination file
;                  $sScene - name of the draw function; empty uses the one given to _Nova_Run()
; Return values .: Success: 1. Failure: 0 and @error = $NOVA_ERR_STATE, $NOVA_ERR_IO or $NOVA_ERR_HR.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Call it OUTSIDE the draw phase - inside _Nova_Update(), or after _Nova_Run() returns.
;                  The pixels are the ones the engine computed, not a screenshot of the desktop: that is what makes the pixel locks in tests/ possible.
; Related .......: _Nova_CaptureSize
;                  __NC_GdipPng
; Link ..........: 
; Example .......: _Nova_Capture(@ScriptDir & "\_reference.png", "Scene")
; ===============================================================================================================================
Func _Nova_Capture($sPath, $sScene = "")
	If Not $g_NG_Init Then Return SetError($NOVA_ERR_INIT, 0, 0)
	If $g_NG_InFrame Then Return __Nova_Fail("_Nova_Capture : a appeler hors de draw()", 0, $NOVA_ERR_STATE)
	If $sScene = "" Then $sScene = $g_NG_sDraw
	If $sScene = "" Then Return __Nova_Fail("_Nova_Capture : aucune scene a rejouer", 0, $NOVA_ERR_PARAM)
	If $sPath = "" Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	If Not __Nova_CapRig($g_NG_W, $g_NG_H) Then Return 0

	; target switch : the engine primitives follow $g_NG_pTgt, brushes
	; are rebuilt because they belong to the target that creates them
	Local $pSave = $g_NG_pTgt
	$g_NG_pTgt = $g_NC_pRT
	__Nova_FreeBrushes()
	$g_NG_BrushOwner = $g_NC_pRT

	DllCallAddress("none", __Nova_Addr($g_NC_pRT, $NOVA_VT_ID2D1DCRENDERTARGET_BEGINDRAW, "BeginDraw"), _
			"ptr", $g_NC_pRT)
	; Clear on a render target takes the ADDRESS of the colour : floats
	; passed by value produce an immediate access violation
	; the background is put back by the scene itself (_Nova_ClearColor), as inside a draw() ;
	; we still pre-fill so that a scene without Clear stays deterministic
	__Nova_ClearNow($g_NG_DefaultColor)
	$g_NG_CamApplied = 0
	__Nova_ApplyCamera()

	$g_NG_InFrame = 1
	Call($sScene)
	$g_NG_InFrame = 0

	DllCallAddress("none", __Nova_Addr($g_NC_pRT, $NOVA_VT_ID2D1DCRENDERTARGET_ENDDRAW, "EndDraw"), _
			"ptr", $g_NC_pRT, "ptr", DllStructGetPtr($g_NC_tHr2), "ptr", DllStructGetPtr($g_NC_tTag2))
	Local $iErr = @error
	Local $hr = DllStructGetData($g_NC_tHr2, 1)

	; Flush : without it nothing guarantees the DIB is written when we read it
	DllCallAddress("none", __Nova_Addr($g_NC_pRT, $NOVA_VT_ID2D1DCRENDERTARGET_FLUSH, "Flush"), _
			"ptr", $g_NC_pRT, "ptr", 0, "ptr", 0)

	$g_NG_pTgt = $pSave
	__Nova_FreeBrushes()
	$g_NG_BrushOwner = 0
	; the target just did a BeginDraw/EndDraw/Flush : it will not re-attach,
	; we release it right away (the DIB stays, see __Nova_CapRig)
	__Nova_CapFree(1)

	If $iErr Then
		$g_NOVA_LastError = "EndDraw (capture) : appel impossible"
		Return SetError($NOVA_ERR_DLL, 0, 0)
	EndIf
	If $hr < 0 Then Return __Nova_Fail("EndDraw (capture)", $hr)

	Local $iOk = __NC_GdipPng($sPath, $g_NC_pBits, $g_NC_Pitch, $g_NC_W, $g_NC_H)
	If $iOk Then __Nova_Log(2, "capture " & $g_NC_W & "x" & $g_NC_H & " -> " & $sPath)
	Return $iOk
EndFunc   ;==>_Nova_Capture

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_CaptureSize
; Description ...: Reports the real size of the capture device.
; Syntax.........: _Nova_CaptureSize(ByRef $iW, ByRef $iH)
; Parameters ....: $iW - receives the width in pixels
;                  $iH - receives the height in pixels
; Return values .: Success: 1. Failure: 0 when the rig was never built, both sizes set to 0.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Lets a test check the PNG against the window instead of assuming they agree.
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_CaptureSize(ByRef $iW, ByRef $iH)
	If Not $g_NC_Rig Then Return SetError($NOVA_ERR_STATE, 0, 0)
	$iW = $g_NC_W
	$iH = $g_NC_H
	Return 1
EndFunc   ;==>_Nova_CaptureSize
