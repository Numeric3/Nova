; #INDEX# =======================================================================================================================
; Title .........: Nova - graphics layer
; AutoIt Version : 3.3.16.1
; Language ......: English
; Description ...: Owns the window and the Direct2D pipeline: Win32 window and message pump,
;                  D3D11 device plus DXGI swap chain, the render loop with a fixed logic rate,
;                  shapes, text, images and the camera transform.
;                  Everything here talks to COM through the vtable indexes from NovaABI.au3.
; Author(s) .....: Numeric1
; Copyright .....: (C) 2026 Numeric1
; License .......: MIT - see the LICENSE file at the package root
; ===============================================================================================================================
#include-once

#include "NovaCore.au3"

; -----------------------------------------------------------------------------
; Win32
; -----------------------------------------------------------------------------

; #CURRENT# =====================================================================================================================
;_Nova_Camera
;_Nova_CameraX
;_Nova_CameraY
;_Nova_ClearColor
;_Nova_Create
;_Nova_Destroy
;_Nova_DrawEllipse
;_Nova_DrawLine
;_Nova_DrawMs
;_Nova_DrawRect
;_Nova_DT
;_Nova_FillCircle
;_Nova_FillRect
;_Nova_FPS
;_Nova_FrameCount
;_Nova_FrameMs
;_Nova_Height
;_Nova_HWnd
;_Nova_Image
;_Nova_ImageCount
;_Nova_ImageFree
;_Nova_ImageHeight
;_Nova_ImagePart
;_Nova_ImageScaled
;_Nova_ImageWidth
;_Nova_InputScript
;_Nova_IsRunning
;_Nova_Key
;_Nova_KeyHit
;_Nova_KeyInject
;_Nova_KeyUp
;_Nova_LoadImage
;_Nova_MouseDown
;_Nova_MouseHit
;_Nova_MouseX
;_Nova_MouseY
;_Nova_Quit
;_Nova_RectUI
;_Nova_Run
;_Nova_SetVSync
;_Nova_Text
;_Nova_TextUI
;_Nova_Time
;_Nova_Title
;_Nova_UpdateMs
;_Nova_WheelDelta
;_Nova_Width
; ===============================================================================================================================

; #INTERNAL# ====================================================================================================================
;__Nova_Addr
;__Nova_ApplyCamera
;__Nova_AttachTarget
;__Nova_Begin
;__Nova_Brush
;__Nova_ClearInput
;__Nova_ClearNow
;__Nova_ColorPtr
;__Nova_CreateWindow
;__Nova_DetachTarget
;__Nova_DoResize
;__Nova_DrawBmp
;__Nova_End
;__Nova_Format
;__Nova_FreeBrushes
;__Nova_FreeFormats
;__Nova_FreeImages
;__Nova_GfxInit
;__Nova_HR
;__Nova_ImgOK
;__Nova_PollKeyStates
;__Nova_Pump
;__Nova_QPCNow
;__Nova_SetTransform
;__Nova_SpriteTransformPop
;__Nova_SpriteTransformPush
;__Nova_WinErr
;__Nova_WndProc
; ===============================================================================================================================
Global Const $NOVA_WS_OVERLAPPEDWINDOW = 0x00CF0000
Global Const $NOVA_WS_VISIBLE = 0x10000000
Global Const $NOVA_WM_DESTROY = 0x0002
Global Const $NOVA_WM_KILLFOCUS = 0x0008
Global Const $NOVA_WM_SIZE = 0x0005
Global Const $NOVA_WM_CLOSE = 0x0010
Global Const $NOVA_WM_QUIT = 0x0012
Global Const $NOVA_WM_MOUSEMOVE = 0x0200
Global Const $NOVA_WM_LBUTTONDOWN = 0x0201
Global Const $NOVA_WM_LBUTTONUP = 0x0202
Global Const $NOVA_WM_RBUTTONDOWN = 0x0204
Global Const $NOVA_WM_RBUTTONUP = 0x0205
Global Const $NOVA_WM_MBUTTONDOWN = 0x0207
Global Const $NOVA_WM_MBUTTONUP = 0x0208
Global Const $NOVA_WM_MOUSEWHEEL = 0x020A
Global Const $NOVA_PM_REMOVE = 1
Global Const $NOVA_PM_NOYIELD = 2
Global Const $NOVA_IDC_ARROW = 32512
Global Const $NOVA_CS_HREDRAW_VREDRAW = 0x0003

; -----------------------------------------------------------------------------
; DirectX
; -----------------------------------------------------------------------------
Global Const $NOVA_DXGI_FORMAT_B8G8R8A8_UNORM = 87
Global Const $NOVA_DXGI_USAGE_RENDER_TARGET = 0x20
Global Const $NOVA_DXGI_SCALING_STRETCH = 0
Global Const $NOVA_DXGI_SWAP_EFFECT_FLIP_SEQUENTIAL = 4
Global Const $NOVA_DXGI_ALPHA_MODE_IGNORE = 3
Global Const $NOVA_D3D_DRIVER_TYPE_HARDWARE = 1
Global Const $NOVA_D3D_DRIVER_TYPE_WARP = 5
Global Const $NOVA_D3D11_CREATE_DEVICE_BGRA_SUPPORT = 0x20
Global Const $NOVA_D3D11_SDK_VERSION = 7

Global Const $NOVA_D2D1_FACTORY_TYPE_SINGLE_THREADED = 0
Global Const $NOVA_D2D1_RENDER_TARGET_TYPE_DEFAULT = 0
Global Const $NOVA_D2D1_RENDER_TARGET_TYPE_SOFTWARE = 1
Global Const $NOVA_D2D1_ALPHA_MODE_UNKNOWN = 0
Global Const $NOVA_D2D1_ALPHA_MODE_PREMULTIPLIED = 1
Global Const $NOVA_D2D1_ALPHA_MODE_STRAIGHT = 2
Global Const $NOVA_D2D1_ALPHA_MODE_IGNORE = 3
Global Const $NOVA_D2D1_BITMAP_OPTIONS_NONE = 0x0
Global Const $NOVA_D2D1_BITMAP_OPTIONS_TARGET = 0x1
Global Const $NOVA_D2D1_BITMAP_OPTIONS_CANNOT_DRAW = 0x2
Global Const $NOVA_D2D1_ANTIALIAS_MODE_PER_PRIMITIVE = 1
Global Const $NOVA_D2D1_TEXT_ANTIALIAS_MODE_CLEARTYPE = 3
Global Const $NOVA_D2D1_DRAW_TEXT_OPTIONS_NONE = 0
Global Const $NOVA_D2D1_INTERPOLATION_MODE_LINEAR = 1
Global Const $NOVA_D2D1_INTERPOLATION_MODE_NEAREST_NEIGHBOUR = 0

Global Const $NOVA_DWRITE_FACTORY_TYPE_SHARED = 0
; Locale passed to CreateTextFormat. The spike verified "en-us" ; NULL was
; not tested here, so the string is always supplied.
Global Const $NOVA_DWRITE_LOCALE = "en-us"
Global Const $NOVA_DWRITE_WEIGHT_NORMAL = 400
Global Const $NOVA_DWRITE_WEIGHT_BOLD = 700
Global Const $NOVA_DWRITE_STYLE_NORMAL = 0
Global Const $NOVA_DWRITE_STRETCH_NORMAL = 5
; DWRITE_TEXT_ALIGNMENT : LEADING=0 TRAILING=1 CENTER=2 JUSTIFY=3 (official
; header). Using 3 for TRAILING and 2 for CENTER are the classic mistakes.
Global Const $NOVA_DWRITE_TEXTALIGN_LEADING = 0
Global Const $NOVA_DWRITE_TEXTALIGN_TRAILING = 1
Global Const $NOVA_DWRITE_TEXTALIGN_CENTER = 2
Global Const $NOVA_DWRITE_TEXTALIGN_JUSTIFY = 3

Global Const $NOVA_WIC_ACCESS_READ = 0x80000000
Global Const $NOVA_WIC_METADATA_ONLOAD = 2
Global Const $NOVA_WIC_DITHER_NONE = 0
Global Const $NOVA_WIC_PALETTE_CUSTOM = 0
Global Const $NOVA_CLSCTX_INPROC_SERVER = 1

Global Const $NOVA_GDIP_PIXELFORMAT_32BPPARGB = 0x26200A

; -----------------------------------------------------------------------------
; Keys : the virtual key codes a game actually uses
; -----------------------------------------------------------------------------
Global Const $NOVA_VK_BACK = 0x08
Global Const $NOVA_VK_TAB = 0x09
Global Const $NOVA_VK_ENTER = 0x0D
Global Const $NOVA_VK_SHIFT = 0x10
Global Const $NOVA_VK_CONTROL = 0x11
Global Const $NOVA_VK_MENU = 0x12
Global Const $NOVA_VK_PAUSE = 0x13
Global Const $NOVA_VK_CAPSLOCK = 0x14
Global Const $NOVA_VK_ESCAPE = 0x1B
Global Const $NOVA_VK_SPACE = 0x20
Global Const $NOVA_VK_PRIOR = 0x21
Global Const $NOVA_VK_NEXT = 0x22
Global Const $NOVA_VK_END = 0x23
Global Const $NOVA_VK_HOME = 0x24
Global Const $NOVA_VK_LEFT = 0x25
Global Const $NOVA_VK_UP = 0x26
Global Const $NOVA_VK_RIGHT = 0x27
Global Const $NOVA_VK_DOWN = 0x28
Global Const $NOVA_VK_PRINTSCREEN = 0x2C
Global Const $NOVA_VK_SNAPSHOT = 0x2D
Global Const $NOVA_VK_INSERT = 0x2D
Global Const $NOVA_VK_DELETE = 0x2E
Global Const $NOVA_VK_HELP = 0x2F
Global Const $NOVA_VK_LWIN = 0x5B
Global Const $NOVA_VK_NUMLOCK = 0x90
Global Const $NOVA_VK_SCROLL = 0x91
Global Const $NOVA_VK_LSHIFT = 0xA0
Global Const $NOVA_VK_RSHIFT = 0xA1
Global Const $NOVA_VK_LCONTROL = 0xA2
Global Const $NOVA_VK_RCONTROL = 0xA3
Global Const $NOVA_VK_LMENU = 0xA4
Global Const $NOVA_VK_RMENU = 0xA5
Global Const $NOVA_VK_LBUTTON = 0x01
Global Const $NOVA_VK_RBUTTON = 0x02
Global Const $NOVA_VK_MBUTTON = 0x04
Global Const $NOVA_VK_F1 = 0x70

; -----------------------------------------------------------------------------
; Engine state (one instance per script : that is what keeps the API simple)
; -----------------------------------------------------------------------------
Global $g_NG_Init = 0
Global $g_NG_hInst = 0, $g_NG_hWnd = 0, $g_NG_hCb = 0, $g_NG_sClass = "NovaEngineWindow"
Global $g_NG_pD3D = 0, $g_NG_pD3DCtx = 0, $g_NG_pDxgiDev = 0, $g_NG_pAdapter = 0
Global $g_NG_pFactory2 = 0, $g_NG_pSwap = 0, $g_NG_pTargetBmp = 0, $g_NG_pSurface = 0
Global $g_NG_pD2DFac = 0, $g_NG_pD2DDev = 0, $g_NG_pCtx = 0
; Current target of the drawing primitives : the GPU device context normally,
; the software target laid on a DIB section during a capture. The slots of
; the drawing methods are IDENTICAL on both objects (ID2D1DeviceContext and
; ID2D1RenderTarget reuse 15/16/17/26/27/30/47/48/49) -- checked in
; NovaABI.au3, and capture would not exist without that coincidence.
Global $g_NG_pTgt = 0
Global $g_NG_pDW = 0, $g_NG_pWic = 0
Global $g_NG_W = 0, $g_NG_H = 0, $g_NG_NeedResize = 0, $g_NG_NeedRecreate = 0
Global $g_NG_VSync = 1, $g_NG_Quit = 0, $g_NG_InFrame = 0
Global $g_NG_CamX = 0, $g_NG_CamY = 0, $g_NG_CamApplied = 0
Global $g_NG_DefaultColor = 0xFFFFFFFF
Global $g_NG_sDraw = "" ; scene courante, rejouee a la demande par _Nova_Capture

; frame statistics
Global $g_NG_tFreq = DllStructCreate("int64"), $g_NG_tQpc = DllStructCreate("int64")
Global $g_NG_Freq = 0, $g_NG_tStart = 0, $g_NG_tLast = 0
Global $g_NG_DT = 0, $g_NG_FPS = 0, $g_NG_Frame = 0
; $g_NG_FpsSmooth : duration of a frame, read as a moving average (0.9/0.1). A
; fixed 0.5 s window was unusable : a 30-frame test never filled it and read 0,
; or worse the value of a half-filled window left over from startup.
Global $g_NG_FpsSmooth = 0
Global $g_NG_UpdateMs = 0, $g_NG_DrawMs = 0

; input : the keyboard comes from GetKeyboardState (one DllCall per frame), the
; mouse comes from the WM_* messages sent to our window -- more accurate than
; GetAsyncKeyState, which depends on the active window.
Global $g_NG_KeyNow[256], $g_NG_KeyPrev[256]
; 1 = states come from _Nova_KeyInject, the real keyboard is ignored (tests)
Global $g_NG_InputScripted = 0
Global $g_NG_tKeyState = DllStructCreate("byte[256]")
Global $g_NG_MouseX = 0, $g_NG_MouseY = 0, $g_NG_Wheel = 0
Global $g_NG_MBNow[3], $g_NG_MBPrev[3] ; left, right, middle

; loaded images : parallel arrays, index = handle returned by _Nova_LoadImage.
; An ID2D1Bitmap is only valid on the target that created it : $g_NG_Img holds the
; GPU version, $g_NG_ImgCpu the software version built at the first capture
; from the remembered path.
; image handles : the first one is 1. Zero stays reserved to signal a
; failure, as everywhere in the API (_Nova_LoadImage returns 0 + @error) -- a valid
; handle 0 would be confused with a failure in every user script.
Global $g_NG_Img[128], $g_NG_ImgW[128], $g_NG_ImgH[128], $g_NG_ImgN = 1
Global $g_NG_ImgPath[128], $g_NG_ImgCpu[128]

; brush caches (colour -> ID2D1SolidColorBrush pointer). A brush belongs
; to its target : switching target invalidates the whole cache.
Global $g_NG_BrushCol[64], $g_NG_BrushPtr[64], $g_NG_BrushN = 0, $g_NG_BrushOwner = 0
; text format caches
Global $g_NG_FmtKey[48], $g_NG_FmtPtr[48], $g_NG_FmtN = 0

; reused structures : no allocation inside the render loop
Global $g_NG_tColor = DllStructCreate("float;float;float;float")
Global $g_NG_tRect = DllStructCreate("float;float;float;float")
Global $g_NG_tRect2 = DllStructCreate("float;float;float;float")
; Source Rect of DrawBitmap. Measure _probe45 : the target reads these four values
; as FLOATS, not as D2D1_RECT_U like the header announces. Passing 0,0,8,8 as UINT
; gives denormals read as ~0 -> nothing is painted ; the same values as
; floats paint the expected 64 pixels.
Global $g_NG_tRectSrc = DllStructCreate("float;float;float;float")
; D2D1_ELLIPSE : centre (x, y) then radiusX, radiusY. Passed BY ADDRESS, see _Nova_FillCircle
Global $g_NG_tEllipse = DllStructCreate("float;float;float;float")
Global $g_NG_tMatrix = DllStructCreate("float;float;float;float;float;float")
; copy of the current matrix while flipping a sprite (see __Nova_MirrorPush)
Global $g_NG_tMatrix0 = DllStructCreate("float;float;float;float;float;float")
Global $g_NG_tOut = DllStructCreate("ptr")
Global $g_NG_tHr = DllStructCreate("long")
Global $g_NG_tTag = DllStructCreate("ptr")
Global $g_NG_tMsg = DllStructCreate($NOVA_STRUCT_ALIGN & "hwnd;uint;wparam;lparam;dword;dword;int;int")

; =============================================================================
; Aides internes
; =============================================================================

; #FUNCTION# ====================================================================================================================
; Name...........: __Nova_Addr
; Description ...: Resolves one vtable slot and writes a readable error if the object is null.
; Syntax.........: __Nova_Addr($pObj, $iSlot, $sNom)
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Resolving a null object pointer used to crash the process without a message.
; Related .......: __Nova_FN
;                  _Nova_LastError
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Nova_Addr($pObj, $iSlot, $sNom)
	If $pObj = 0 Then
		$g_NOVA_LastError = $sNom & " : objet nul (slot " & $iSlot & ")"
		Return 0
	EndIf
	Local $p = __Nova_FNC($pObj, $iSlot)
	If $p = 0 Then
		$g_NOVA_LastError = $sNom & " : slot " & $iSlot & " introuvable dans la vtable"
		__Nova_Log(1, $g_NOVA_LastError)
	EndIf
	Return $p
EndFunc   ;==>__Nova_Addr

; #FUNCTION# ====================================================================================================================
; Name...........: __Nova_HR
; Description ...: Pulls the HRESULT out of a DllCall result array, or -1 when the call itself failed.
; Syntax.........: __Nova_HR($a)
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_HRText
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Nova_HR($a)
	Return IsArray($a) ? $a[0] : -1
EndFunc   ;==>__Nova_HR

; #FUNCTION# ====================================================================================================================
; Name...........: __Nova_WinErr
; Description ...: Reads GetLastError as a number, 0 when unavailable.
; Syntax.........: __Nova_WinErr()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Win32 calls (RegisterClassExW, CreateWindowExW, ...) only return a boolean :
;                  the only diagnostic left is GetLastError. Without it a class failure stays silent.
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Nova_WinErr()
	Local $a = DllCall("kernel32.dll", "dword", "GetLastError")
	Return (@error Or Not IsArray($a)) ? 0 : $a[0]
EndFunc   ;==>__Nova_WinErr

; #FUNCTION# ====================================================================================================================
; Name...........: __Nova_QPCNow
; Description ...: Reads QueryPerformanceCounter as a 64-bit tick count.
; Syntax.........: __Nova_QPCNow()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: The engine clocks itself with the QPC, not TimerDiff, so the frame pacing is not tied to the 10 ms timer resolution.
; Related .......: _Nova_Time
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Nova_QPCNow()
	DllCall("kernel32.dll", "bool", "QueryPerformanceCounter", "struct*", $g_NG_tQpc)
	Return DllStructGetData($g_NG_tQpc, 1)
EndFunc   ;==>__Nova_QPCNow

; #FUNCTION# ====================================================================================================================
; Name...........: __Nova_PollKeyStates
; Description ...: Shifts the keyboard snapshot: current becomes previous, then reloads 256 virtual keys.
; Syntax.........: __Nova_PollKeyStates()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: One GetKeyboardState call per frame instead of 256 GetAsyncKeyState calls. The mouse
;                  does not come through here : its states are kept by the WM_LBUTTON*/WM_RBUTTON*/
;                  WM_MOUSEMOVE messages of our window, which avoids keys stuck when the pointer moves away.
; Related .......: _Nova_KeyHit
;                  _Nova_KeyUp
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Nova_PollKeyStates()
	Local $i
	For $i = 0 To 255
		$g_NG_KeyPrev[$i] = $g_NG_KeyNow[$i]
	Next
	For $i = 0 To 2
		$g_NG_MBPrev[$i] = $g_NG_MBNow[$i]
	Next
	; scripted mode (tests, replays) : states come from _Nova_KeyInject and are
	; not overwritten by the real keyboard. Without this switch no input
	; sequence would be reproducible down to the pixel.
	If $g_NG_InputScripted Then Return 1
	DllCall("user32.dll", "bool", "GetKeyboardState", "struct*", $g_NG_tKeyState)
	If @error Then
		$g_NOVA_LastError = "GetKeyboardState indisponible"
		Return 0
	EndIf
	For $i = 0 To 255
		$g_NG_KeyNow[$i] = BitAND(DllStructGetData($g_NG_tKeyState, 1, $i + 1), 0x80) ? 1 : 0
	Next
	Return 1
EndFunc   ;==>__Nova_PollKeyStates

; #FUNCTION# ====================================================================================================================
; Name...........: __Nova_ClearInput
; Description ...: Forgets every pressed key and button, for when the window loses focus.
; Syntax.........: __Nova_ClearInput()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: A key the player never released would stay held until its next press.
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Nova_ClearInput()
	Local $i
	For $i = 0 To 255
		$g_NG_KeyNow[$i] = 0
		$g_NG_KeyPrev[$i] = 0
	Next
	For $i = 0 To 2
		$g_NG_MBNow[$i] = 0
		$g_NG_MBPrev[$i] = 0
	Next
EndFunc   ;==>__Nova_ClearInput

; =============================================================================
; Window
; =============================================================================
; #FUNCTION# ====================================================================================================================
; Name...........: __Nova_WndProc
; Description ...: Window procedure: size, focus, keys, mouse and wheel feed the engine state.
; Syntax.........: __Nova_WndProc($hWnd, $iMsg, $wParam, $lParam)
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Registered through DllCallbackRegister, so it runs on the AutoIt thread and must never block.
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Nova_WndProc($hWnd, $iMsg, $wParam, $lParam)
	Switch $iMsg
		Case $NOVA_WM_SIZE
			; never resize inside the WndProc : the COM objects live in the
			; loop, and killing the target during a message may cross a DrawBitmap in flight.
			$g_NG_NeedResize = 1
			Return 0
		Case $NOVA_WM_MOUSEMOVE
			; X and Y are signed 16 bit integers, packed into lParam
			$g_NG_MouseX = __Nova_S16(__Nova_LoWord($lParam))
			$g_NG_MouseY = __Nova_S16(__Nova_HiWord($lParam))
			Return 0
		Case $NOVA_WM_LBUTTONDOWN
			$g_NG_MBNow[0] = 1
			Return 0
		Case $NOVA_WM_LBUTTONUP
			$g_NG_MBNow[0] = 0
			Return 0
		Case $NOVA_WM_RBUTTONDOWN
			$g_NG_MBNow[1] = 1
			Return 0
		Case $NOVA_WM_RBUTTONUP
			$g_NG_MBNow[1] = 0
			Return 0
		Case $NOVA_WM_MBUTTONDOWN
			$g_NG_MBNow[2] = 1
			Return 0
		Case $NOVA_WM_MBUTTONUP
			$g_NG_MBNow[2] = 0
			Return 0
		Case $NOVA_WM_MOUSEWHEEL
			$g_NG_Wheel += __Nova_S16(__Nova_HiWord($lParam))
			Return 0
		Case $NOVA_WM_KILLFOCUS
			__Nova_ClearInput()
			Return 0
		Case $NOVA_WM_CLOSE
			DllCall("user32.dll", "bool", "DestroyWindow", "hwnd", $hWnd)
			Return 0
		Case $NOVA_WM_DESTROY
			$g_NG_Quit = 1
			DllCall("user32.dll", "none", "PostQuitMessage", "int", 0)
			Return 0
	EndSwitch
	Local $a = DllCall("user32.dll", "lresult", "DefWindowProcW", "hwnd", $hWnd, "uint", $iMsg, _
			"wparam", $wParam, "lparam", $lParam)
	Return @error ? 0 : $a[0]
EndFunc   ;==>__Nova_WndProc

; #FUNCTION# ====================================================================================================================
; Name...........: __Nova_CreateWindow
; Description ...: Registers the class, creates the window and installs the callback procedure.
; Syntax.........: __Nova_CreateWindow($sTitle, $iW, $iH)
; Parameters ....: 
; Return values .: Success: window handle. Failure: 0 and @error = $NOVA_ERR_DLL.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Nova_CreateWindow($sTitle, $iW, $iH)
	$g_NG_hInst = DllCall("kernel32.dll", "ptr", "GetModuleHandleW", "ptr", 0)[0]
	$g_NG_hCb = DllCallbackRegister("__Nova_WndProc", "lresult", "hwnd;uint;wparam;lparam")
	If @error Or $g_NG_hCb = 0 Then Return __Nova_Fail("DllCallbackRegister WndProc", 0, $NOVA_ERR_DLL)
	Local $pCb = DllCallbackGetPtr($g_NG_hCb)

	Local $tCls = DllStructCreate("wchar[32]")
	DllStructSetData($tCls, 1, $g_NG_sClass)
	Local $tCur = DllCall("user32.dll", "ptr", "LoadCursorW", "ptr", 0, "ptr", $NOVA_IDC_ARROW)

	; WNDCLASSEXW, in the REAL order of the windowsx.h header :
	;   1 cbSize, 2 style, 3 lpfnWndProc, 4 cbClsExtra, 5 cbWndExtra, 6 hInstance,
	;   7 hIcon, 8 hCursor, 9 hbrBackground, 10 lpszMenuName, 11 lpszClassName,
	;   12 hIconSm. Putting lpszClassName at 12 (the slot of hIconSm) makes
	;   RegisterClassExW fail silently : the class never receives its name.
	Local $tWC = DllStructCreate($NOVA_STRUCT_ALIGN & "uint;uint;ptr;int;int;ptr;ptr;ptr;ptr;ptr;ptr;ptr")
	DllStructSetData($tWC, 1, DllStructGetSize($tWC))
	DllStructSetData($tWC, 2, $NOVA_CS_HREDRAW_VREDRAW)
	DllStructSetData($tWC, 3, $pCb)
	DllStructSetData($tWC, 6, $g_NG_hInst)
	DllStructSetData($tWC, 8, $tCur[0])
	DllStructSetData($tWC, 9, 0) ; no system erase : the GPU paints everything
	DllStructSetData($tWC, 11, DllStructGetPtr($tCls))
	Local $r = DllCall("user32.dll", "ushort", "RegisterClassExW", "struct*", $tWC)
	If @error Or $r[0] = 0 Then
		; the class outlives _Nova_Destroy when it was left registered : Windows keeps
		; the original WndProc there, a thunk freed by DllCallbackFree. Re-read
		; the class (GetClassInfoExW writes into a real WNDCLASSEXW : a null pointer
		; as third parameter returns Win32 998, not "not found") and
		; re-register only when the stored address is no longer the right one.
		Local $tGet = DllStructCreate($NOVA_STRUCT_ALIGN & "uint;uint;ptr;int;int;ptr;ptr;ptr;ptr;ptr;ptr;ptr")
		DllStructSetData($tGet, 1, DllStructGetSize($tGet))
		Local $g = DllCall("user32.dll", "bool", "GetClassInfoExW", "ptr", $g_NG_hInst, "struct*", $tCls, "struct*", $tGet)
		Local $pOld = (Not @error And $g[0] <> 0) ? DllStructGetData($tGet, 3) : 0
		If $pOld <> $pCb Then
			DllCall("user32.dll", "bool", "UnregisterClassW", "struct*", $tCls, "ptr", $g_NG_hInst)
			$r = DllCall("user32.dll", "ushort", "RegisterClassExW", "struct*", $tWC)
			If @error Or $r[0] = 0 Then _
					Return __Nova_Fail("RegisterClassExW (" & $g_NG_sClass & ")", __Nova_WinErr(), $NOVA_ERR_DLL)
			__Nova_Log(3, "classe reinscrite sur la nouvelle WndProc : " & $g_NG_sClass)
		Else
			__Nova_Log(3, "classe deja installee : " & $g_NG_sClass)
		EndIf
	Else
		__Nova_Log(3, "classe de fenetre posee : " & $g_NG_sClass)
	EndIf

	; wanted size = client area ; AdjustWindowRect adds the title bar and borders
	Local $tR = DllStructCreate("int;int;int;int")
	DllStructSetData($tR, 3, $iW)
	DllStructSetData($tR, 4, $iH)
	DllCall("user32.dll", "bool", "AdjustWindowRect", "struct*", $tR, "dword", $NOVA_WS_OVERLAPPEDWINDOW, "bool", 0)
	Local $cw = DllStructGetData($tR, 3) - DllStructGetData($tR, 1)
	Local $ch = DllStructGetData($tR, 4) - DllStructGetData($tR, 2)

	$g_NG_hWnd = DllCall("user32.dll", "hwnd", "CreateWindowExW", "dword", 0, "struct*", $tCls, _
			"wstr", $sTitle, "dword", BitOR($NOVA_WS_OVERLAPPEDWINDOW, $NOVA_WS_VISIBLE), _
			"int", 100, "int", 60, "int", $cw, "int", $ch, "hwnd", 0, "handle", 0, _
			"ptr", $g_NG_hInst, "ptr", 0)[0]
	If $g_NG_hWnd = 0 Then Return __Nova_Fail("CreateWindowExW", __Nova_WinErr(), $NOVA_ERR_DLL)
	DllCall("user32.dll", "bool", "UpdateWindow", "hwnd", $g_NG_hWnd)

	Local $tC = DllStructCreate("int;int;int;int")
	DllCall("user32.dll", "bool", "GetClientRect", "hwnd", $g_NG_hWnd, "struct*", $tC)
	$g_NG_W = DllStructGetData($tC, 3)
	$g_NG_H = DllStructGetData($tC, 4)
	If $g_NG_W < 2 Or $g_NG_H < 2 Then
		$g_NG_W = $iW
		$g_NG_H = $iH
	EndIf
	__Nova_Log(3, "fenetre 0x" & Hex($g_NG_hWnd) & " client " & $g_NG_W & "x" & $g_NG_H)
	Return 1
EndFunc   ;==>__Nova_CreateWindow

; =============================================================================
; Graphics chain
; =============================================================================
; #FUNCTION# ====================================================================================================================
; Name...........: __Nova_GfxInit
; Description ...: Builds the graphics chain: D3D11 device, DXGI factory, swap chain, Direct2D device context and targets.
; Syntax.........: __Nova_GfxInit($iWarp)
; Parameters ....: $iWarp - 1 forces the software rasteriser, for machines without a usable GPU or for debugging
; Return values .: Success: 1. Failure: 0 with @error = $NOVA_ERR_DLL or $NOVA_ERR_HR.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Nova_GfxInit($iWarp)
	If Not _Nova_LoadCoreLibs() Then Return __Nova_Fail("LoadLibrary DirectX", 0, $NOVA_ERR_DLL)

	; 1) D3D11 device (WARP = CPU rendering, troubleshooting when the driver refuses hardware)
	Local $tDev = DllStructCreate("ptr"), $tCtx = DllStructCreate("ptr"), $tFl = DllStructCreate("uint")
	Local $iDrv = $iWarp ? $NOVA_D3D_DRIVER_TYPE_WARP : $NOVA_D3D_DRIVER_TYPE_HARDWARE
	Local $a = DllCall("d3d11.dll", "long", "D3D11CreateDevice", "ptr", 0, "int", $iDrv, "ptr", 0, _
			"uint", $NOVA_D3D11_CREATE_DEVICE_BGRA_SUPPORT, "ptr", 0, "uint", 0, _
			"uint", $NOVA_D3D11_SDK_VERSION, "struct*", $tDev, "struct*", $tFl, "struct*", $tCtx)
	If @error Then Return __Nova_Fail("DllCall D3D11CreateDevice", 0, $NOVA_ERR_DLL)
	If $a[0] < 0 Then Return __Nova_Fail("D3D11CreateDevice", $a[0])
	$g_NG_pD3D = DllStructGetData($tDev, 1)
	$g_NG_pD3DCtx = DllStructGetData($tCtx, 1)
	__Nova_Log(3, "niveau d'electronique GPU : 0x" & Hex(DllStructGetData($tFl, 1), 6))

	; 2) IDXGIDevice -> IDXGIAdapter -> IDXGIFactory2
	Local $p = 0
	If Not __Nova_QI($g_NG_pD3D, $NOVA_IID_IDXGIDEVICE, $p) Or $p = 0 Then _
			Return __Nova_Fail("QueryInterface IDXGIDevice", 0, $NOVA_ERR_HR)
	$g_NG_pDxgiDev = $p
	$a = DllCallAddress("long", __Nova_Addr($g_NG_pDxgiDev, $NOVA_VT_IDXGIDEVICE_GETADAPTER, "GetAdapter"), _
			"ptr", $g_NG_pDxgiDev, "struct*", $g_NG_tOut)
	If __Nova_HR($a) < 0 Then Return __Nova_Fail("IDXGIDevice::GetAdapter", __Nova_HR($a))
	$g_NG_pAdapter = DllStructGetData($g_NG_tOut, 1)

	$a = DllCallAddress("long", __Nova_Addr($g_NG_pAdapter, $NOVA_VT_IDXGIOBJECT_GETPARENT, "GetParent"), _
			"ptr", $g_NG_pAdapter, "ptr", __Nova_IID($NOVA_IID_IDXGIFACTORY2), "struct*", $g_NG_tOut)
	If __Nova_HR($a) < 0 Then Return __Nova_Fail("IDXGIObject::GetParent(IDXGIFactory2)", __Nova_HR($a))
	$g_NG_pFactory2 = DllStructGetData($g_NG_tOut, 1)

	; 3) swap chain in flip mode : 2 buffers, DXGI_FORMAT B8G8R8A8
	; DXGI_SWAP_CHAIN_DESC1 : Width Format SampleQuality BufferUsage Scaling AlphaMode
	;                         Height Stereo SampleCount BufferCount SwapEffect Flags
	Local $tDesc = DllStructCreate("uint;uint;uint;uint;uint;uint;uint;uint;uint;uint;uint;uint")
	DllStructSetData($tDesc, 1, $g_NG_W)
	DllStructSetData($tDesc, 2, $g_NG_H)
	DllStructSetData($tDesc, 3, $NOVA_DXGI_FORMAT_B8G8R8A8_UNORM)
	DllStructSetData($tDesc, 4, 0)
	DllStructSetData($tDesc, 5, 1)
	DllStructSetData($tDesc, 6, 0)
	DllStructSetData($tDesc, 7, $NOVA_DXGI_USAGE_RENDER_TARGET)
	DllStructSetData($tDesc, 8, 2) ; flip impose BufferCount >= 2
	DllStructSetData($tDesc, 9, $NOVA_DXGI_SCALING_STRETCH)
	DllStructSetData($tDesc, 10, $NOVA_DXGI_SWAP_EFFECT_FLIP_SEQUENTIAL)
	DllStructSetData($tDesc, 11, $NOVA_DXGI_ALPHA_MODE_IGNORE)
	DllStructSetData($tDesc, 12, 0)

	$a = DllCallAddress("long", __Nova_Addr($g_NG_pFactory2, _
			$NOVA_VT_IDXGIFACTORY2_CREATESWAPCHAINFORHWND, "CreateSwapChainForHwnd"), _
			"ptr", $g_NG_pFactory2, "ptr", $g_NG_pD3D, "ptr", $g_NG_hWnd, _
			"ptr", DllStructGetPtr($tDesc), "ptr", 0, "ptr", 0, "struct*", $g_NG_tOut)
	If __Nova_HR($a) < 0 Then Return __Nova_Fail("CreateSwapChainForHwnd", __Nova_HR($a))
	$g_NG_pSwap = DllStructGetData($g_NG_tOut, 1)

	; 4) Direct2D 1.1 : fabrique, device, device context
	$a = DllCall("d2d1.dll", "long", "D2D1CreateFactory", "int", $NOVA_D2D1_FACTORY_TYPE_SINGLE_THREADED, _
			"ptr", __Nova_IID($NOVA_IID_ID2D1FACTORY1), "ptr", 0, "struct*", $g_NG_tOut)
	If $a[0] < 0 Then Return __Nova_Fail("D2D1CreateFactory(ID2D1Factory1)", $a[0])
	$g_NG_pD2DFac = DllStructGetData($g_NG_tOut, 1)

	$a = DllCallAddress("long", __Nova_Addr($g_NG_pD2DFac, $NOVA_VT_ID2D1FACTORY1_CREATEDEVICE, "CreateDevice"), _
			"ptr", $g_NG_pD2DFac, "ptr", $g_NG_pDxgiDev, "struct*", $g_NG_tOut)
	If __Nova_HR($a) < 0 Then Return __Nova_Fail("ID2D1Factory1::CreateDevice", __Nova_HR($a))
	$g_NG_pD2DDev = DllStructGetData($g_NG_tOut, 1)

	$a = DllCallAddress("long", __Nova_Addr($g_NG_pD2DDev, _
			$NOVA_VT_ID2D1DEVICE_CREATEDEVICECONTEXT, "CreateDeviceContext"), _
			"ptr", $g_NG_pD2DDev, "uint", 0, "struct*", $g_NG_tOut)
	If __Nova_HR($a) < 0 Then Return __Nova_Fail("ID2D1Device::CreateDeviceContext", __Nova_HR($a))
	$g_NG_pCtx = DllStructGetData($g_NG_tOut, 1)
	$g_NG_pTgt = $g_NG_pCtx

	; 5) DirectWrite
	$a = DllCall("dwrite.dll", "long", "DWriteCreateFactory", "uint", $NOVA_DWRITE_FACTORY_TYPE_SHARED, _
			"ptr", __Nova_IID($NOVA_IID_IDWRITEFACTORY), "struct*", $g_NG_tOut)
	If $a[0] < 0 Then Return __Nova_Fail("DWriteCreateFactory", $a[0])
	$g_NG_pDW = DllStructGetData($g_NG_tOut, 1)

	; 6) WIC : used for DECODING images (the WIC encoders are unusable here,
	;    encoding goes through GDI+ -- docs/technique.md)
	DllCall("ole32.dll", "long", "CoInitializeEx", "ptr", 0, "dword", 2)
	$a = DllCall("ole32.dll", "long", "CoCreateInstance", "ptr", __Nova_IID($NOVA_CLSID_WICIMAGINGFACTORY), _
			"ptr", 0, "dword", $NOVA_CLSCTX_INPROC_SERVER, "ptr", __Nova_IID($NOVA_IID_IWICIMAGINGFACTORY), _
			"struct*", $g_NG_tOut)
	If $a[0] < 0 Then Return __Nova_Fail("CoCreateInstance(WICImagingFactory)", $a[0])
	$g_NG_pWic = DllStructGetData($g_NG_tOut, 1)

	Return __Nova_AttachTarget()
EndFunc   ;==>__Nova_GfxInit

; #FUNCTION# ====================================================================================================================
; Name...........: __Nova_AttachTarget
; Description ...: Takes swap chain buffer 0 and sets it as the render target of the device context.
; Syntax.........: __Nova_AttachTarget()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: __Nova_DetachTarget
;                  __Nova_DoResize
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Nova_AttachTarget()
	__Nova_DetachTarget()
	Local $a = DllCallAddress("long", __Nova_Addr($g_NG_pSwap, $NOVA_VT_IDXGISWAPCHAIN_GETBUFFER, "GetBuffer"), _
			"ptr", $g_NG_pSwap, "uint", 0, "ptr", __Nova_IID($NOVA_IID_ID3D11TEXTURE2D), "struct*", $g_NG_tOut)
	If __Nova_HR($a) < 0 Then Return __Nova_Fail("IDXGISwapChain::GetBuffer", __Nova_HR($a))
	Local $pTex = DllStructGetData($g_NG_tOut, 1)
	If $pTex = 0 Then Return __Nova_Fail("GetBuffer a rendu NULL", 0, $NOVA_ERR_HR)

	Local $pSurf = 0
	If Not __Nova_QI($pTex, $NOVA_IID_IDXGISURFACE, $pSurf) Or $pSurf = 0 Then
		__Nova_Release($pTex)
		Return __Nova_Fail("QueryInterface IDXGISurface", 0, $NOVA_ERR_HR)
	EndIf
	__Nova_Release($pTex)
	$g_NG_pSurface = $pSurf

	; D2D1_BITMAP_PROPERTIES1 : pixelFormat.format, alphaMode, dpiX, dpiY, options, colorContext
	Local $tP = DllStructCreate($NOVA_STRUCT_ALIGN & "uint;uint;float;float;uint;ptr")
	DllStructSetData($tP, 1, $NOVA_DXGI_FORMAT_B8G8R8A8_UNORM)
	DllStructSetData($tP, 2, $NOVA_D2D1_ALPHA_MODE_IGNORE)
	DllStructSetData($tP, 3, 96.0)
	DllStructSetData($tP, 4, 96.0)
	DllStructSetData($tP, 5, BitOR($NOVA_D2D1_BITMAP_OPTIONS_TARGET, $NOVA_D2D1_BITMAP_OPTIONS_CANNOT_DRAW))
	DllStructSetData($tP, 6, 0)

	$a = DllCallAddress("long", __Nova_Addr($g_NG_pCtx, _
			$NOVA_VT_ID2D1DEVICECONTEXT_CREATEBITMAPFROMDXGISURFACE, "CreateBitmapFromDxgiSurface"), _
			"ptr", $g_NG_pCtx, "ptr", $g_NG_pSurface, "ptr", DllStructGetPtr($tP), "struct*", $g_NG_tOut)
	If __Nova_HR($a) < 0 Then Return __Nova_Fail("CreateBitmapFromDxgiSurface", __Nova_HR($a))
	$g_NG_pTargetBmp = DllStructGetData($g_NG_tOut, 1)
	If $g_NG_pTargetBmp = 0 Then Return __Nova_Fail("cible de rendu nulle", 0, $NOVA_ERR_HR)

	$a = DllCallAddress("long", __Nova_Addr($g_NG_pCtx, $NOVA_VT_ID2D1DEVICECONTEXT_SETTARGET, "SetTarget"), _
			"ptr", $g_NG_pCtx, "ptr", $g_NG_pTargetBmp)
	If __Nova_HR($a) < 0 Then Return __Nova_Fail("ID2D1DeviceContext::SetTarget", __Nova_HR($a))

	$a = DllCallAddress("long", __Nova_Addr($g_NG_pCtx, $NOVA_VT_ID2D1DEVICECONTEXT_SETANTIALIASMODE, "SetAntialiasMode"), _
			"ptr", $g_NG_pCtx, "int", $NOVA_D2D1_ANTIALIAS_MODE_PER_PRIMITIVE)
	$a = DllCallAddress("long", __Nova_Addr($g_NG_pCtx, $NOVA_VT_ID2D1DEVICECONTEXT_SETTEXTANTIALIASMODE, "SetTextAntialiasMode"), _
			"ptr", $g_NG_pCtx, "int", $NOVA_D2D1_TEXT_ANTIALIAS_MODE_CLEARTYPE)
	$g_NG_CamApplied = 0
	__Nova_Log(3, "cible D2D rattachee au tampon avant (" & $g_NG_W & "x" & $g_NG_H & ")")
	Return 1
EndFunc   ;==>__Nova_AttachTarget

; #FUNCTION# ====================================================================================================================
; Name...........: __Nova_DetachTarget
; Description ...: Sets the render target to null so the swap chain can be resized.
; Syntax.........: __Nova_DetachTarget()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Resize fails with DXGI_ERROR_INVALID_CALL while a target is attached.
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Nova_DetachTarget()
	If $g_NG_pCtx Then
		DllCallAddress("none", __Nova_Addr($g_NG_pCtx, $NOVA_VT_ID2D1DEVICECONTEXT_SETTARGET, "SetTarget(NULL)"), _
				"ptr", $g_NG_pCtx, "ptr", 0)
	EndIf
	If $g_NG_pTargetBmp Then __Nova_Release($g_NG_pTargetBmp)
	$g_NG_pTargetBmp = 0
	If $g_NG_pSurface Then __Nova_Release($g_NG_pSurface)
	$g_NG_pSurface = 0
	; the brushes belong to the target that was re-hosted
	__Nova_FreeBrushes()
	$g_NG_CamApplied = 0
EndFunc   ;==>__Nova_DetachTarget

; #FUNCTION# ====================================================================================================================
; Name...........: __Nova_DoResize
; Description ...: Rebuilds the back buffer after a WM_SIZE, at the new client size.
; Syntax.........: __Nova_DoResize()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Zero-sized windows (minimised) are skipped: ResizeBuffers rejects width 0.
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Nova_DoResize()
	$g_NG_NeedResize = 0
	Local $tC = DllStructCreate("int;int;int;int")
	DllCall("user32.dll", "bool", "GetClientRect", "hwnd", $g_NG_hWnd, "struct*", $tC)
	Local $w = DllStructGetData($tC, 3), $h = DllStructGetData($tC, 4)
	If $w < 2 Or $h < 2 Then Return 1 ; fenetre minimisee : on attend
	$g_NG_W = $w
	$g_NG_H = $h
	__Nova_DetachTarget()
	; ResizeBuffers(BufferCount, Width, Height, NewFormat, SwapChainFlags)
	Local $a = DllCallAddress("long", __Nova_Addr($g_NG_pSwap, $NOVA_VT_IDXGISWAPCHAIN_RESIZEBUFFERS, "ResizeBuffers"), _
			"ptr", $g_NG_pSwap, "uint", 0, "uint", $w, "uint", $h, _
			"uint", $NOVA_DXGI_FORMAT_B8G8R8A8_UNORM, "uint", 0)
	If __Nova_HR($a) < 0 Then
		$g_NG_NeedRecreate = 1
		Return __Nova_Fail("IDXGISwapChain::ResizeBuffers", __Nova_HR($a))
	EndIf
	__Nova_AttachTarget()
	__Nova_Log(3, "redimensionnement " & $w & "x" & $h & " applique")
	Return 1
EndFunc   ;==>__Nova_DoResize

; =============================================================================
; Cached brushes and text formats
; =============================================================================
; #FUNCTION# ====================================================================================================================
; Name...........: __Nova_Brush
; Description ...: Returns a solid brush for a 0xAARRGGBB colour, reusing the cached ones.
; Syntax.........: __Nova_Brush($iColor)
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Brushes belong to the target they were created on: the cache is dropped when the target changes.
; Related .......: __Nova_FreeBrushes
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Nova_Brush($iColor)
	If $g_NG_BrushOwner <> $g_NG_pTgt Then
		__Nova_FreeBrushes()
		$g_NG_BrushOwner = $g_NG_pTgt
	EndIf
	If $iColor = 0 Then $iColor = $g_NG_DefaultColor
	Local $i
	For $i = 0 To $g_NG_BrushN - 1
		If $g_NG_BrushCol[$i] = $iColor Then Return $g_NG_BrushPtr[$i]
	Next
	If $g_NG_BrushN >= 64 Then
		__Nova_FreeBrushes()
		$g_NG_BrushN = 0
	EndIf
	__Nova_ColorToStruct($g_NG_tColor, $iColor)
	Local $a = DllCallAddress("long", __Nova_Addr($g_NG_pTgt, _
			$NOVA_VT_ID2D1DEVICECONTEXT_CREATESOLIDCOLORBRUSH, "CreateSolidColorBrush"), _
			"ptr", $g_NG_pTgt, "ptr", DllStructGetPtr($g_NG_tColor), "ptr", 0, "struct*", $g_NG_tOut)
	If __Nova_HR($a) < 0 Then
		__Nova_Fail("CreateSolidColorBrush", __Nova_HR($a))
		Return 0
	EndIf
	Local $p = DllStructGetData($g_NG_tOut, 1)
	$g_NG_BrushCol[$g_NG_BrushN] = $iColor
	$g_NG_BrushPtr[$g_NG_BrushN] = $p
	$g_NG_BrushN += 1
	Return $p
EndFunc   ;==>__Nova_Brush

; #FUNCTION# ====================================================================================================================
; Name...........: __Nova_FreeBrushes
; Description ...: Releases every cached brush.
; Syntax.........: __Nova_FreeBrushes()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Nova_FreeBrushes()
	Local $i
	For $i = 0 To $g_NG_BrushN - 1
		If $g_NG_BrushPtr[$i] Then __Nova_Release($g_NG_BrushPtr[$i])
		$g_NG_BrushPtr[$i] = 0
		$g_NG_BrushCol[$i] = 0
	Next
	$g_NG_BrushN = 0
EndFunc   ;==>__Nova_FreeBrushes

; #FUNCTION# ====================================================================================================================
; Name...........: __Nova_Format
; Description ...: Returns the cached DirectWrite text format for a font, size, weight and alignment.
; Syntax.........: __Nova_Format($sFont, $fSize, $iWeight, $iAlign)
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: __Nova_FreeFormats
;                  _Nova_Text
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Nova_Format($sFont, $fSize, $iWeight, $iAlign)
	Local $sKey = $sFont & "|" & $fSize & "|" & $iWeight & "|" & $iAlign
	Local $i
	For $i = 0 To $g_NG_FmtN - 1
		If $g_NG_FmtKey[$i] = $sKey Then Return $g_NG_FmtPtr[$i]
	Next
	If $g_NG_FmtN >= 48 Then Return SetError($NOVA_ERR_FULL, 0, 0)
	; IDWriteFactory::CreateTextFormat = 8 parameters BESIDES This :
	;   fontFamilyName, fontCollection, weight, style, stretch, fontSize,
	;   localeName, ppf. The 12 argument form (with textAlignment,
	;   paragraphAlignment, wordWrapping...) belongs to IDWriteFactory2/TextFactory
	;   1.2 or a confusion with IDWriteTextFormat : passing 12 args here sets
	;   the fields wrong and corrupts the stack. Alignment is set AFTER,
	;   with IDWriteTextFormat::SetTextAlignment (slot 3, 1 parameter).
	Local $a = DllCallAddress("long", __Nova_Addr($g_NG_pDW, $NOVA_VT_IDWRITEFACTORY_CREATETEXTFORMAT, "CreateTextFormat"), _
			"ptr", $g_NG_pDW, "wstr", $sFont, "ptr", 0, "int", $iWeight, _
			"int", $NOVA_DWRITE_STYLE_NORMAL, "int", $NOVA_DWRITE_STRETCH_NORMAL, _
			"float", $fSize, "wstr", $NOVA_DWRITE_LOCALE, "struct*", $g_NG_tOut)
	If __Nova_HR($a) < 0 Then
		__Nova_Fail("IDWriteFactory::CreateTextFormat", __Nova_HR($a))
		Return 0
	EndIf
	Local $p = DllStructGetData($g_NG_tOut, 1)
	If $p = 0 Then Return SetError($NOVA_ERR_HR, 0, 0)
	If $iAlign <> $NOVA_DWRITE_TEXTALIGN_LEADING Then
		$a = DllCallAddress("long", __Nova_Addr($p, $NOVA_VT_IDWRITETEXTFORMAT_SETTEXTALIGNMENT, "SetTextAlignment"), _
				"ptr", $p, "int", $iAlign)
		; an alignment failure does not make the text unusable : we carry on
		If @error Then __Nova_Log(2, "SetTextAlignment : appel impossible")
	EndIf
	$g_NG_FmtKey[$g_NG_FmtN] = $sKey
	$g_NG_FmtPtr[$g_NG_FmtN] = $p
	$g_NG_FmtN += 1
	Return $p
EndFunc   ;==>__Nova_Format

; #FUNCTION# ====================================================================================================================
; Name...........: __Nova_FreeFormats
; Description ...: Releases every cached text format.
; Syntax.........: __Nova_FreeFormats()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Nova_FreeFormats()
	Local $i
	For $i = 0 To $g_NG_FmtN - 1
		If $g_NG_FmtPtr[$i] Then __Nova_Release($g_NG_FmtPtr[$i])
		$g_NG_FmtPtr[$i] = 0
		$g_NG_FmtKey[$i] = ""
	Next
	$g_NG_FmtN = 0
EndFunc   ;==>__Nova_FreeFormats

; =============================================================================
; Render loop
; =============================================================================
; #FUNCTION# ====================================================================================================================
; Name...........: __Nova_ApplyCamera
; Description ...: Writes the camera translation into the context transform.
; Syntax.........: __Nova_ApplyCamera()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_Camera
;                  __Nova_SetTransform
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Nova_ApplyCamera()
	; D2D1_MATRIX_3X2_F = _11 _12 _21 _22 _31 _32 : translation pure
	DllStructSetData($g_NG_tMatrix, 1, 1.0)
	DllStructSetData($g_NG_tMatrix, 2, 0.0)
	DllStructSetData($g_NG_tMatrix, 3, 0.0)
	DllStructSetData($g_NG_tMatrix, 4, 1.0)
	DllStructSetData($g_NG_tMatrix, 5, -$g_NG_CamX)
	DllStructSetData($g_NG_tMatrix, 6, -$g_NG_CamY)
	DllCallAddress("none", __Nova_Addr($g_NG_pTgt, $NOVA_VT_ID2D1DEVICECONTEXT_SETTRANSFORM, "SetTransform"), _
			"ptr", $g_NG_pTgt, "ptr", DllStructGetPtr($g_NG_tMatrix))
	$g_NG_CamApplied = 1
EndFunc   ;==>__Nova_ApplyCamera

; #FUNCTION# ====================================================================================================================
; Name...........: __Nova_Begin
; Description ...: Opens a frame: BeginDraw, clear colour and the camera transform.
; Syntax.........: __Nova_Begin($iColor)
; Parameters ....: $iColor - 0xAARRGGBB background, or -1 to keep the configured clear colour
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: __Nova_End
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Nova_Begin($iColor)
	$g_NG_InFrame = 1
	DllCallAddress("none", __Nova_Addr($g_NG_pTgt, $NOVA_VT_ID2D1DEVICECONTEXT_BEGINDRAW, "BeginDraw"), _
			"ptr", $g_NG_pTgt)
	If @error Then
		$g_NOVA_LastError = "ID2D1DeviceContext::BeginDraw : appel impossible"
		$g_NG_InFrame = 0
		Return 0
	EndIf
	__Nova_ClearNow($iColor)
	If Not $g_NG_CamApplied Or $g_NG_CamX <> 0 Or $g_NG_CamY <> 0 Then __Nova_ApplyCamera()
	Return 1
EndFunc   ;==>__Nova_Begin

; #FUNCTION# ====================================================================================================================
; Name...........: __Nova_ClearNow
; Description ...: Clears the current target immediately, even mid-frame.
; Syntax.........: __Nova_ClearNow($iColor)
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: The colour struct and its four floats passed by value is an access violation.
; Related .......: _Nova_ClearColor
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Nova_ClearNow($iColor)
	DllCallAddress("none", __Nova_Addr($g_NG_pTgt, $NOVA_VT_ID2D1DEVICECONTEXT_CLEAR, "Clear"), _
			"ptr", $g_NG_pTgt, "ptr", __Nova_ColorPtr($iColor))
	Return @error ? SetError($NOVA_ERR_DLL, 0, 0) : 1
EndFunc   ;==>__Nova_ClearNow

; #FUNCTION# ====================================================================================================================
; Name...........: __Nova_End
; Description ...: Closes a frame: EndDraw, then Present with or without vsync.
; Syntax.........: __Nova_End()
; Parameters ....: 
; Return values .: Success: 1. Failure: 0 when no frame was open.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Presents even after D2DERR_RECREATE_TARGET handling; a device-lost path never throws, it rebuilds on the next frame.
; Related .......: __Nova_Begin
;                  __Nova_AttachTarget
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Nova_End()
	If Not $g_NG_InFrame Then Return 0
	$g_NG_InFrame = 0
	; EndDraw returns void : errors leave ONLY through its two out pointers.
	; Exact arity = 2 ; one extra word corrupts ESP and the process dies.
	DllCallAddress("none", __Nova_Addr($g_NG_pTgt, $NOVA_VT_ID2D1DEVICECONTEXT_ENDDRAW, "EndDraw"), _
			"ptr", $g_NG_pTgt, "ptr", DllStructGetPtr($g_NG_tHr), "ptr", DllStructGetPtr($g_NG_tTag))
	If @error Then
		$g_NOVA_LastError = "EndDraw : appel impossible"
		Return 0
	EndIf
	Local $hr = DllStructGetData($g_NG_tHr, 1)
	If $hr = $NOVA_D2DERR_RECREATE_TARGET Then
		__Nova_Log(1, "cible perdue (D2DERR_RECREATE_TARGET) : rattachement refait")
		$g_NG_NeedRecreate = 1
		__Nova_AttachTarget()
		Return 2
	EndIf
	If $hr < 0 Then
		__Nova_Log(1, "EndDraw : " & _Nova_HRText($hr))
		Return 0
	EndIf

	Local $iSync = $g_NG_VSync ? 1 : 0
	Local $a = DllCallAddress("long", __Nova_Addr($g_NG_pSwap, $NOVA_VT_IDXGISWAPCHAIN_PRESENT, "Present"), _
			"ptr", $g_NG_pSwap, "uint", $iSync, "uint", 0)
	Local $hrp = __Nova_HR($a)
	If $hrp = $NOVA_DXGI_ERROR_DEVICE_REMOVED Or $hrp = $NOVA_DXGI_ERROR_DEVICE_RESET Or _
			$hrp = -2005265596 Then ; DXGI_ERROR_DEVICE_HUNG 0x887A0006
		__Nova_Log(1, "Present : peripherique perdu (" & _Nova_HRText($hrp) & ")")
		$g_NG_NeedRecreate = 1
		Return 0
	EndIf
	If $hrp < 0 Then __Nova_Log(1, "Present : " & _Nova_HRText($hrp))
	Return 1
EndFunc   ;==>__Nova_End

; =============================================================================
; Public API : lifecycle
; =============================================================================

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_Create
; Description ...: Creates the window and the whole graphics chain; call it once before anything else.
;                  $iWarp = 1 forces CPU rendering for debugging.
; Syntax.........: _Nova_Create([$sTitle = "Nova", $iW = 960, $iH = 540, $iWarp = 0])
; Parameters ....: $sTitle - window title
;                  $iW - client width in pixels, 2 or more
;                  $iH - client height in pixels, 2 or more
;                  $iWarp - 1 = software rasteriser, 0 = hardware (default)
; Return values .: Success: 1. Failure: 0, @error and _Nova_LastError() say why.
;                  Already created: 1 with @error = $NOVA_ERR_STATE, so a second call is harmless.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Nothing may be drawn before it returns 1.
; Related .......: _Nova_Run
;                  _Nova_Destroy
; Link ..........: 
; Example .......: If Not _Nova_Create("My game", 960, 540) Then Exit MsgBox(48, "Nova", _Nova_LastError())
; ===============================================================================================================================
Func _Nova_Create($sTitle = "Nova", $iW = 960, $iH = 540, $iWarp = 0)
	If $g_NG_Init Then Return SetError($NOVA_ERR_STATE, 0, 1) ; deja cree
	If $iW < 2 Or $iH < 2 Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	$g_NG_Quit = 0
	$g_NG_Frame = 0
	$g_NG_FPS = 0
	$g_NG_FpsSmooth = 0
	$g_NG_UpdateMs = 0
	$g_NG_DrawMs = 0
	$g_NG_CamX = 0
	$g_NG_CamY = 0
	$g_NG_Wheel = 0
	If Not __Nova_CreateWindow($sTitle, $iW, $iH) Then Return 0
	If Not __Nova_GfxInit($iWarp) Then Return 0

	DllCall("kernel32.dll", "bool", "QueryPerformanceFrequency", "struct*", $g_NG_tFreq)
	$g_NG_Freq = DllStructGetData($g_NG_tFreq, 1)
	If $g_NG_Freq = 0 Then $g_NG_Freq = 10000000
	$g_NG_tStart = __Nova_QPCNow()
	$g_NG_tLast = $g_NG_tStart
	$g_NOVA_Init = 1
	$g_NG_Init = 1
	__Nova_Log(2, "Nova " & $NOVA_VERSION & " pret : " & $g_NG_W & "x" & $g_NG_H & _
			($iWarp ? " (rendu CPU WARP)" : ""))
	Return 1
EndFunc   ;==>_Nova_Create

; #FUNCTION# ====================================================================================================================
; Name...........: __Nova_Pump
; Description ...: Drains the thread message queue ENTIRELY, even when a WM_QUIT sits in it.
; Syntax.........: __Nova_Pump()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: This is the delicate point : a WM_QUIT left in the queue is picked up later
;                  by AutoIt's internal pumping (FileOpen, Sleep, ...) ; AutoIt reads it as the end
;                  of the script and quits silently, return code 0, with no exception logged
;                  by Windows. Measure : _Nova_Destroy died on the way depending on how many log
;                  lines were written after it, which sent us hunting for a COM crash.
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Nova_Pump()
	Local $iQuit = 0
	While 1
		; "Or" does not short-circuit in AutoIt : $a[0] would be mis-indexed on a
		; failed DllCall (returns 0, not an array) and kill the process.
		Local $a = DllCall("user32.dll", "bool", "PeekMessageW", "struct*", $g_NG_tMsg, _
				"hwnd", 0, "uint", 0, "uint", 0, "uint", $NOVA_PM_REMOVE)
		If @error Then ExitLoop
		If Not $a[0] Then ExitLoop
		If DllStructGetData($g_NG_tMsg, 2) = $NOVA_WM_QUIT Then
			$iQuit = 1
			ContinueLoop ; WM_QUIT n'a pas de fenetre a dispatcher
		EndIf
		DllCall("user32.dll", "bool", "TranslateMessage", "struct*", $g_NG_tMsg)
		DllCall("user32.dll", "lresult", "DispatchMessageW", "struct*", $g_NG_tMsg)
	WEnd
	If $iQuit Then $g_NG_Quit = 1
	Return $iQuit
EndFunc   ;==>__Nova_Pump

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_Run
; Description ...: Runs the game loop until the window closes: logic at a fixed rate, one draw per frame.
;                  $sUpdate is called with the elapsed seconds as many times as needed, $sDraw once per frame.
; Syntax.........: _Nova_Run([$sUpdate = "", $sDraw = "", $iUpdateHz = 60])
; Parameters ....: $sUpdate - name of the logic function, may be empty
;                  $sDraw - name of the draw function, may be empty
;                  $iUpdateHz - logic rate in hertz, 60 by default
; Return values .: None. Returns when the window is gone.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Blocking: the script resumes after this call, which is where _Nova_Destroy() belongs.
; Related .......: _Nova_Create
;                  _Nova_Quit
;                  _Nova_Destroy
; Link ..........: 
; Example .......: _Nova_Run("Update", "Draw")
; ===============================================================================================================================
Func _Nova_Run($sUpdate = "", $sDraw = "", $iUpdateHz = 60)
	If Not $g_NG_Init Then Return SetError($NOVA_ERR_INIT, 0, 0)
	$g_NG_sDraw = $sDraw ; _Nova_Capture replays this scene on the CPU target
	; restart from now : between _Nova_Create (or a _Nova_Capture) and here the
	; script does as it pleases, and that idle time is not a frame.
	$g_NG_tLast = __Nova_QPCNow()
	Local $fStep = 1.0 / ($iUpdateHz > 0 ? $iUpdateHz : 60)
	Local $fAcc = 0, $fNow, $fFrame, $t0, $t1
	__Nova_PollKeyStates()
	While Not $g_NG_Quit
		; --- messages ---
		__Nova_Pump()
		If $g_NG_Quit Then ExitLoop

		; --- temps ---
		$fNow = __Nova_QPCNow()
		$fFrame = ($fNow - $g_NG_tLast) / $g_NG_Freq
		$g_NG_tLast = $fNow
		If $fFrame < 0 Then $fFrame = 0
		If $fFrame > 0.25 Then $fFrame = 0.25 ; evite l'embolle apres une pause
		$fAcc += $fFrame
		$g_NG_DT = $fFrame

		; --- resize and device loss ---
		If $g_NG_NeedResize Then __Nova_DoResize()
		If $g_NG_NeedRecreate Then
			$g_NG_NeedRecreate = 0
			__Nova_DetachTarget()
			__Nova_AttachTarget()
		EndIf

		; --- logique, a pas fixe ---
		$t0 = __Nova_QPCNow()
		Local $iSteps = 0
		While $fAcc >= $fStep And $iSteps < 6
			If $sUpdate <> "" Then Call($sUpdate, $fStep)
			$fAcc -= $fStep
			$iSteps += 1
			If $g_NG_Quit Then ExitLoop
		WEnd
		$t1 = __Nova_QPCNow()
		$g_NG_UpdateMs = ($t1 - $t0) / $g_NG_Freq * 1000.0
		If $g_NG_Quit Then ExitLoop

		; --- rendu ---
		__Nova_Begin($g_NG_DefaultColor)
		$t0 = __Nova_QPCNow()
		If $sDraw <> "" Then Call($sDraw)
		$t1 = __Nova_QPCNow()
		$g_NG_DrawMs = ($t1 - $t0) / $g_NG_Freq * 1000.0
		__Nova_End()

		; --- statistics and input ---
		$g_NG_Frame += 1
		; moving average : the first frame seeds it, otherwise a slow
		; start (first buffer present) skews the displayed FPS for good
		If $g_NG_FpsSmooth = 0 Then
			$g_NG_FpsSmooth = $fFrame
		Else
			$g_NG_FpsSmooth = $g_NG_FpsSmooth * 0.8 + $fFrame * 0.2
		EndIf
		$g_NG_FPS = $g_NG_FpsSmooth > 0 ? 1.0 / $g_NG_FpsSmooth : 0
		__Nova_PollKeyStates()
		$g_NG_Wheel = 0
	WEnd
	; final drain : the loop can end on a _Nova_Quit called by
	; the draw(), that is after the last pump
	__Nova_Pump()
	Return $g_NG_Frame
EndFunc   ;==>_Nova_Run

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_Quit
; Description ...: Asks the loop to stop; control returns to the script right after _Nova_Run.
; Syntax.........: _Nova_Quit()
; Parameters ....: 
; Return values .: Always 1.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Idempotent on purpose: a second PostQuitMessage would leave a WM_QUIT queued after the loop and kill the script later.
; Related .......: _Nova_Run
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_Quit()
	If $g_NG_Quit Then Return 1
	$g_NG_Quit = 1
	DllCall("user32.dll", "none", "PostQuitMessage", "int", 0)
	Return 1
EndFunc   ;==>_Nova_Quit

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_Destroy
; Description ...: Releases everything, newest object first; safe to call twice.
; Syntax.........: _Nova_Destroy()
; Parameters ....: 
; Return values .: None.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Sound, tile maps and particles go before the device, and one last message pump swallows a WM_QUIT posted outside the loop.
; Related .......: _Nova_Run
;                  __Nova_ReleaseAllTracked
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_Destroy()
	__NGm_Destroy() ; sons MCI, cartes, particules : avant de lacher le device
	__Nova_Pump() ; un WM_QUIT poste hors de la boucle ne doit pas lui survivre
	If $g_NG_InFrame Then __Nova_End()
	__Nova_CapFree()
	__Nova_FreeBrushes()
	__Nova_FreeFormats()
	__Nova_FreeImages()
	If $g_NG_pSwap Then __Nova_Release($g_NG_pSwap)
	$g_NG_pSwap = 0
	__Nova_DetachTarget()
	If $g_NG_pCtx Then __Nova_Release($g_NG_pCtx)
	If $g_NG_pD2DDev Then __Nova_Release($g_NG_pD2DDev)
	If $g_NG_pD2DFac Then __Nova_Release($g_NG_pD2DFac)
	If $g_NG_pDW Then __Nova_Release($g_NG_pDW)
	If $g_NG_pWic Then __Nova_Release($g_NG_pWic)
	If $g_NG_pFactory2 Then __Nova_Release($g_NG_pFactory2)
	If $g_NG_pAdapter Then __Nova_Release($g_NG_pAdapter)
	If $g_NG_pDxgiDev Then __Nova_Release($g_NG_pDxgiDev)
	If $g_NG_pD3DCtx Then __Nova_Release($g_NG_pD3DCtx)
	If $g_NG_pD3D Then __Nova_Release($g_NG_pD3D)
	$g_NG_pCtx = 0
	$g_NG_pTgt = 0
	$g_NG_BrushOwner = 0
	$g_NG_pD2DDev = 0
	$g_NG_pD2DFac = 0
	$g_NG_pDW = 0
	$g_NG_pWic = 0
	$g_NG_pFactory2 = 0
	$g_NG_pAdapter = 0
	$g_NG_pDxgiDev = 0
	$g_NG_pD3DCtx = 0
	$g_NG_pD3D = 0
	If $g_NG_hWnd Then DllCall("user32.dll", "bool", "DestroyWindow", "hwnd", $g_NG_hWnd)
	$g_NG_hWnd = 0
	; DestroyWindow goes through WM_DESTROY, which posts a WM_QUIT nobody would
	; pump anymore : at that instant it would end the script silently, right inside
	; _Nova_Destroy or just after. We pull it out of the queue here.
	__Nova_Pump()
	If $g_NG_hCb Then DllCallbackFree($g_NG_hCb)
	$g_NG_hCb = 0
	; the class is unregistered with its WndProc : leaving it registered points at a
	; freed thunk and the engine could not restart inside this process.
	If $g_NG_hInst Then
		Local $tCls = DllStructCreate("wchar[32]")
		DllStructSetData($tCls, 1, $g_NG_sClass)
		DllCall("user32.dll", "bool", "UnregisterClassW", "struct*", $tCls, "ptr", $g_NG_hInst)
	EndIf
	$g_NG_W = 0
	$g_NG_H = 0
	_Nova_FreeLibs()
	$g_NG_Init = 0
	$g_NOVA_Init = 0
	__Nova_Log(2, "moteur detruit")
	Return 1
EndFunc   ;==>_Nova_Destroy

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_IsRunning
; Description ...: True while the window exists and _Nova_Quit() was not called.
; Syntax.........: _Nova_IsRunning()
; Parameters ....: 
; Return values .: 1 or 0.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_IsRunning()
	Return $g_NG_Init And Not $g_NG_Quit
EndFunc   ;==>_Nova_IsRunning

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_HWnd
; Description ...: Window handle, for user32 calls the engine does not wrap.
; Syntax.........: _Nova_HWnd()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_Create
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_HWnd()
	Return $g_NG_hWnd
EndFunc   ;==>_Nova_HWnd

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_Title
; Description ...: Changes the window title.
; Syntax.........: _Nova_Title($sTitle)
; Parameters ....: $sTitle - new text
; Return values .: Success: 1. Failure: 0 and @error = $NOVA_ERR_INIT.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_Title($sTitle)
	If $g_NG_hWnd = 0 Then Return SetError($NOVA_ERR_INIT, 0, 0)
	DllCall("user32.dll", "bool", "SetWindowTextW", "hwnd", $g_NG_hWnd, "wstr", $sTitle)
	Return 1
EndFunc   ;==>_Nova_Title

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_Width
; Description ...: Client width in pixels, current size after any resize.
; Syntax.........: _Nova_Width()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_Height
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_Width()
	Return $g_NG_W
EndFunc   ;==>_Nova_Width

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_Height
; Description ...: Client height in pixels.
; Syntax.........: _Nova_Height()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_Width
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_Height()
	Return $g_NG_H
EndFunc   ;==>_Nova_Height

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_FPS
; Description ...: Smoothed frames per second.
; Syntax.........: _Nova_FPS()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Averaged over the last second, so it cannot be used to time a single frame.
; Related .......: _Nova_FrameMs
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_FPS()
	Return $g_NG_FPS
EndFunc   ;==>_Nova_FPS

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_FrameMs
; Description ...: Average frame duration in milliseconds - where the 16.66 ms budget actually goes.
; Syntax.........: _Nova_FrameMs()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: use it to see where the budget goes (16.66 ms at 60 Hz with vsync).
; Related .......: _Nova_FPS
;                  _Nova_UpdateMs
;                  _Nova_DrawMs
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_FrameMs()
	Return $g_NG_FpsSmooth * 1000.0
EndFunc   ;==>_Nova_FrameMs

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_DT
; Description ...: Delta time of the last logic step, in seconds - the same value handed to Update().
; Syntax.........: _Nova_DT()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_Run
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_DT()
	Return $g_NG_DT
EndFunc   ;==>_Nova_DT

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_Time
; Description ...: Seconds since the loop started, from the performance counter.
; Syntax.........: _Nova_Time()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: __Nova_QPCNow
;                  _Nova_AnimFrame
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_Time()
	Return (__Nova_QPCNow() - $g_NG_tStart) / $g_NG_Freq
EndFunc   ;==>_Nova_Time

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_FrameCount
; Description ...: Frames drawn since the loop started.
; Syntax.........: _Nova_FrameCount()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_FrameCount()
	Return $g_NG_Frame
EndFunc   ;==>_Nova_FrameCount

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_UpdateMs
; Description ...: Milliseconds the logic functions took on the last frame.
; Syntax.........: _Nova_UpdateMs()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_DrawMs
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_UpdateMs()
	Return $g_NG_UpdateMs
EndFunc   ;==>_Nova_UpdateMs

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_DrawMs
; Description ...: Milliseconds the draw function took on the last frame.
; Syntax.........: _Nova_DrawMs()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_UpdateMs
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_DrawMs()
	Return $g_NG_DrawMs
EndFunc   ;==>_Nova_DrawMs

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_SetVSync
; Description ...: Turns vsync on or off and returns the new state.
; Syntax.........: _Nova_SetVSync($iOn)
; Parameters ....: $iOn - 1 = present waits for the refresh, 0 = present immediately
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Off, the loop spins as fast as the GPU allows; measure FPS before shipping that way.
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_SetVSync($iOn)
	$g_NG_VSync = $iOn ? 1 : 0
	Return $g_NG_VSync
EndFunc   ;==>_Nova_SetVSync

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_ClearColor
; Description ...: Background colour: fills the target at once when drawing, and starts every later frame.
; Syntax.........: _Nova_ClearColor($iColor)
; Parameters ....: $iColor - 0xAARRGGBB
; Return values .: Always 1.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Without the immediate clear, the first capture would show the engine default instead of the scene.
; Related .......: _Nova_Capture
;                  __Nova_ClearNow
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_ClearColor($iColor)
	$g_NG_DefaultColor = $iColor
	If $g_NG_InFrame Then __Nova_ClearNow($iColor)
	Return 1
EndFunc   ;==>_Nova_ClearColor

; =============================================================================
; API publique : dessin
; =============================================================================

; #FUNCTION# ====================================================================================================================
; Name...........: __Nova_ColorPtr
; Description ...: Writes a colour into the shared struct and returns its address for a by-reference COM call.
; Syntax.........: __Nova_ColorPtr($iColor)
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Direct2D takes D2D_COLOR_F by address; the struct is shared, so the value is overwritten by the next call.
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Nova_ColorPtr($iColor)
	__Nova_ColorToStruct($g_NG_tColor, $iColor)
	Return DllStructGetPtr($g_NG_tColor)
EndFunc   ;==>__Nova_ColorPtr

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_FillRect
; Description ...: Fills a rectangle in world space.
; Syntax.........: _Nova_FillRect($x, $y, $w, $h [, $iColor = 0])
; Parameters ....: $x - left edge, pixels
;                  $y - top edge, pixels
;                  $w - width, pixels
;                  $h - height, pixels
;                  $iColor - 0xAARRGGBB
; Return values .: Success: 1. Failure: 0 and @error = $NOVA_ERR_STATE outside the draw phase, or $NOVA_ERR_HR.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_DrawRect
;                  _Nova_RectUI
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_FillRect($x, $y, $w, $h, $iColor = 0)
	If Not $g_NG_InFrame Then Return SetError($NOVA_ERR_STATE, 0, 0)
	Local $pB = __Nova_Brush($iColor)
	If $pB = 0 Then Return 0
	DllStructSetData($g_NG_tRect, 1, $x)
	DllStructSetData($g_NG_tRect, 2, $y)
	DllStructSetData($g_NG_tRect, 3, $x + $w)
	DllStructSetData($g_NG_tRect, 4, $y + $h)
	DllCallAddress("none", __Nova_Addr($g_NG_pTgt, $NOVA_VT_ID2D1DEVICECONTEXT_FILLRECTANGLE, "FillRectangle"), _
			"ptr", $g_NG_pTgt, "ptr", DllStructGetPtr($g_NG_tRect), "ptr", $pB)
	Return @error ? SetError($NOVA_ERR_DLL, 0, 0) : 1
EndFunc   ;==>_Nova_FillRect

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_DrawRect
; Description ...: Outlines a rectangle in world space.
; Syntax.........: _Nova_DrawRect($x, $y, $w, $h [, $iColor = 0, $fThick = 1.0])
; Parameters ....: $x - left edge, pixels
;                  $y - top edge, pixels
;                  $w - width, pixels
;                  $h - height, pixels
;                  $iColor - 0xAARRGGBB
;                  $fThick - stroke width, pixels
; Return values .: Success: 1. Failure: 0 and @error = $NOVA_ERR_STATE outside the draw phase.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_DrawRect($x, $y, $w, $h, $iColor = 0, $fThick = 1.0)
	If Not $g_NG_InFrame Then Return SetError($NOVA_ERR_STATE, 0, 0)
	Local $pB = __Nova_Brush($iColor)
	If $pB = 0 Then Return 0
	DllStructSetData($g_NG_tRect, 1, $x)
	DllStructSetData($g_NG_tRect, 2, $y)
	DllStructSetData($g_NG_tRect, 3, $x + $w)
	DllStructSetData($g_NG_tRect, 4, $y + $h)
	; DrawRectangle(rect*, brush, strokeWidth, strokeStyle*) = 4 parametres
	DllCallAddress("none", __Nova_Addr($g_NG_pTgt, $NOVA_VT_ID2D1DEVICECONTEXT_DRAWRECTANGLE, "DrawRectangle"), _
			"ptr", $g_NG_pTgt, "ptr", DllStructGetPtr($g_NG_tRect), "ptr", $pB, _
			"float", $fThick, "ptr", 0)
	Return @error ? SetError($NOVA_ERR_DLL, 0, 0) : 1
EndFunc   ;==>_Nova_DrawRect

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_FillCircle
; Description ...: Fills a circle from its centre.
; Syntax.........: _Nova_FillCircle($x, $y, $r [, $iColor = 0])
; Parameters ....: $x - centre x, pixels
;                  $y - centre y, pixels
;                  $r - radius, pixels
;                  $iColor - 0xAARRGGBB
; Return values .: Success: 1. Failure: 0 and @error = $NOVA_ERR_STATE outside the draw phase.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_DrawEllipse
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_FillCircle($x, $y, $r, $iColor = 0)
	If Not $g_NG_InFrame Then Return SetError($NOVA_ERR_STATE, 0, 0)
	Local $pB = __Nova_Brush($iColor)
	If $pB = 0 Then Return 0
	; D2D1_ELLIPSE is PASSED BY ADDRESS in the real ABI of ID2D1RenderTarget, like
	; D2D1_RECT_F. Measure _probe41 : the four floats handed over crash the
	; process (139, no trace in the Windows log), the same scene rendered by
	; address gives 11380 pixels for a disc of radius 60 (expected area 11310).
	; The headers do not settle it -- the mingw mirror says "const *", the
	; Microsoft documentation says "by value" ; only rendering is a judge.
	DllStructSetData($g_NG_tEllipse, 1, $x)
	DllStructSetData($g_NG_tEllipse, 2, $y)
	DllStructSetData($g_NG_tEllipse, 3, $r)
	DllStructSetData($g_NG_tEllipse, 4, $r)
	DllCallAddress("none", __Nova_Addr($g_NG_pTgt, $NOVA_VT_ID2D1DEVICECONTEXT_FILLELLIPSE, "FillEllipse"), _
			"ptr", $g_NG_pTgt, "ptr", DllStructGetPtr($g_NG_tEllipse), "ptr", $pB)
	Return @error ? SetError($NOVA_ERR_DLL, 0, 0) : 1
EndFunc   ;==>_Nova_FillCircle

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_DrawEllipse
; Description ...: Outlines an ellipse with separate horizontal and vertical radii.
; Syntax.........: _Nova_DrawEllipse($x, $y, $rx, $ry [, $iColor = 0, $fThick = 1.0])
; Parameters ....: $x - centre x, pixels
;                  $y - centre y, pixels
;                  $rx - horizontal radius, pixels
;                  $ry - vertical radius, pixels
;                  $iColor - 0xAARRGGBB
;                  $fThick - stroke width, pixels
; Return values .: Success: 1. Failure: 0 and @error = $NOVA_ERR_STATE outside the draw phase.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_DrawEllipse($x, $y, $rx, $ry, $iColor = 0, $fThick = 1.0)
	If Not $g_NG_InFrame Then Return SetError($NOVA_ERR_STATE, 0, 0)
	Local $pB = __Nova_Brush($iColor)
	If $pB = 0 Then Return 0
	; same ABI as FillEllipse : ellipse by address (measure _probe41, mode 5 :
	; 3 pixel outline = 1316 pixels, expected perimeter ~1130 plus antialiasing)
	DllStructSetData($g_NG_tEllipse, 1, $x)
	DllStructSetData($g_NG_tEllipse, 2, $y)
	DllStructSetData($g_NG_tEllipse, 3, $rx)
	DllStructSetData($g_NG_tEllipse, 4, $ry)
	DllCallAddress("none", __Nova_Addr($g_NG_pTgt, $NOVA_VT_ID2D1DEVICECONTEXT_DRAWELLIPSE, "DrawEllipse"), _
			"ptr", $g_NG_pTgt, "ptr", DllStructGetPtr($g_NG_tEllipse), _
			"ptr", $pB, "float", $fThick, "ptr", 0)
	Return @error ? SetError($NOVA_ERR_DLL, 0, 0) : 1
EndFunc   ;==>_Nova_DrawEllipse

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_DrawLine
; Description ...: Draws a segment between two points.
; Syntax.........: _Nova_DrawLine($x1, $y1, $x2, $y2 [, $iColor = 0, $fThick = 1.0])
; Parameters ....: $x1 - start x
;                  $y1 - start y
;                  $x2 - end x
;                  $y2 - end y
;                  $iColor - 0xAARRGGBB
;                  $fThick - stroke width, pixels
; Return values .: Success: 1. Failure: 0 and @error = $NOVA_ERR_STATE outside the draw phase.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Painted as a rotated FillRectangle, not as ID2D1DeviceContext::DrawLine.
;                  DrawLine takes its two endpoints as D2D1_POINT_2F structs BY VALUE :
;                  x86 pushes the eight bytes and the call works, x64 wants each struct
;                  in one XMM register and AutoIt does not deliver it there. Measured on
;                  this machine with the two 4 float form (process faults at exit,
;                  0xC0000409) and with each point packed into one double (nothing is
;                  painted). Only by address calls are identical on both bitnesses, so the
;                  segment becomes the rectangle len x thickness, centred on the midpoint
;                  and turned by the segment angle : pixel for pixel the same box as the
;                  aliased DrawLine for an horizontal or vertical segment.
; Related .......: __Nova_SpriteTransformPush
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_DrawLine($x1, $y1, $x2, $y2, $iColor = 0, $fThick = 1.0)
	If Not $g_NG_InFrame Then Return SetError($NOVA_ERR_STATE, 0, 0)
	Local $pB = __Nova_Brush($iColor)
	If $pB = 0 Then Return 0
	Local $fDx = $x2 - $x1, $fDy = $y2 - $y1
	Local $fLen = Sqrt($fDx * $fDx + $fDy * $fDy)
	If $fLen <= 0 Then Return 1
	Local $fTh = $fThick > 0 ? $fThick : 1.0
	; the box lies along the horizontal through the midpoint, then turns around it ;
	; a rectangle is unchanged by a half turn, so ATan of the slope is enough
	Local $fX = ($x1 + $x2) / 2.0 - $fLen / 2.0
	Local $fY = ($y1 + $y2) / 2.0 - $fTh / 2.0
	Local $fAngle = $fDx = 0 ? 90.0 : ATan($fDy / $fDx) * 180.0 / ACos(-1)
	DllStructSetData($g_NG_tRect, 1, $fX)
	DllStructSetData($g_NG_tRect, 2, $fY)
	DllStructSetData($g_NG_tRect, 3, $fX + $fLen)
	DllStructSetData($g_NG_tRect, 4, $fY + $fTh)
	Local $bTurn = $fAngle <> 0
	If $bTurn And Not __Nova_SpriteTransformPush($fX, $fY, $fLen, $fTh, 0, 0, $fAngle) Then _
			Return SetError($NOVA_ERR_DLL, 0, 0)
	DllCallAddress("none", __Nova_Addr($g_NG_pTgt, $NOVA_VT_ID2D1DEVICECONTEXT_FILLRECTANGLE, "FillRectangle"), _
			"ptr", $g_NG_pTgt, "ptr", DllStructGetPtr($g_NG_tRect), "ptr", $pB)
	Local $iErr = @error
	If $bTurn Then __Nova_SpriteTransformPop()
	Return $iErr ? SetError($NOVA_ERR_DLL, 0, 0) : 1
EndFunc   ;==>_Nova_DrawLine

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_Text
; Description ...: Draws text in world space, so the camera moves it; $x/$y is the top-left of a box $iW wide.
; Syntax.........: _Nova_Text($sTexte, $x, $y [, $iColor = 0xFFFFFFFF, $fSize = 16.0, $sFont = "Segoe UI", $iWeight = $NOVA_DWRITE_WEIGHT_NORMAL, $iAlign = $NOVA_DWRITE_TEXTALIGN_LEADING, $iW = 4000])
; Parameters ....: $sTexte - text, @LF starts a new line
;                  $x - box left edge, pixels
;                  $y - box top edge, pixels
;                  $iColor - 0xAARRGGBB
;                  $fSize - em size
;                  $sFont - family name
;                  $iWeight - $NOVA_DWRITE_WEIGHT_*
;                  $iAlign - 0 leading, 1 trailing, 2 centre, inside the box
;                  $iW - box width, pixels
; Return values .: Success: 1. Failure: 0 and @error = $NOVA_ERR_STATE outside the draw phase.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: The box height is computed from the line count: a fixed height makes DirectWrite cut the bottom of the block.
; Related .......: _Nova_TextUI
;                  __Nova_Format
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_Text($sTexte, $x, $y, $iColor = 0xFFFFFFFF, $fSize = 16.0, $sFont = "Segoe UI", _
		$iWeight = $NOVA_DWRITE_WEIGHT_NORMAL, $iAlign = $NOVA_DWRITE_TEXTALIGN_LEADING, $iW = 4000)
	If Not $g_NG_InFrame Then Return SetError($NOVA_ERR_STATE, 0, 0)
	If $sTexte = "" Then Return 1
	Local $pFmt = __Nova_Format($sFont, $fSize, $iWeight, $iAlign)
	If $pFmt = 0 Then Return 0
	Local $pB = __Nova_Brush($iColor)
	If $pB = 0 Then Return 0
	Local $fX = $x
	Select
		Case $iAlign = $NOVA_DWRITE_TEXTALIGN_CENTER
			$fX = $x - $iW / 2.0
		Case $iAlign = $NOVA_DWRITE_TEXTALIGN_TRAILING
			$fX = $x - $iW
	EndSelect
	Local $iLignes = 1 + StringLen($sTexte) - StringLen(StringReplace($sTexte, @LF, ""))
	DllStructSetData($g_NG_tRect2, 1, $fX)
	DllStructSetData($g_NG_tRect2, 2, $y)
	DllStructSetData($g_NG_tRect2, 3, $fX + $iW)
	DllStructSetData($g_NG_tRect2, 4, $y + $fSize * 1.6 * $iLignes)
	; DrawText(text, length, format*, rect*, brush, options, measuringMode) = 7
	Local $iLen = StringLen($sTexte)
	DllCallAddress("none", __Nova_Addr($g_NG_pTgt, $NOVA_VT_ID2D1DEVICECONTEXT_DRAWTEXT, "DrawText"), _
			"ptr", $g_NG_pTgt, "wstr", $sTexte, "uint", $iLen, "ptr", $pFmt, _
			"ptr", DllStructGetPtr($g_NG_tRect2), "ptr", $pB, _
			"uint", $NOVA_D2D1_DRAW_TEXT_OPTIONS_NONE, "int", 0)
	Return @error ? SetError($NOVA_ERR_DLL, 0, 0) : 1
EndFunc   ;==>_Nova_Text

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_TextUI
; Description ...: Draws text in screen space: the camera is held off for the call.
; Syntax.........: _Nova_TextUI($sTexte, $x, $y [, $iColor = 0xFFFFFFFF, $fSize = 16.0, $sFont = "Segoe UI", $iWeight = $NOVA_DWRITE_WEIGHT_NORMAL, $iAlign = $NOVA_DWRITE_TEXTALIGN_LEADING, $iW = 4000])
; Parameters ....: $sTexte - text, @LF starts a new line
;                  $x - screen x, pixels
;                  $y - screen y, pixels
;                  $iColor - 0xAARRGGBB
;                  $fSize - em size
;                  $sFont - family name
;                  $iWeight - $NOVA_DWRITE_WEIGHT_*
;                  $iAlign - 0 leading, 1 trailing, 2 centre
;                  $iW - box width, pixels
; Return values .: Success: 1. Failure: 0 and @error = $NOVA_ERR_STATE outside the draw phase.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_Text
;                  _Nova_RectUI
; Link ..........: 
; Example .......: _Nova_TextUI("FPS " & Int(_Nova_FPS()), 8, 8)
; ===============================================================================================================================
Func _Nova_TextUI($sTexte, $x, $y, $iColor = 0xFFFFFFFF, $fSize = 16.0, $sFont = "Segoe UI", _
		$iWeight = $NOVA_DWRITE_WEIGHT_NORMAL, $iAlign = $NOVA_DWRITE_TEXTALIGN_LEADING, $iW = 4000)
	If Not $g_NG_InFrame Then Return SetError($NOVA_ERR_STATE, 0, 0)
	Local $cx = $g_NG_CamX, $cy = $g_NG_CamY
	$g_NG_CamX = 0
	$g_NG_CamY = 0
	__Nova_ApplyCamera()
	Local $r = _Nova_Text($sTexte, $x, $y, $iColor, $fSize, $sFont, $iWeight, $iAlign, $iW)
	$g_NG_CamX = $cx
	$g_NG_CamY = $cy
	__Nova_ApplyCamera()
	Return $r
EndFunc   ;==>_Nova_TextUI

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_RectUI
; Description ...: Fills a screen-space rectangle, ignoring the camera.
; Syntax.........: _Nova_RectUI($x, $y, $w, $h [, $iColor = 0])
; Parameters ....: $x - screen x
;                  $y - screen y
;                  $w - width, pixels
;                  $h - height, pixels
;                  $iColor - 0xAARRGGBB
; Return values .: Success: 1. Failure: 0 and @error = $NOVA_ERR_STATE outside the draw phase.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_TextUI
;                  _Nova_FillRect
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_RectUI($x, $y, $w, $h, $iColor = 0)
	If Not $g_NG_InFrame Then Return SetError($NOVA_ERR_STATE, 0, 0)
	Local $cx = $g_NG_CamX, $cy = $g_NG_CamY
	$g_NG_CamX = 0
	$g_NG_CamY = 0
	__Nova_ApplyCamera()
	Local $r = _Nova_FillRect($x, $y, $w, $h, $iColor)
	$g_NG_CamX = $cx
	$g_NG_CamY = $cy
	__Nova_ApplyCamera()
	Return $r
EndFunc   ;==>_Nova_RectUI

; =============================================================================
; API publique : camera
; =============================================================================
; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_Camera
; Description ...: Moves the world camera; drawing afterwards is offset by it.
; Syntax.........: _Nova_Camera($x, $y)
; Parameters ....: $x - world x at the left edge of the screen
;                  $y - world y at the top edge
; Return values .: Always 1.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_CameraX
;                  _Nova_CameraY
;                  _Nova_CameraFollow
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_Camera($x, $y)
	$g_NG_CamX = $x
	$g_NG_CamY = $y
	If $g_NG_InFrame Then __Nova_ApplyCamera()
	Return 1
EndFunc   ;==>_Nova_Camera

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_CameraX
; Description ...: Current camera x.
; Syntax.........: _Nova_CameraX()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_CameraY
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_CameraX()
	Return $g_NG_CamX
EndFunc   ;==>_Nova_CameraX

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_CameraY
; Description ...: Current camera y.
; Syntax.........: _Nova_CameraY()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_CameraX
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_CameraY()
	Return $g_NG_CamY
EndFunc   ;==>_Nova_CameraY

; =============================================================================
; API publique : entrees
; =============================================================================
; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_Key
; Description ...: Is a key held right now.
; Syntax.........: _Nova_Key($iVk)
; Parameters ....: $iVk - virtual key code, $NOVA_VK_*
; Return values .: 1 or 0. Failure: 0 and @error = $NOVA_ERR_PARAM outside 0..255.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_KeyHit
;                  _Nova_KeyUp
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_Key($iVk)
	If $iVk < 0 Or $iVk > 255 Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	Return $g_NG_KeyNow[$iVk]
EndFunc   ;==>_Nova_Key

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_KeyHit
; Description ...: Was a key pressed this step - true once per press, not while held.
; Syntax.........: _Nova_KeyHit($iVk)
; Parameters ....: $iVk - virtual key code
; Return values .: 1 or 0.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_Key
;                  __Nova_PollKeyStates
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_KeyHit($iVk)
	If $iVk < 0 Or $iVk > 255 Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	Return ($g_NG_KeyNow[$iVk] And Not $g_NG_KeyPrev[$iVk]) ? 1 : 0
EndFunc   ;==>_Nova_KeyHit

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_KeyUp
; Description ...: Was a key released this step.
; Syntax.........: _Nova_KeyUp($iVk)
; Parameters ....: $iVk - virtual key code
; Return values .: 1 or 0.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_Key
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_KeyUp($iVk)
	If $iVk < 0 Or $iVk > 255 Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	Return (Not $g_NG_KeyNow[$iVk] And $g_NG_KeyPrev[$iVk]) ? 1 : 0
EndFunc   ;==>_Nova_KeyUp

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_KeyInject
; Description ...: Writes a key state as if the keyboard had produced it.
; Syntax.........: _Nova_KeyInject($iVk, $iEnfonce)
; Parameters ....: $iVk - virtual key code
;                  $iEnfonce - 1 pressed, 0 released
; Return values .: Success: 1. Failure: 0 and @error = $NOVA_ERR_PARAM.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: For tests that must reproduce one image without a hand on the keyboard, and for replays. The next real pump overwrites it: a steering tool, not a bypass.
; Related .......: _Nova_InputScript
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_KeyInject($iVk, $iEnfonce)
	If $iVk < 0 Or $iVk > 255 Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	$g_NG_KeyNow[$iVk] = $iEnfonce ? 1 : 0
	Return 1
EndFunc   ;==>_Nova_KeyInject

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_InputScript
; Description ...: Switches the keyboard to script-only: real keys stop refreshing the states.
; Syntax.........: _Nova_InputScript($bOn)
; Parameters ....: $bOn - 1 = only _Nova_KeyInject counts, 0 = the player is back
; Return values .: The new state, 0 or 1.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: With 1 only the states written by _Nova_KeyInject count. Back to 0 gives control to the player.
; Related .......: _Nova_KeyInject
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_InputScript($bOn)
	$g_NG_InputScripted = $bOn ? 1 : 0
	Return $g_NG_InputScripted
EndFunc   ;==>_Nova_InputScript

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_MouseX
; Description ...: Pointer x inside the window, pixels.
; Syntax.........: _Nova_MouseX()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_MouseY
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_MouseX()
	Return $g_NG_MouseX
EndFunc   ;==>_Nova_MouseX

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_MouseY
; Description ...: Pointer y inside the window, pixels.
; Syntax.........: _Nova_MouseY()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_MouseX
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_MouseY()
	Return $g_NG_MouseY
EndFunc   ;==>_Nova_MouseY

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_MouseDown
; Description ...: Is a mouse button held.
; Syntax.........: _Nova_MouseDown([$iBtn = 1])
; Parameters ....: $iBtn - 1 left, 2 right, 3 middle
; Return values .: 1 or 0. Failure: 0 and @error = $NOVA_ERR_PARAM.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Comes from window messages, so it only changes while the pointer is inside our window.
; Related .......: _Nova_MouseHit
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_MouseDown($iBtn = 1)
	If $iBtn < 1 Or $iBtn > 3 Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	Return $g_NG_MBNow[$iBtn - 1]
EndFunc   ;==>_Nova_MouseDown

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_MouseHit
; Description ...: Was a mouse button pressed this step.
; Syntax.........: _Nova_MouseHit([$iBtn = 1])
; Parameters ....: $iBtn - 1 left, 2 right, 3 middle
; Return values .: 1 or 0.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_MouseDown
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_MouseHit($iBtn = 1)
	If $iBtn < 1 Or $iBtn > 3 Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	Return ($g_NG_MBNow[$iBtn - 1] And Not $g_NG_MBPrev[$iBtn - 1]) ? 1 : 0
EndFunc   ;==>_Nova_MouseHit

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_WheelDelta
; Description ...: Wheel notches since the last step; negative scrolls away from the user.
; Syntax.........: _Nova_WheelDelta()
; Parameters ....: 
; Return values .: Signed count, 0 when nothing happened.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: The word comes back unsigned: __Nova_S16 turns 0xFFFF into -1.
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_WheelDelta()
	Return $g_NG_Wheel
EndFunc   ;==>_Nova_WheelDelta

; =============================================================================
; API publique : images
; =============================================================================

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_LoadImage
; Description ...: Decodes PNG/JPG/BMP/TIF/GIF into a bitmap handle; anything WIC can read works.
; Syntax.........: _Nova_LoadImage($sPath)
; Parameters ....: $sPath - file path
; Return values .: Success: handle from 1 up. Failure: 0 and @error = $NOVA_ERR_IO or $NOVA_ERR_HR.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: WIC is told to produce 32bppPBGRA, premultiplied alpha: translucent edges blend without a halo.
; Related .......: _Nova_Image
;                  _Nova_ImageFree
;                  _Nova_ImageCount
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_LoadImage($sPath)
	If Not $g_NG_Init Then Return SetError($NOVA_ERR_INIT, 0, 0)
	If Not FileExists($sPath) Then
		$g_NOVA_LastError = "_Nova_LoadImage : fichier introuvable : " & $sPath
		Return SetError($NOVA_ERR_NOTFOUND, 0, 0)
	EndIf
	If $g_NG_ImgN >= UBound($g_NG_Img) Then
		Local $n = UBound($g_NG_Img) + 64
		ReDim $g_NG_Img[$n]
		ReDim $g_NG_ImgW[$n]
		ReDim $g_NG_ImgH[$n]
		ReDim $g_NG_ImgPath[$n]
		ReDim $g_NG_ImgCpu[$n]
	EndIf

	; decodage
	Local $a = DllCallAddress("long", __Nova_Addr($g_NG_pWic, _
			$NOVA_VT_IWICIMAGINGFACTORY_CREATEDECODERFROMFILENAME, "CreateDecoderFromFilename"), _
			"ptr", $g_NG_pWic, "wstr", $sPath, "ptr", 0, "dword", $NOVA_WIC_ACCESS_READ, _
			"int", $NOVA_WIC_METADATA_ONLOAD, "struct*", $g_NG_tOut)
	If __Nova_HR($a) < 0 Or DllStructGetData($g_NG_tOut, 1) = 0 Then _
			Return __Nova_Fail("CreateDecoderFromFilename(" & $sPath & ")", __Nova_HR($a))
	Local $pDec = DllStructGetData($g_NG_tOut, 1)

	$a = DllCallAddress("long", __Nova_Addr($pDec, $NOVA_VT_IWICBITMAPDECODER_GETFRAME, "GetFrame"), _
			"ptr", $pDec, "uint", 0, "struct*", $g_NG_tOut)
	If __Nova_HR($a) < 0 Or DllStructGetData($g_NG_tOut, 1) = 0 Then
		__Nova_Release($pDec)
		Return __Nova_Fail("IWICBitmapDecoder::GetFrame(0)", __Nova_HR($a))
	EndIf
	Local $pFrame = DllStructGetData($g_NG_tOut, 1)

	$a = DllCallAddress("long", __Nova_Addr($g_NG_pWic, _
			$NOVA_VT_IWICIMAGINGFACTORY_CREATEFORMATCONVERTER, "CreateFormatConverter"), _
			"ptr", $g_NG_pWic, "struct*", $g_NG_tOut)
	If __Nova_HR($a) < 0 Or DllStructGetData($g_NG_tOut, 1) = 0 Then
		__Nova_Release($pFrame)
		__Nova_Release($pDec)
		Return __Nova_Fail("CreateFormatConverter", __Nova_HR($a))
	EndIf
	Local $pConv = DllStructGetData($g_NG_tOut, 1)

	$a = DllCallAddress("long", __Nova_Addr($pConv, $NOVA_VT_IWICFORMATCONVERTER_INITIALIZE, "Initialize"), _
			"ptr", $pConv, "ptr", $pFrame, "ptr", __Nova_IID($NOVA_GUID_WICPIXELFORMAT32BPPPBGRA), _
			"int", $NOVA_WIC_DITHER_NONE, "ptr", 0, "double", 0.0, "int", $NOVA_WIC_PALETTE_CUSTOM)
	If __Nova_HR($a) < 0 Then
		__Nova_Release($pConv)
		__Nova_Release($pFrame)
		__Nova_Release($pDec)
		Return __Nova_Fail("IWICFormatConverter::Initialize", __Nova_HR($a))
	EndIf

	Local $tW = DllStructCreate("uint"), $tH = DllStructCreate("uint")
	DllCallAddress("long", __Nova_Addr($pConv, $NOVA_VT_IWICFORMATCONVERTER_GETSIZE, "GetSize"), _
			"ptr", $pConv, "struct*", $tW, "struct*", $tH)
	; @error must be captured before DllStructGetData : these calls reset it
	Local $iErr = @error
	Local $iWImg = DllStructGetData($tW, 1), $iHImg = DllStructGetData($tH, 1)
	If $iErr Or $iWImg = 0 Or $iHImg = 0 Then
		__Nova_Release($pConv)
		__Nova_Release($pFrame)
		__Nova_Release($pDec)
		$g_NOVA_LastError = "_Nova_LoadImage : taille illisible (" & $sPath & ")"
		Return SetError($NOVA_ERR_IO, 0, 0)
	EndIf

	; upload towards the device context
	Local $tP = DllStructCreate($NOVA_STRUCT_ALIGN & "uint;uint;float;float;uint;ptr")
	DllStructSetData($tP, 1, $NOVA_DXGI_FORMAT_B8G8R8A8_UNORM)
	DllStructSetData($tP, 2, $NOVA_D2D1_ALPHA_MODE_PREMULTIPLIED)
	DllStructSetData($tP, 3, 96.0)
	DllStructSetData($tP, 4, 96.0)
	DllStructSetData($tP, 5, $NOVA_D2D1_BITMAP_OPTIONS_NONE)
	DllStructSetData($tP, 6, 0)
	$a = DllCallAddress("long", __Nova_Addr($g_NG_pCtx, _
			$NOVA_VT_ID2D1DEVICECONTEXT_CREATEBITMAPFROMWICBITMAP__2, "CreateBitmapFromWicBitmap"), _
			"ptr", $g_NG_pCtx, "ptr", $pConv, "ptr", DllStructGetPtr($tP), "struct*", $g_NG_tOut)
	Local $pBmp = DllStructGetData($g_NG_tOut, 1)
	__Nova_Release($pConv)
	__Nova_Release($pFrame)
	__Nova_Release($pDec)
	If __Nova_HR($a) < 0 Or $pBmp = 0 Then _
			Return __Nova_Fail("CreateBitmapFromWicBitmap(" & $sPath & ")", __Nova_HR($a))

	; recycling : a slot freed by _Nova_ImageFree is taken again in order.
	; Without this, a level that loads then frees its images would grow the
	; pool forever while no image is alive.
	Local $i = 0, $j
	For $j = 1 To $g_NG_ImgN - 1
		If $g_NG_Img[$j] = 0 Then
			$i = $j
			ExitLoop
		EndIf
	Next
	If $i = 0 Then
		$i = $g_NG_ImgN
		$g_NG_ImgN += 1
	EndIf
	$g_NG_Img[$i] = $pBmp
	$g_NG_ImgW[$i] = $iWImg
	$g_NG_ImgH[$i] = $iHImg
	$g_NG_ImgPath[$i] = $sPath
	$g_NG_ImgCpu[$i] = 0
	__Nova_Log(3, "image " & $i & " : " & $iWImg & "x" & $iHImg & " " & $sPath)
	Return $i
EndFunc   ;==>_Nova_LoadImage

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_ImageWidth
; Description ...: Width of a loaded image in pixels.
; Syntax.........: _Nova_ImageWidth($hImg)
; Parameters ....: $hImg - handle from _Nova_LoadImage()
; Return values .: Success: pixels. Failure: 0 and @error = $NOVA_ERR_NOTFOUND.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_ImageHeight
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_ImageWidth($hImg)
	If Not __Nova_ImgOK($hImg) Then Return SetError($NOVA_ERR_NOTFOUND, 0, 0)
	Return $g_NG_ImgW[$hImg]
EndFunc   ;==>_Nova_ImageWidth

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_ImageHeight
; Description ...: Height of a loaded image in pixels.
; Syntax.........: _Nova_ImageHeight($hImg)
; Parameters ....: $hImg - handle
; Return values .: Success: pixels. Failure: 0 and @error = $NOVA_ERR_NOTFOUND.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_ImageHeight($hImg)
	If Not __Nova_ImgOK($hImg) Then Return SetError($NOVA_ERR_NOTFOUND, 0, 0)
	Return $g_NG_ImgH[$hImg]
EndFunc   ;==>_Nova_ImageHeight

; #FUNCTION# ====================================================================================================================
; Name...........: __Nova_ImgOK
; Description ...: Is a handle inside the pool and still alive.
; Syntax.........: __Nova_ImgOK($hImg)
; Parameters ....: $hImg - candidate handle
; Return values .: 1 or 0.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Reading past the end is a FATAL "subscript" error : all public code comes through here.
; Related .......: _Nova_ImageFree
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Nova_ImgOK($hImg)
	Return ($hImg >= 1 And $hImg < $g_NG_ImgN And $g_NG_Img[$hImg] <> 0) ? 1 : 0
EndFunc   ;==>__Nova_ImgOK

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_Image
; Description ...: Draws an image at its native size, with optional flips and clockwise rotation.
; Syntax.........: _Nova_Image($hImg, $x, $y [, $fOpacity = 1.0, $bFlipX = 0, $bFlipY = 0, $fAngle = 0])
; Parameters ....: $hImg - handle
;                  $x - left edge, world pixels
;                  $y - top edge, world pixels
;                  $fOpacity - 0.0 to 1.0
;                  $bFlipX - 1 mirrors horizontally
;                  $bFlipY - 1 mirrors vertically
;                  $fAngle - clockwise rotation in degrees, around the image centre
; Return values .: Success: 1. Failure: 0 and @error = $NOVA_ERR_STATE, $NOVA_ERR_NOTFOUND or $NOVA_ERR_HR.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Flips and rotation are composed with the camera transform; no second bitmap is created.
; Related .......: _Nova_ImageScaled
;                  _Nova_ImagePart
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_Image($hImg, $x, $y, $fOpacity = 1.0, $bFlipX = 0, $bFlipY = 0, $fAngle = 0)
	If Not $g_NG_InFrame Then Return SetError($NOVA_ERR_STATE, 0, 0)
	If Not __Nova_ImgOK($hImg) Then Return SetError($NOVA_ERR_NOTFOUND, 0, 0)
	If Not IsNumber($fAngle) Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	Return __Nova_DrawBmp($hImg, $x, $y, $g_NG_ImgW[$hImg], $g_NG_ImgH[$hImg], $fOpacity, _
			0, 0, $g_NG_ImgW[$hImg], $g_NG_ImgH[$hImg], $bFlipX, $bFlipY, $fAngle)
EndFunc   ;==>_Nova_Image

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_ImageScaled
; Description ...: Draws an image at an explicit size, with optional flips and clockwise rotation.
; Syntax.........: _Nova_ImageScaled($hImg, $x, $y, $w, $h [, $fOpacity = 1.0, $bFlipX = 0, $bFlipY = 0, $fAngle = 0])
; Parameters ....: $hImg - handle
;                  $x - left edge, world pixels
;                  $y - top edge, world pixels
;                  $w - destination width, pixels
;                  $h - destination height, pixels
;                  $fOpacity - 0.0 to 1.0
;                  $bFlipX - 1 mirrors horizontally
;                  $bFlipY - 1 mirrors vertically
;                  $fAngle - clockwise rotation in degrees, around the destination centre
; Return values .: Success: 1. Failure: 0 and @error = $NOVA_ERR_STATE, $NOVA_ERR_PARAM or $NOVA_ERR_NOTFOUND.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_ImageScaled($hImg, $x, $y, $w, $h, $fOpacity = 1.0, $bFlipX = 0, $bFlipY = 0, $fAngle = 0)
	If Not $g_NG_InFrame Then Return SetError($NOVA_ERR_STATE, 0, 0)
	If Not __Nova_ImgOK($hImg) Then Return SetError($NOVA_ERR_NOTFOUND, 0, 0)
	If $w <= 0 Or $h <= 0 Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	If Not IsNumber($fAngle) Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	Return __Nova_DrawBmp($hImg, $x, $y, $w, $h, $fOpacity, 0, 0, $g_NG_ImgW[$hImg], $g_NG_ImgH[$hImg], $bFlipX, $bFlipY, $fAngle)
EndFunc   ;==>_Nova_ImageScaled

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_ImagePart
; Description ...: Draws one sprite-sheet frame with optional size, flips and clockwise rotation.
; Syntax.........: _Nova_ImagePart($hImg, $sx, $sy, $sw, $sh, $x, $y [, $w = -1, $h = -1, $fOpacity = 1.0, $bFlipX = 0, $bFlipY = 0, $fAngle = 0])
; Parameters ....: $hImg - handle
;                  $sx - source x in the sheet, pixels
;                  $sy - source y, pixels
;                  $sw - source width, pixels
;                  $sh - source height, pixels
;                  $x - destination x, world pixels
;                  $y - destination y, world pixels
;                  $w - destination width, -1 keeps the source size
;                  $h - destination height, -1 keeps the source size
;                  $fOpacity - 0.0 to 1.0
;                  $bFlipX - 1 mirrors horizontally
;                  $bFlipY - 1 mirrors vertically
;                  $fAngle - clockwise rotation in degrees, around the destination centre
; Return values .: Success: 1. Failure: 0 and @error = $NOVA_ERR_STATE, $NOVA_ERR_PARAM or $NOVA_ERR_NOTFOUND.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: _Nova_Image
;                  _Nova_AnimFrame
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_ImagePart($hImg, $sx, $sy, $sw, $sh, $x, $y, $w = -1, $h = -1, $fOpacity = 1.0, $bFlipX = 0, $bFlipY = 0, $fAngle = 0)
	If Not $g_NG_InFrame Then Return SetError($NOVA_ERR_STATE, 0, 0)
	If Not __Nova_ImgOK($hImg) Then Return SetError($NOVA_ERR_NOTFOUND, 0, 0)
	If $sw <= 0 Or $sh <= 0 Or $sx < 0 Or $sy < 0 Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	If Not IsNumber($fAngle) Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	If $w < 0 Then $w = $sw
	If $h < 0 Then $h = $sh
	Return __Nova_DrawBmp($hImg, $x, $y, $w, $h, $fOpacity, $sx, $sy, $sw, $sh, $bFlipX, $bFlipY, $fAngle)
EndFunc   ;==>_Nova_ImagePart

; #FUNCTION# ====================================================================================================================
; Name...........: __Nova_DrawBmp
; Description ...: Single path behind every image call: opacity, flip and target-specific draw.
; Syntax.........: __Nova_DrawBmp($hImg, $x, $y, $w, $h, $fOpacity, $sx, $sy, $sw, $sh, $bFlipX, $bFlipY [, $fAngle = 0])
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Full transparency returns without touching the target: a 0-alpha DrawBitmap still costs a command.
; Related .......: __Nova_MirrorPush
;                  _Nova_Image
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Nova_DrawBmp($hImg, $x, $y, $w, $h, $fOpacity, $sx, $sy, $sw, $sh, $bFlipX, $bFlipY, $fAngle = 0)
	If $fOpacity <= 0 Then Return 1
	; an ID2D1Bitmap only draws on the target that created it : outside the GPU
	; device context we use the software version built on demand
	Local $pBmp = $g_NG_Img[$hImg]
	If $g_NG_pTgt <> $g_NG_pCtx Then
		$pBmp = __Nova_CapBitmap($hImg)
		If $pBmp = 0 Then Return 0
	EndIf
	DllStructSetData($g_NG_tRect, 1, $x)
	DllStructSetData($g_NG_tRect, 2, $y)
	DllStructSetData($g_NG_tRect, 3, $x + $w)
	DllStructSetData($g_NG_tRect, 4, $y + $h)
	; srcRect in pixels but as FLOATS (see $g_NG_tRectSrc)
	DllStructSetData($g_NG_tRectSrc, 1, $sx)
	DllStructSetData($g_NG_tRectSrc, 2, $sy)
	DllStructSetData($g_NG_tRectSrc, 3, $sx + $sw)
	DllStructSetData($g_NG_tRectSrc, 4, $sy + $sh)
	; DrawBitmap returns NOTHING for a destRect with negative extent : the
	; measure (tests/_probe45) shows the box moves but the content
	; is not mirrored. The flip therefore goes through the context matrix.
	Local $bTransform = ($bFlipX Or $bFlipY Or $fAngle <> 0)
	If $bTransform And Not __Nova_SpriteTransformPush($x, $y, $w, $h, $bFlipX, $bFlipY, $fAngle) Then _
			Return SetError($NOVA_ERR_DLL, 0, 0)
	; DrawBitmap(bitmap, destRect*, opacity, interpolationMode, srcRect*) = 5 parametres
	; without scaling, nearest neighbour keeps the sprite pixels sharp
	Local $iMode = ($w = $sw And $h = $sh) ? _
			$NOVA_D2D1_INTERPOLATION_MODE_NEAREST_NEIGHBOUR : $NOVA_D2D1_INTERPOLATION_MODE_LINEAR
	DllCallAddress("none", __Nova_Addr($g_NG_pTgt, $NOVA_VT_ID2D1DEVICECONTEXT_DRAWBITMAP, "DrawBitmap"), _
			"ptr", $g_NG_pTgt, "ptr", $pBmp, "ptr", DllStructGetPtr($g_NG_tRect), _
			"float", _Nova_Clamp($fOpacity, 0, 1), "int", $iMode, "ptr", DllStructGetPtr($g_NG_tRectSrc))
	Local $iErr = @error
	If $bTransform Then __Nova_SpriteTransformPop()
	Return $iErr ? SetError($NOVA_ERR_DLL, 0, 0) : 1
EndFunc   ;==>__Nova_DrawBmp

; #FUNCTION# ====================================================================================================================
; Name...........: __Nova_SpriteTransformPush
; Description ...: Saves the current transform and composes flips and rotation for one sprite.
; Syntax.........: __Nova_SpriteTransformPush($x, $y, $w, $h, $bFlipX, $bFlipY, $fAngle)
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Rotation is clockwise in screen coordinates and pivoted around the destination centre.
;                  The local transform is composed with the current camera matrix.
; Related .......: __Nova_SpriteTransformPop
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Nova_SpriteTransformPush($x, $y, $w, $h, $bFlipX, $bFlipY, $fAngle)
	DllCallAddress("none", __Nova_Addr($g_NG_pTgt, $NOVA_VT_ID2D1DEVICECONTEXT_GETTRANSFORM, "GetTransform"), _
			"ptr", $g_NG_pTgt, "ptr", DllStructGetPtr($g_NG_tMatrix))
	If @error Then Return SetError($NOVA_ERR_DLL, 0, 0)
	Local $i
	For $i = 1 To 6
		DllStructSetData($g_NG_tMatrix0, $i, DllStructGetData($g_NG_tMatrix, $i))
	Next
	Local $c11 = DllStructGetData($g_NG_tMatrix, 1)
	Local $c12 = DllStructGetData($g_NG_tMatrix, 2)
	Local $c21 = DllStructGetData($g_NG_tMatrix, 3)
	Local $c22 = DllStructGetData($g_NG_tMatrix, 4)
	Local $c31 = DllStructGetData($g_NG_tMatrix, 5)
	Local $c32 = DllStructGetData($g_NG_tMatrix, 6)
	Local $sx = $bFlipX ? -1.0 : 1.0
	Local $sy = $bFlipY ? -1.0 : 1.0
	Local $cx = $x + $w / 2.0
	Local $cy = $y + $h / 2.0
	Local $fCos = 1.0, $fSin = 0.0
	If $fAngle <> 0 Then
		Local $fRadians = $fAngle * (ACos(-1) / 180.0)
		$fCos = Cos($fRadians)
		$fSin = Sin($fRadians)
	EndIf
	Local $m11 = $fCos * $sx, $m12 = $fSin * $sx
	Local $m21 = -$fSin * $sy, $m22 = $fCos * $sy
	Local $dx = $cx - $cx * $m11 - $cy * $m21
	Local $dy = $cy - $cx * $m12 - $cy * $m22
	DllStructSetData($g_NG_tMatrix, 1, $m11 * $c11 + $m12 * $c21)
	DllStructSetData($g_NG_tMatrix, 2, $m11 * $c12 + $m12 * $c22)
	DllStructSetData($g_NG_tMatrix, 3, $m21 * $c11 + $m22 * $c21)
	DllStructSetData($g_NG_tMatrix, 4, $m21 * $c12 + $m22 * $c22)
	DllStructSetData($g_NG_tMatrix, 5, $dx * $c11 + $dy * $c21 + $c31)
	DllStructSetData($g_NG_tMatrix, 6, $dx * $c12 + $dy * $c22 + $c32)
	Return __Nova_SetTransform()
EndFunc   ;==>__Nova_SpriteTransformPush

; #FUNCTION# ====================================================================================================================
; Name...........: __Nova_SpriteTransformPop
; Description ...: Restores the transform saved by __Nova_SpriteTransformPush().
; Syntax.........: __Nova_SpriteTransformPop()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: The push is scoped to one sprite : leaving it set would apply to the rest of the frame.
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Nova_SpriteTransformPop()
	Local $i
	For $i = 1 To 6
		DllStructSetData($g_NG_tMatrix, $i, DllStructGetData($g_NG_tMatrix0, $i))
	Next
	Return __Nova_SetTransform()
EndFunc   ;==>__Nova_SpriteTransformPop

; #FUNCTION# ====================================================================================================================
; Name...........: __Nova_SetTransform
; Description ...: Pushes the pooled matrix into the device context.
; Syntax.........: __Nova_SetTransform()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: __Nova_ApplyCamera
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Nova_SetTransform()
	DllCallAddress("none", __Nova_Addr($g_NG_pTgt, $NOVA_VT_ID2D1DEVICECONTEXT_SETTRANSFORM, "SetTransform"), _
			"ptr", $g_NG_pTgt, "ptr", DllStructGetPtr($g_NG_tMatrix))
	Return @error ? SetError($NOVA_ERR_DLL, 0, 0) : 1
EndFunc   ;==>__Nova_SetTransform

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_ImageFree
; Description ...: Releases an image and frees its pool slot for reuse.
; Syntax.........: _Nova_ImageFree($hImg)
; Parameters ....: $hImg - handle
; Return values .: Success: 1. Failure: 0 and @error = $NOVA_ERR_PARAM.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Drawing with a freed handle returns $NOVA_ERR_NOTFOUND; it cannot crash.
; Related .......: _Nova_LoadImage
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_ImageFree($hImg)
	If $hImg < 1 Or $hImg >= $g_NG_ImgN Then Return SetError($NOVA_ERR_PARAM, 0, 0)
	If $g_NG_Img[$hImg] Then
		__Nova_Release($g_NG_Img[$hImg])
		$g_NG_Img[$hImg] = 0
	EndIf
	If $g_NG_ImgCpu[$hImg] Then
		__Nova_Release($g_NG_ImgCpu[$hImg])
		$g_NG_ImgCpu[$hImg] = 0
	EndIf
	$g_NG_ImgPath[$hImg] = ""
	Return 1
EndFunc   ;==>_Nova_ImageFree

; #FUNCTION# ====================================================================================================================
; Name...........: __Nova_FreeImages
; Description ...: Releases every live image, used at shutdown.
; Syntax.........: __Nova_FreeImages()
; Parameters ....: 
; Return values .: 
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: 
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func __Nova_FreeImages()
	Local $i
	For $i = 0 To $g_NG_ImgN - 1
		If $g_NG_Img[$i] Then __Nova_Release($g_NG_Img[$i])
		If $g_NG_ImgCpu[$i] Then __Nova_Release($g_NG_ImgCpu[$i])
		$g_NG_Img[$i] = 0
		$g_NG_ImgCpu[$i] = 0
		$g_NG_ImgPath[$i] = ""
	Next
	$g_NG_ImgN = 1
EndFunc   ;==>__Nova_FreeImages

; #FUNCTION# ====================================================================================================================
; Name...........: _Nova_ImageCount
; Description ...: Number of images alive, not the number of pool slots.
; Syntax.........: _Nova_ImageCount()
; Parameters ....: 
; Return values .: Count.
; Author ........: Numeric1
; Modified.......: 
; Remarks .......: Read from the table rather than a counter, so it cannot drift out of step.
; Related .......: 
; Link ..........: 
; Example .......: 
; ===============================================================================================================================
Func _Nova_ImageCount()
	Local $i, $n = 0
	For $i = 1 To $g_NG_ImgN - 1
		If $g_NG_Img[$i] <> 0 Then $n += 1
	Next
	Return $n
EndFunc   ;==>_Nova_ImageCount

; =============================================================================
; Public API : screen capture
; =============================================================================
#include "NovaCapture.au3"

; =============================================================================
; Game bricks : tiles, bodies, particles, sound, gamepad, saves, scenes
; (no COM call inside that module, see its own header)
; =============================================================================
#include "NovaGame.au3"
