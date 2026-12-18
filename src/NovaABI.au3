; #INDEX# =======================================================================================================================
; Title .........: Nova - COM interface identifiers and vtable indexes
; AutoIt Version : 3.3.16.1
; Language ......: English
; Description ...: GENERATED - do not edit by hand: python tools/nova_vtable_gen.py regenerates it
;                  from the Wine and mingw-w64 interface headers in tools/headers.
;                  One named index per method, so a call can never land on a neighbouring slot.
;                  Markers: [BY-VALUE] passes a struct by value, [BY-ADDRESS] by pointer -
;                  both were settled by rendering, not by reading documentation.
; Author(s) .....: Numeric1
; Copyright .....: (C) 2026 Numeric1
; License .......: MIT - see the LICENSE file at the package root
; ===============================================================================================================================
; NovaABI.au3  -  GENERATED automatically : do not edit by hand.
; Sources : headers in tools/headers (see its PROVENANCE.md) : d2d1.h d2d1_1.h dxgi.h d3d11.h
;           wincodec.h dwrite.h objidl.h dsound.h
; Generator : tools/nova_vtable_gen.py   Date : 2026-11-05
; Slot order cross-checked against the reference tags : 53/57 interfaces agree.
; Reminder : slot 0 = QueryInterface, 1 = AddRef, 2 = Release for EVERY COM interface.
; The indexes below are ABSOLUTE indexes in the table, inheritance already resolved.
; A method marked [BY-VALUE] returns a struct : a different x86 ABI, do not
; call it by raw index (prefer a pointer out-parameter or the device context twin).

; --- IUnknown : shared base, slots 0 to 2 for EVERY interface ---
Global Const $NOVA_VT_IUNKNOWN_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IUNKNOWN_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IUNKNOWN_RELEASE = 2   ; 0 parameter(s) besides This

; --- ID2D1Resource : public IUnknown  (d2d1.h)  4 slots  IID 2CD90691-12E2-11DC-9FED-001143A055F9  [order cross-checked against the reference, after-iunknown convention] ---
Global Const $NOVA_IID_ID2D1RESOURCE = "2CD90691-12E2-11DC-9FED-001143A055F9"   ; IID also present in the reference
Global Const $NOVA_VT_ID2D1RESOURCE_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RESOURCE_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RESOURCE_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RESOURCE_GETFACTORY = 3   ; 1 parameter(s) besides This

; --- ID2D1Brush : public ID2D1Resource  (d2d1.h)  8 slots  IID 2CD906A8-12E2-11DC-9FED-001143A055F9  [order cross-checked against the reference, after-iunknown convention] ---
Global Const $NOVA_IID_ID2D1BRUSH = "2CD906A8-12E2-11DC-9FED-001143A055F9"   ; IID also present in the reference
Global Const $NOVA_VT_ID2D1BRUSH_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1BRUSH_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1BRUSH_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1BRUSH_GETFACTORY = 3   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1BRUSH_SETOPACITY = 4   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1BRUSH_SETTRANSFORM = 5   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1BRUSH_GETOPACITY = 6   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1BRUSH_GETTRANSFORM = 7   ; 1 parameter(s) besides This

; --- ID2D1SolidColorBrush : public ID2D1Brush  (d2d1.h)  10 slots  IID 2CD906A9-12E2-11DC-9FED-001143A055F9  [order cross-checked against the reference, after-iunknown convention] ---
Global Const $NOVA_IID_ID2D1SOLIDCOLORBRUSH = "2CD906A9-12E2-11DC-9FED-001143A055F9"   ; IID also present in the reference
Global Const $NOVA_VT_ID2D1SOLIDCOLORBRUSH_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1SOLIDCOLORBRUSH_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1SOLIDCOLORBRUSH_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1SOLIDCOLORBRUSH_GETFACTORY = 3   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1SOLIDCOLORBRUSH_SETOPACITY = 4   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1SOLIDCOLORBRUSH_SETTRANSFORM = 5   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1SOLIDCOLORBRUSH_GETOPACITY = 6   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1SOLIDCOLORBRUSH_GETTRANSFORM = 7   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1SOLIDCOLORBRUSH_SETCOLOR = 8   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1SOLIDCOLORBRUSH_GETCOLOR = 9   ; 0 parameter(s) besides This [BY-VALUE D2D1_COLOR_F : struct returned, x86 ABI = hidden buffer]

; --- ID2D1GradientStopCollection : public ID2D1Resource  (d2d1.h)  8 slots  IID 2CD906A7-12E2-11DC-9FED-001143A055F9  [order cross-checked against the reference, after-iunknown convention] ---
Global Const $NOVA_IID_ID2D1GRADIENTSTOPCOLLECTION = "2CD906A7-12E2-11DC-9FED-001143A055F9"   ; IID also present in the reference
Global Const $NOVA_VT_ID2D1GRADIENTSTOPCOLLECTION_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GRADIENTSTOPCOLLECTION_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GRADIENTSTOPCOLLECTION_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GRADIENTSTOPCOLLECTION_GETFACTORY = 3   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GRADIENTSTOPCOLLECTION_GETGRADIENTSTOPCOUNT = 4   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GRADIENTSTOPCOLLECTION_GETGRADIENTSTOPS = 5   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GRADIENTSTOPCOLLECTION_GETCOLORINTERPOLATIONGAMMA = 6   ; 0 parameter(s) besides This [BY-VALUE D2D1_GAMMA : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1GRADIENTSTOPCOLLECTION_GETEXTENDMODE = 7   ; 0 parameter(s) besides This [BY-VALUE D2D1_EXTEND_MODE : struct returned, x86 ABI = hidden buffer]

; --- ID2D1Image : public ID2D1Resource  (d2d1.h)  4 slots  IID 65019F75-8DA2-497C-B32C-DFA34E48EDE6  [order cross-checked against the reference, after-iunknown convention] ---
Global Const $NOVA_IID_ID2D1IMAGE = "65019F75-8DA2-497C-B32C-DFA34E48EDE6"   ; IID also present in the reference
Global Const $NOVA_VT_ID2D1IMAGE_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1IMAGE_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1IMAGE_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1IMAGE_GETFACTORY = 3   ; 1 parameter(s) besides This

; --- ID2D1Bitmap : public ID2D1Image  (d2d1.h)  11 slots  IID A2296057-EA42-4099-983B-539FB6505426  [order cross-checked against the reference, after-iunknown convention] ---
Global Const $NOVA_IID_ID2D1BITMAP = "A2296057-EA42-4099-983B-539FB6505426"   ; IID also present in the reference
Global Const $NOVA_VT_ID2D1BITMAP_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1BITMAP_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1BITMAP_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1BITMAP_GETFACTORY = 3   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1BITMAP_GETSIZE = 4   ; 0 parameter(s) besides This [BY-VALUE D2D1_SIZE_F : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1BITMAP_GETPIXELSIZE = 5   ; 0 parameter(s) besides This [BY-VALUE D2D1_SIZE_U : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1BITMAP_GETPIXELFORMAT = 6   ; 0 parameter(s) besides This [BY-VALUE D2D1_PIXEL_FORMAT : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1BITMAP_GETDPI = 7   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1BITMAP_COPYFROMBITMAP = 8   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1BITMAP_COPYFROMRENDERTARGET = 9   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1BITMAP_COPYFROMMEMORY = 10   ; 3 parameter(s) besides This

; --- ID2D1RenderTarget : public ID2D1Resource  (d2d1.h)  57 slots  IID 2CD90694-12E2-11DC-9FED-001143A055F9  [order cross-checked against the reference, after-iunknown convention] ---
Global Const $NOVA_IID_ID2D1RENDERTARGET = "2CD90694-12E2-11DC-9FED-001143A055F9"   ; IID also present in the reference
Global Const $NOVA_VT_ID2D1RENDERTARGET_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RENDERTARGET_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RENDERTARGET_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RENDERTARGET_GETFACTORY = 3   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RENDERTARGET_CREATEBITMAP = 4   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RENDERTARGET_CREATEBITMAPFROMWICBITMAP = 5   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RENDERTARGET_CREATESHAREDBITMAP = 6   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RENDERTARGET_CREATEBITMAPBRUSH = 7   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RENDERTARGET_CREATESOLIDCOLORBRUSH = 8   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RENDERTARGET_CREATEGRADIENTSTOPCOLLECTION = 9   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RENDERTARGET_CREATELINEARGRADIENTBRUSH = 10   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RENDERTARGET_CREATERADIALGRADIENTBRUSH = 11   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RENDERTARGET_CREATECOMPATIBLERENDERTARGET = 12   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RENDERTARGET_CREATELAYER = 13   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RENDERTARGET_CREATEMESH = 14   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RENDERTARGET_DRAWLINE = 15   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RENDERTARGET_DRAWRECTANGLE = 16   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RENDERTARGET_FILLRECTANGLE = 17   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RENDERTARGET_DRAWROUNDEDRECTANGLE = 18   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RENDERTARGET_FILLROUNDEDRECTANGLE = 19   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RENDERTARGET_DRAWELLIPSE = 20   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RENDERTARGET_FILLELLIPSE = 21   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RENDERTARGET_DRAWGEOMETRY = 22   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RENDERTARGET_FILLGEOMETRY = 23   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RENDERTARGET_FILLMESH = 24   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RENDERTARGET_FILLOPACITYMASK = 25   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RENDERTARGET_DRAWBITMAP = 26   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RENDERTARGET_DRAWTEXT = 27   ; 7 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RENDERTARGET_DRAWTEXTLAYOUT = 28   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RENDERTARGET_DRAWGLYPHRUN = 29   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RENDERTARGET_SETTRANSFORM = 30   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RENDERTARGET_GETTRANSFORM = 31   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RENDERTARGET_SETANTIALIASMODE = 32   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RENDERTARGET_GETANTIALIASMODE = 33   ; 0 parameter(s) besides This [BY-VALUE D2D1_ANTIALIAS_MODE : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1RENDERTARGET_SETTEXTANTIALIASMODE = 34   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RENDERTARGET_GETTEXTANTIALIASMODE = 35   ; 0 parameter(s) besides This [BY-VALUE D2D1_TEXT_ANTIALIAS_MODE : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1RENDERTARGET_SETTEXTRENDERINGPARAMS = 36   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RENDERTARGET_GETTEXTRENDERINGPARAMS = 37   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RENDERTARGET_SETTAGS = 38   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RENDERTARGET_GETTAGS = 39   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RENDERTARGET_PUSHLAYER = 40   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RENDERTARGET_POPLAYER = 41   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RENDERTARGET_FLUSH = 42   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RENDERTARGET_SAVEDRAWINGSTATE = 43   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RENDERTARGET_RESTOREDRAWINGSTATE = 44   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RENDERTARGET_PUSHAXISALIGNEDCLIP = 45   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RENDERTARGET_POPAXISALIGNEDCLIP = 46   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RENDERTARGET_CLEAR = 47   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RENDERTARGET_BEGINDRAW = 48   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RENDERTARGET_ENDDRAW = 49   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RENDERTARGET_GETPIXELFORMAT = 50   ; 0 parameter(s) besides This [BY-VALUE D2D1_PIXEL_FORMAT : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1RENDERTARGET_SETDPI = 51   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RENDERTARGET_GETDPI = 52   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RENDERTARGET_GETSIZE = 53   ; 0 parameter(s) besides This [BY-VALUE D2D1_SIZE_F : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1RENDERTARGET_GETPIXELSIZE = 54   ; 0 parameter(s) besides This [BY-VALUE D2D1_SIZE_U : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1RENDERTARGET_GETMAXIMUMBITMAPSIZE = 55   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RENDERTARGET_ISSUPPORTED = 56   ; 1 parameter(s) besides This

; --- ID2D1HwndRenderTarget : public ID2D1RenderTarget  (d2d1.h)  60 slots  IID UNKNOWN  [DIVERGENCE ref(own-only) @0 : ref=GetFactory ours=CheckWindowState] ---
Global Const $NOVA_IID_ID2D1HWNDRENDERTARGET = "" ; IID missing from the headers
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_GETFACTORY = 3   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_CREATEBITMAP = 4   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_CREATEBITMAPFROMWICBITMAP = 5   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_CREATESHAREDBITMAP = 6   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_CREATEBITMAPBRUSH = 7   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_CREATESOLIDCOLORBRUSH = 8   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_CREATEGRADIENTSTOPCOLLECTION = 9   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_CREATELINEARGRADIENTBRUSH = 10   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_CREATERADIALGRADIENTBRUSH = 11   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_CREATECOMPATIBLERENDERTARGET = 12   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_CREATELAYER = 13   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_CREATEMESH = 14   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_DRAWLINE = 15   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_DRAWRECTANGLE = 16   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_FILLRECTANGLE = 17   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_DRAWROUNDEDRECTANGLE = 18   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_FILLROUNDEDRECTANGLE = 19   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_DRAWELLIPSE = 20   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_FILLELLIPSE = 21   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_DRAWGEOMETRY = 22   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_FILLGEOMETRY = 23   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_FILLMESH = 24   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_FILLOPACITYMASK = 25   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_DRAWBITMAP = 26   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_DRAWTEXT = 27   ; 7 parameter(s) besides This
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_DRAWTEXTLAYOUT = 28   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_DRAWGLYPHRUN = 29   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_SETTRANSFORM = 30   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_GETTRANSFORM = 31   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_SETANTIALIASMODE = 32   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_GETANTIALIASMODE = 33   ; 0 parameter(s) besides This [BY-VALUE D2D1_ANTIALIAS_MODE : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_SETTEXTANTIALIASMODE = 34   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_GETTEXTANTIALIASMODE = 35   ; 0 parameter(s) besides This [BY-VALUE D2D1_TEXT_ANTIALIAS_MODE : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_SETTEXTRENDERINGPARAMS = 36   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_GETTEXTRENDERINGPARAMS = 37   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_SETTAGS = 38   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_GETTAGS = 39   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_PUSHLAYER = 40   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_POPLAYER = 41   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_FLUSH = 42   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_SAVEDRAWINGSTATE = 43   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_RESTOREDRAWINGSTATE = 44   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_PUSHAXISALIGNEDCLIP = 45   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_POPAXISALIGNEDCLIP = 46   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_CLEAR = 47   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_BEGINDRAW = 48   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_ENDDRAW = 49   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_GETPIXELFORMAT = 50   ; 0 parameter(s) besides This [BY-VALUE D2D1_PIXEL_FORMAT : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_SETDPI = 51   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_GETDPI = 52   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_GETSIZE = 53   ; 0 parameter(s) besides This [BY-VALUE D2D1_SIZE_F : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_GETPIXELSIZE = 54   ; 0 parameter(s) besides This [BY-VALUE D2D1_SIZE_U : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_GETMAXIMUMBITMAPSIZE = 55   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_ISSUPPORTED = 56   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_CHECKWINDOWSTATE = 57   ; 0 parameter(s) besides This [BY-VALUE D2D1_WINDOW_STATE : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_RESIZE = 58   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1HWNDRENDERTARGET_GETHWND = 59   ; 0 parameter(s) besides This

; --- ID2D1DCRenderTarget : public ID2D1RenderTarget  (d2d1.h)  58 slots  IID 1C51BC64-DE61-46FD-9899-63A5D8F03950  [order cross-checked against the reference, after-iunknown convention] ---
Global Const $NOVA_IID_ID2D1DCRENDERTARGET = "1C51BC64-DE61-46FD-9899-63A5D8F03950"   ; IID also present in the reference
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_GETFACTORY = 3   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_CREATEBITMAP = 4   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_CREATEBITMAPFROMWICBITMAP = 5   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_CREATESHAREDBITMAP = 6   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_CREATEBITMAPBRUSH = 7   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_CREATESOLIDCOLORBRUSH = 8   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_CREATEGRADIENTSTOPCOLLECTION = 9   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_CREATELINEARGRADIENTBRUSH = 10   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_CREATERADIALGRADIENTBRUSH = 11   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_CREATECOMPATIBLERENDERTARGET = 12   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_CREATELAYER = 13   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_CREATEMESH = 14   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_DRAWLINE = 15   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_DRAWRECTANGLE = 16   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_FILLRECTANGLE = 17   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_DRAWROUNDEDRECTANGLE = 18   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_FILLROUNDEDRECTANGLE = 19   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_DRAWELLIPSE = 20   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_FILLELLIPSE = 21   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_DRAWGEOMETRY = 22   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_FILLGEOMETRY = 23   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_FILLMESH = 24   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_FILLOPACITYMASK = 25   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_DRAWBITMAP = 26   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_DRAWTEXT = 27   ; 7 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_DRAWTEXTLAYOUT = 28   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_DRAWGLYPHRUN = 29   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_SETTRANSFORM = 30   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_GETTRANSFORM = 31   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_SETANTIALIASMODE = 32   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_GETANTIALIASMODE = 33   ; 0 parameter(s) besides This [BY-VALUE D2D1_ANTIALIAS_MODE : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_SETTEXTANTIALIASMODE = 34   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_GETTEXTANTIALIASMODE = 35   ; 0 parameter(s) besides This [BY-VALUE D2D1_TEXT_ANTIALIAS_MODE : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_SETTEXTRENDERINGPARAMS = 36   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_GETTEXTRENDERINGPARAMS = 37   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_SETTAGS = 38   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_GETTAGS = 39   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_PUSHLAYER = 40   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_POPLAYER = 41   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_FLUSH = 42   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_SAVEDRAWINGSTATE = 43   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_RESTOREDRAWINGSTATE = 44   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_PUSHAXISALIGNEDCLIP = 45   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_POPAXISALIGNEDCLIP = 46   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_CLEAR = 47   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_BEGINDRAW = 48   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_ENDDRAW = 49   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_GETPIXELFORMAT = 50   ; 0 parameter(s) besides This [BY-VALUE D2D1_PIXEL_FORMAT : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_SETDPI = 51   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_GETDPI = 52   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_GETSIZE = 53   ; 0 parameter(s) besides This [BY-VALUE D2D1_SIZE_F : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_GETPIXELSIZE = 54   ; 0 parameter(s) besides This [BY-VALUE D2D1_SIZE_U : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_GETMAXIMUMBITMAPSIZE = 55   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_ISSUPPORTED = 56   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DCRENDERTARGET_BINDDC = 57   ; 2 parameter(s) besides This

; --- ID2D1Layer : public ID2D1Resource  (d2d1.h)  5 slots  IID 2CD9069B-12E2-11DC-9FED-001143A055F9  [order cross-checked against the reference, after-iunknown convention] ---
Global Const $NOVA_IID_ID2D1LAYER = "2CD9069B-12E2-11DC-9FED-001143A055F9"   ; IID also present in the reference
Global Const $NOVA_VT_ID2D1LAYER_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1LAYER_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1LAYER_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1LAYER_GETFACTORY = 3   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1LAYER_GETSIZE = 4   ; 0 parameter(s) besides This [BY-VALUE D2D1_SIZE_F : struct returned, x86 ABI = hidden buffer]

; --- ID2D1Geometry : public ID2D1Resource  (d2d1.h)  17 slots  IID 2CD906A1-12E2-11DC-9FED-001143A055F9  [order cross-checked against the reference, after-iunknown convention] ---
Global Const $NOVA_IID_ID2D1GEOMETRY = "2CD906A1-12E2-11DC-9FED-001143A055F9"   ; IID also present in the reference
Global Const $NOVA_VT_ID2D1GEOMETRY_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GEOMETRY_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GEOMETRY_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GEOMETRY_GETFACTORY = 3   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GEOMETRY_GETBOUNDS = 4   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GEOMETRY_GETWIDENEDBOUNDS = 5   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GEOMETRY_STROKECONTAINSPOINT = 6   ; 6 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GEOMETRY_FILLCONTAINSPOINT = 7   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GEOMETRY_COMPAREWITHGEOMETRY = 8   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GEOMETRY_SIMPLIFY = 9   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GEOMETRY_TESSELLATE = 10   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GEOMETRY_COMBINEWITHGEOMETRY = 11   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GEOMETRY_OUTLINE = 12   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GEOMETRY_COMPUTEAREA = 13   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GEOMETRY_COMPUTELENGTH = 14   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GEOMETRY_COMPUTEPOINTATLENGTH = 15   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GEOMETRY_WIDEN = 16   ; 5 parameter(s) besides This

; --- ID2D1SimplifiedGeometrySink : public IUnknown  (d2d1.h)  10 slots  IID 2CD9069E-12E2-11DC-9FED-001143A055F9  [order cross-checked against the reference, after-iunknown convention] ---
Global Const $NOVA_IID_ID2D1SIMPLIFIEDGEOMETRYSINK = "2CD9069E-12E2-11DC-9FED-001143A055F9"   ; IID also present in the reference
Global Const $NOVA_VT_ID2D1SIMPLIFIEDGEOMETRYSINK_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1SIMPLIFIEDGEOMETRYSINK_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1SIMPLIFIEDGEOMETRYSINK_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1SIMPLIFIEDGEOMETRYSINK_SETFILLMODE = 3   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1SIMPLIFIEDGEOMETRYSINK_SETSEGMENTFLAGS = 4   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1SIMPLIFIEDGEOMETRYSINK_BEGINFIGURE = 5   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1SIMPLIFIEDGEOMETRYSINK_ADDLINES = 6   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1SIMPLIFIEDGEOMETRYSINK_ADDBEZIERS = 7   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1SIMPLIFIEDGEOMETRYSINK_ENDFIGURE = 8   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1SIMPLIFIEDGEOMETRYSINK_CLOSE = 9   ; 0 parameter(s) besides This

; --- ID2D1GeometrySink : public ID2D1SimplifiedGeometrySink  (d2d1.h)  15 slots  IID 2CD9069F-12E2-11DC-9FED-001143A055F9  [order cross-checked against the reference, after-iunknown convention] ---
Global Const $NOVA_IID_ID2D1GEOMETRYSINK = "2CD9069F-12E2-11DC-9FED-001143A055F9"   ; IID also present in the reference
Global Const $NOVA_VT_ID2D1GEOMETRYSINK_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GEOMETRYSINK_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GEOMETRYSINK_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GEOMETRYSINK_SETFILLMODE = 3   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GEOMETRYSINK_SETSEGMENTFLAGS = 4   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GEOMETRYSINK_BEGINFIGURE = 5   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GEOMETRYSINK_ADDLINES = 6   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GEOMETRYSINK_ADDBEZIERS = 7   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GEOMETRYSINK_ENDFIGURE = 8   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GEOMETRYSINK_CLOSE = 9   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GEOMETRYSINK_ADDLINE = 10   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GEOMETRYSINK_ADDBEZIER = 11   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GEOMETRYSINK_ADDQUADRATICBEZIER = 12   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GEOMETRYSINK_ADDQUADRATICBEZIERS = 13   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GEOMETRYSINK_ADDARC = 14   ; 1 parameter(s) besides This

; --- ID2D1PathGeometry : public ID2D1Geometry  (d2d1.h)  21 slots  IID 2CD906A5-12E2-11DC-9FED-001143A055F9  [order cross-checked against the reference, after-iunknown convention] ---
Global Const $NOVA_IID_ID2D1PATHGEOMETRY = "2CD906A5-12E2-11DC-9FED-001143A055F9"   ; IID also present in the reference
Global Const $NOVA_VT_ID2D1PATHGEOMETRY_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1PATHGEOMETRY_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1PATHGEOMETRY_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1PATHGEOMETRY_GETFACTORY = 3   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1PATHGEOMETRY_GETBOUNDS = 4   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1PATHGEOMETRY_GETWIDENEDBOUNDS = 5   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1PATHGEOMETRY_STROKECONTAINSPOINT = 6   ; 6 parameter(s) besides This
Global Const $NOVA_VT_ID2D1PATHGEOMETRY_FILLCONTAINSPOINT = 7   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1PATHGEOMETRY_COMPAREWITHGEOMETRY = 8   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1PATHGEOMETRY_SIMPLIFY = 9   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1PATHGEOMETRY_TESSELLATE = 10   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1PATHGEOMETRY_COMBINEWITHGEOMETRY = 11   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1PATHGEOMETRY_OUTLINE = 12   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1PATHGEOMETRY_COMPUTEAREA = 13   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1PATHGEOMETRY_COMPUTELENGTH = 14   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1PATHGEOMETRY_COMPUTEPOINTATLENGTH = 15   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1PATHGEOMETRY_WIDEN = 16   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1PATHGEOMETRY_OPEN = 17   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1PATHGEOMETRY_STREAM = 18   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1PATHGEOMETRY_GETSEGMENTCOUNT = 19   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1PATHGEOMETRY_GETFIGURECOUNT = 20   ; 1 parameter(s) besides This

; --- ID2D1StrokeStyle : public ID2D1Resource  (d2d1.h)  13 slots  IID 2CD9069D-12E2-11DC-9FED-001143A055F9  [order cross-checked against the reference, after-iunknown convention] ---
Global Const $NOVA_IID_ID2D1STROKESTYLE = "2CD9069D-12E2-11DC-9FED-001143A055F9"   ; IID also present in the reference
Global Const $NOVA_VT_ID2D1STROKESTYLE_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1STROKESTYLE_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1STROKESTYLE_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1STROKESTYLE_GETFACTORY = 3   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1STROKESTYLE_GETSTARTCAP = 4   ; 0 parameter(s) besides This [BY-VALUE D2D1_CAP_STYLE : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1STROKESTYLE_GETENDCAP = 5   ; 0 parameter(s) besides This [BY-VALUE D2D1_CAP_STYLE : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1STROKESTYLE_GETDASHCAP = 6   ; 0 parameter(s) besides This [BY-VALUE D2D1_CAP_STYLE : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1STROKESTYLE_GETMITERLIMIT = 7   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1STROKESTYLE_GETLINEJOIN = 8   ; 0 parameter(s) besides This [BY-VALUE D2D1_LINE_JOIN : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1STROKESTYLE_GETDASHOFFSET = 9   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1STROKESTYLE_GETDASHSTYLE = 10   ; 0 parameter(s) besides This [BY-VALUE D2D1_DASH_STYLE : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1STROKESTYLE_GETDASHESCOUNT = 11   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1STROKESTYLE_GETDASHES = 12   ; 2 parameter(s) besides This

; --- ID2D1Factory : public IUnknown  (d2d1.h)  17 slots  IID 06152247-6F50-465A-9245-118BFD3B6007  [order cross-checked against the reference, after-iunknown convention] ---
Global Const $NOVA_IID_ID2D1FACTORY = "06152247-6F50-465A-9245-118BFD3B6007"   ; IID also present in the reference
Global Const $NOVA_VT_ID2D1FACTORY_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY_RELOADSYSTEMMETRICS = 3   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY_GETDESKTOPDPI = 4   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY_CREATERECTANGLEGEOMETRY = 5   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY_CREATEROUNDEDRECTANGLEGEOMETRY = 6   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY_CREATEELLIPSEGEOMETRY = 7   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY_CREATEGEOMETRYGROUP = 8   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY_CREATETRANSFORMEDGEOMETRY = 9   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY_CREATEPATHGEOMETRY = 10   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY_CREATESTROKESTYLE = 11   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY_CREATEDRAWINGSTATEBLOCK = 12   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY_CREATEWICBITMAPRENDERTARGET = 13   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY_CREATEHWNDRENDERTARGET = 14   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY_CREATEDXGISURFACERENDERTARGET = 15   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY_CREATEDCRENDERTARGET = 16   ; 2 parameter(s) besides This

; --- ID2D1GdiInteropRenderTarget : public IUnknown  (d2d1.h)  5 slots  IID E0DB51C3-6F77-4BAE-B3D5-E47509B35838  [order cross-checked against the reference, after-iunknown convention] ---
Global Const $NOVA_IID_ID2D1GDIINTEROPRENDERTARGET = "E0DB51C3-6F77-4BAE-B3D5-E47509B35838"   ; IID also present in the reference
Global Const $NOVA_VT_ID2D1GDIINTEROPRENDERTARGET_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GDIINTEROPRENDERTARGET_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GDIINTEROPRENDERTARGET_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GDIINTEROPRENDERTARGET_GETDC = 3   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GDIINTEROPRENDERTARGET_RELEASEDC = 4   ; 1 parameter(s) besides This

; --- ID2D1Mesh : public ID2D1Resource  (d2d1.h)  5 slots  IID 2CD906C2-12E2-11DC-9FED-001143A055F9  [order cross-checked against the reference, after-iunknown convention] ---
Global Const $NOVA_IID_ID2D1MESH = "2CD906C2-12E2-11DC-9FED-001143A055F9"   ; IID also present in the reference
Global Const $NOVA_VT_ID2D1MESH_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1MESH_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1MESH_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1MESH_GETFACTORY = 3   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1MESH_OPEN = 4   ; 1 parameter(s) besides This

; --- ID2D1TransformedGeometry : public ID2D1Geometry  (d2d1.h)  19 slots  IID 2CD906BB-12E2-11DC-9FED-001143A055F9  [order cross-checked against the reference, after-iunknown convention] ---
Global Const $NOVA_IID_ID2D1TRANSFORMEDGEOMETRY = "2CD906BB-12E2-11DC-9FED-001143A055F9"   ; IID also present in the reference
Global Const $NOVA_VT_ID2D1TRANSFORMEDGEOMETRY_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1TRANSFORMEDGEOMETRY_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1TRANSFORMEDGEOMETRY_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1TRANSFORMEDGEOMETRY_GETFACTORY = 3   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1TRANSFORMEDGEOMETRY_GETBOUNDS = 4   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1TRANSFORMEDGEOMETRY_GETWIDENEDBOUNDS = 5   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1TRANSFORMEDGEOMETRY_STROKECONTAINSPOINT = 6   ; 6 parameter(s) besides This
Global Const $NOVA_VT_ID2D1TRANSFORMEDGEOMETRY_FILLCONTAINSPOINT = 7   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1TRANSFORMEDGEOMETRY_COMPAREWITHGEOMETRY = 8   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1TRANSFORMEDGEOMETRY_SIMPLIFY = 9   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1TRANSFORMEDGEOMETRY_TESSELLATE = 10   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1TRANSFORMEDGEOMETRY_COMBINEWITHGEOMETRY = 11   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1TRANSFORMEDGEOMETRY_OUTLINE = 12   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1TRANSFORMEDGEOMETRY_COMPUTEAREA = 13   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1TRANSFORMEDGEOMETRY_COMPUTELENGTH = 14   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1TRANSFORMEDGEOMETRY_COMPUTEPOINTATLENGTH = 15   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1TRANSFORMEDGEOMETRY_WIDEN = 16   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1TRANSFORMEDGEOMETRY_GETSOURCEGEOMETRY = 17   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1TRANSFORMEDGEOMETRY_GETTRANSFORM = 18   ; 1 parameter(s) besides This

; --- ID2D1BitmapBrush : public ID2D1Brush  (d2d1.h)  16 slots  IID 2CD906AA-12E2-11DC-9FED-001143A055F9  [order cross-checked against the reference, after-iunknown convention] ---
Global Const $NOVA_IID_ID2D1BITMAPBRUSH = "2CD906AA-12E2-11DC-9FED-001143A055F9"   ; IID also present in the reference
Global Const $NOVA_VT_ID2D1BITMAPBRUSH_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1BITMAPBRUSH_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1BITMAPBRUSH_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1BITMAPBRUSH_GETFACTORY = 3   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1BITMAPBRUSH_SETOPACITY = 4   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1BITMAPBRUSH_SETTRANSFORM = 5   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1BITMAPBRUSH_GETOPACITY = 6   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1BITMAPBRUSH_GETTRANSFORM = 7   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1BITMAPBRUSH_SETEXTENDMODEX = 8   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1BITMAPBRUSH_SETEXTENDMODEY = 9   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1BITMAPBRUSH_SETINTERPOLATIONMODE = 10   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1BITMAPBRUSH_SETBITMAP = 11   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1BITMAPBRUSH_GETEXTENDMODEX = 12   ; 0 parameter(s) besides This [BY-VALUE D2D1_EXTEND_MODE : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1BITMAPBRUSH_GETEXTENDMODEY = 13   ; 0 parameter(s) besides This [BY-VALUE D2D1_EXTEND_MODE : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1BITMAPBRUSH_GETINTERPOLATIONMODE = 14   ; 0 parameter(s) besides This [BY-VALUE D2D1_BITMAP_INTERPOLATION_MODE : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1BITMAPBRUSH_GETBITMAP = 15   ; 1 parameter(s) besides This

; --- ID2D1LinearGradientBrush : public ID2D1Brush  (d2d1.h)  13 slots  IID 2CD906AB-12E2-11DC-9FED-001143A055F9  [order cross-checked against the reference, after-iunknown convention] ---
Global Const $NOVA_IID_ID2D1LINEARGRADIENTBRUSH = "2CD906AB-12E2-11DC-9FED-001143A055F9"   ; IID also present in the reference
Global Const $NOVA_VT_ID2D1LINEARGRADIENTBRUSH_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1LINEARGRADIENTBRUSH_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1LINEARGRADIENTBRUSH_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1LINEARGRADIENTBRUSH_GETFACTORY = 3   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1LINEARGRADIENTBRUSH_SETOPACITY = 4   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1LINEARGRADIENTBRUSH_SETTRANSFORM = 5   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1LINEARGRADIENTBRUSH_GETOPACITY = 6   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1LINEARGRADIENTBRUSH_GETTRANSFORM = 7   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1LINEARGRADIENTBRUSH_SETSTARTPOINT = 8   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1LINEARGRADIENTBRUSH_SETENDPOINT = 9   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1LINEARGRADIENTBRUSH_GETSTARTPOINT = 10   ; 0 parameter(s) besides This [BY-VALUE D2D1_POINT_2F : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1LINEARGRADIENTBRUSH_GETENDPOINT = 11   ; 0 parameter(s) besides This [BY-VALUE D2D1_POINT_2F : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1LINEARGRADIENTBRUSH_GETGRADIENTSTOPCOLLECTION = 12   ; 1 parameter(s) besides This

; --- ID2D1RadialGradientBrush : public ID2D1Brush  (d2d1.h)  17 slots  IID 2CD906AC-12E2-11DC-9FED-001143A055F9  [order cross-checked against the reference, after-iunknown convention] ---
Global Const $NOVA_IID_ID2D1RADIALGRADIENTBRUSH = "2CD906AC-12E2-11DC-9FED-001143A055F9"   ; IID also present in the reference
Global Const $NOVA_VT_ID2D1RADIALGRADIENTBRUSH_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RADIALGRADIENTBRUSH_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RADIALGRADIENTBRUSH_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RADIALGRADIENTBRUSH_GETFACTORY = 3   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RADIALGRADIENTBRUSH_SETOPACITY = 4   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RADIALGRADIENTBRUSH_SETTRANSFORM = 5   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RADIALGRADIENTBRUSH_GETOPACITY = 6   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RADIALGRADIENTBRUSH_GETTRANSFORM = 7   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RADIALGRADIENTBRUSH_SETCENTER = 8   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RADIALGRADIENTBRUSH_SETGRADIENTORIGINOFFSET = 9   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RADIALGRADIENTBRUSH_SETRADIUSX = 10   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RADIALGRADIENTBRUSH_SETRADIUSY = 11   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RADIALGRADIENTBRUSH_GETCENTER = 12   ; 0 parameter(s) besides This [BY-VALUE D2D1_POINT_2F : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1RADIALGRADIENTBRUSH_GETGRADIENTORIGINOFFSET = 13   ; 0 parameter(s) besides This [BY-VALUE D2D1_POINT_2F : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1RADIALGRADIENTBRUSH_GETRADIUSX = 14   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RADIALGRADIENTBRUSH_GETRADIUSY = 15   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RADIALGRADIENTBRUSH_GETGRADIENTSTOPCOLLECTION = 16   ; 1 parameter(s) besides This

; --- ID2D1RectangleGeometry : public ID2D1Geometry  (d2d1.h)  18 slots  IID 2CD906A2-12E2-11DC-9FED-001143A055F9  [order cross-checked against the reference, after-iunknown convention] ---
Global Const $NOVA_IID_ID2D1RECTANGLEGEOMETRY = "2CD906A2-12E2-11DC-9FED-001143A055F9"   ; IID also present in the reference
Global Const $NOVA_VT_ID2D1RECTANGLEGEOMETRY_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RECTANGLEGEOMETRY_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RECTANGLEGEOMETRY_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RECTANGLEGEOMETRY_GETFACTORY = 3   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RECTANGLEGEOMETRY_GETBOUNDS = 4   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RECTANGLEGEOMETRY_GETWIDENEDBOUNDS = 5   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RECTANGLEGEOMETRY_STROKECONTAINSPOINT = 6   ; 6 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RECTANGLEGEOMETRY_FILLCONTAINSPOINT = 7   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RECTANGLEGEOMETRY_COMPAREWITHGEOMETRY = 8   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RECTANGLEGEOMETRY_SIMPLIFY = 9   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RECTANGLEGEOMETRY_TESSELLATE = 10   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RECTANGLEGEOMETRY_COMBINEWITHGEOMETRY = 11   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RECTANGLEGEOMETRY_OUTLINE = 12   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RECTANGLEGEOMETRY_COMPUTEAREA = 13   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RECTANGLEGEOMETRY_COMPUTELENGTH = 14   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RECTANGLEGEOMETRY_COMPUTEPOINTATLENGTH = 15   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RECTANGLEGEOMETRY_WIDEN = 16   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1RECTANGLEGEOMETRY_GETRECT = 17   ; 1 parameter(s) besides This

; --- ID2D1RoundedRectangleGeometry : public ID2D1Geometry  (d2d1.h)  18 slots  IID 2CD906A3-12E2-11DC-9FED-001143A055F9  [order cross-checked against the reference, after-iunknown convention] ---
Global Const $NOVA_IID_ID2D1ROUNDEDRECTANGLEGEOMETRY = "2CD906A3-12E2-11DC-9FED-001143A055F9"   ; IID also present in the reference
Global Const $NOVA_VT_ID2D1ROUNDEDRECTANGLEGEOMETRY_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1ROUNDEDRECTANGLEGEOMETRY_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1ROUNDEDRECTANGLEGEOMETRY_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1ROUNDEDRECTANGLEGEOMETRY_GETFACTORY = 3   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1ROUNDEDRECTANGLEGEOMETRY_GETBOUNDS = 4   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1ROUNDEDRECTANGLEGEOMETRY_GETWIDENEDBOUNDS = 5   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1ROUNDEDRECTANGLEGEOMETRY_STROKECONTAINSPOINT = 6   ; 6 parameter(s) besides This
Global Const $NOVA_VT_ID2D1ROUNDEDRECTANGLEGEOMETRY_FILLCONTAINSPOINT = 7   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1ROUNDEDRECTANGLEGEOMETRY_COMPAREWITHGEOMETRY = 8   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1ROUNDEDRECTANGLEGEOMETRY_SIMPLIFY = 9   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1ROUNDEDRECTANGLEGEOMETRY_TESSELLATE = 10   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1ROUNDEDRECTANGLEGEOMETRY_COMBINEWITHGEOMETRY = 11   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1ROUNDEDRECTANGLEGEOMETRY_OUTLINE = 12   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1ROUNDEDRECTANGLEGEOMETRY_COMPUTEAREA = 13   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1ROUNDEDRECTANGLEGEOMETRY_COMPUTELENGTH = 14   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1ROUNDEDRECTANGLEGEOMETRY_COMPUTEPOINTATLENGTH = 15   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1ROUNDEDRECTANGLEGEOMETRY_WIDEN = 16   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1ROUNDEDRECTANGLEGEOMETRY_GETROUNDEDRECT = 17   ; 1 parameter(s) besides This

; --- ID2D1EllipseGeometry : public ID2D1Geometry  (d2d1.h)  18 slots  IID 2CD906A4-12E2-11DC-9FED-001143A055F9  [order cross-checked against the reference, after-iunknown convention] ---
Global Const $NOVA_IID_ID2D1ELLIPSEGEOMETRY = "2CD906A4-12E2-11DC-9FED-001143A055F9"   ; IID also present in the reference
Global Const $NOVA_VT_ID2D1ELLIPSEGEOMETRY_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1ELLIPSEGEOMETRY_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1ELLIPSEGEOMETRY_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1ELLIPSEGEOMETRY_GETFACTORY = 3   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1ELLIPSEGEOMETRY_GETBOUNDS = 4   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1ELLIPSEGEOMETRY_GETWIDENEDBOUNDS = 5   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1ELLIPSEGEOMETRY_STROKECONTAINSPOINT = 6   ; 6 parameter(s) besides This
Global Const $NOVA_VT_ID2D1ELLIPSEGEOMETRY_FILLCONTAINSPOINT = 7   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1ELLIPSEGEOMETRY_COMPAREWITHGEOMETRY = 8   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1ELLIPSEGEOMETRY_SIMPLIFY = 9   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1ELLIPSEGEOMETRY_TESSELLATE = 10   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1ELLIPSEGEOMETRY_COMBINEWITHGEOMETRY = 11   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1ELLIPSEGEOMETRY_OUTLINE = 12   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1ELLIPSEGEOMETRY_COMPUTEAREA = 13   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1ELLIPSEGEOMETRY_COMPUTELENGTH = 14   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1ELLIPSEGEOMETRY_COMPUTEPOINTATLENGTH = 15   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1ELLIPSEGEOMETRY_WIDEN = 16   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1ELLIPSEGEOMETRY_GETELLIPSE = 17   ; 1 parameter(s) besides This

; --- ID2D1GeometryGroup : public ID2D1Geometry  (d2d1.h)  20 slots  IID 2CD906A6-12E2-11DC-9FED-001143A055F9  [order cross-checked against the reference, after-iunknown convention] ---
Global Const $NOVA_IID_ID2D1GEOMETRYGROUP = "2CD906A6-12E2-11DC-9FED-001143A055F9"   ; IID also present in the reference
Global Const $NOVA_VT_ID2D1GEOMETRYGROUP_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GEOMETRYGROUP_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GEOMETRYGROUP_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GEOMETRYGROUP_GETFACTORY = 3   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GEOMETRYGROUP_GETBOUNDS = 4   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GEOMETRYGROUP_GETWIDENEDBOUNDS = 5   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GEOMETRYGROUP_STROKECONTAINSPOINT = 6   ; 6 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GEOMETRYGROUP_FILLCONTAINSPOINT = 7   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GEOMETRYGROUP_COMPAREWITHGEOMETRY = 8   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GEOMETRYGROUP_SIMPLIFY = 9   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GEOMETRYGROUP_TESSELLATE = 10   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GEOMETRYGROUP_COMBINEWITHGEOMETRY = 11   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GEOMETRYGROUP_OUTLINE = 12   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GEOMETRYGROUP_COMPUTEAREA = 13   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GEOMETRYGROUP_COMPUTELENGTH = 14   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GEOMETRYGROUP_COMPUTEPOINTATLENGTH = 15   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GEOMETRYGROUP_WIDEN = 16   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GEOMETRYGROUP_GETFILLMODE = 17   ; 0 parameter(s) besides This [BY-VALUE D2D1_FILL_MODE : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1GEOMETRYGROUP_GETSOURCEGEOMETRYCOUNT = 18   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GEOMETRYGROUP_GETSOURCEGEOMETRIES = 19   ; 2 parameter(s) besides This

; --- ID2D1DrawingStateBlock : public ID2D1Resource  (d2d1.h)  8 slots  IID 28506E39-EBF6-46A1-BB47-FD85565AB957  [order cross-checked against the reference, after-iunknown convention] ---
Global Const $NOVA_IID_ID2D1DRAWINGSTATEBLOCK = "28506E39-EBF6-46A1-BB47-FD85565AB957"   ; IID also present in the reference
Global Const $NOVA_VT_ID2D1DRAWINGSTATEBLOCK_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DRAWINGSTATEBLOCK_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DRAWINGSTATEBLOCK_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DRAWINGSTATEBLOCK_GETFACTORY = 3   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DRAWINGSTATEBLOCK_GETDESCRIPTION = 4   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DRAWINGSTATEBLOCK_SETDESCRIPTION = 5   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DRAWINGSTATEBLOCK_SETTEXTRENDERINGPARAMS = 6   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DRAWINGSTATEBLOCK_GETTEXTRENDERINGPARAMS = 7   ; 1 parameter(s) besides This

; --- ID2D1Properties : public IUnknown  (d2d1_1.h)  14 slots  IID 483473D7-CD46-4F9D-9D3A-3112AA80159D  [order cross-checked against the reference, after-iunknown convention] ---
Global Const $NOVA_IID_ID2D1PROPERTIES = "483473D7-CD46-4F9D-9D3A-3112AA80159D"   ; IID also present in the reference
Global Const $NOVA_VT_ID2D1PROPERTIES_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1PROPERTIES_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1PROPERTIES_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1PROPERTIES_GETPROPERTYCOUNT = 3   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1PROPERTIES_GETPROPERTYNAME = 4   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1PROPERTIES_GETPROPERTYNAMELENGTH = 5   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1PROPERTIES_GETTYPE = 6   ; 1 parameter(s) besides This [BY-VALUE D2D1_PROPERTY_TYPE : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1PROPERTIES_GETPROPERTYINDEX = 7   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1PROPERTIES_SETVALUEBYNAME = 8   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1PROPERTIES_SETVALUE = 9   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1PROPERTIES_GETVALUEBYNAME = 10   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1PROPERTIES_GETVALUE = 11   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1PROPERTIES_GETVALUESIZE = 12   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1PROPERTIES_GETSUBPROPERTIES = 13   ; 2 parameter(s) besides This

; --- ID2D1Factory1 : public ID2D1Factory  (d2d1_1.h)  27 slots  IID BB12D362-DAEE-4B9A-AA1D-14BA401CFA1F  [DIVERGENCE ref(after-iunknown) @15 : ref=CreateStrokeStyle1 ours=CreateStrokeStyle] ---
Global Const $NOVA_IID_ID2D1FACTORY1 = "BB12D362-DAEE-4B9A-AA1D-14BA401CFA1F"   ; IID also present in the reference
Global Const $NOVA_VT_ID2D1FACTORY1_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY1_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY1_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY1_RELOADSYSTEMMETRICS = 3   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY1_GETDESKTOPDPI = 4   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY1_CREATERECTANGLEGEOMETRY = 5   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY1_CREATEROUNDEDRECTANGLEGEOMETRY = 6   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY1_CREATEELLIPSEGEOMETRY = 7   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY1_CREATEGEOMETRYGROUP = 8   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY1_CREATETRANSFORMEDGEOMETRY = 9   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY1_CREATEPATHGEOMETRY = 10   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY1_CREATESTROKESTYLE = 11   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY1_CREATEDRAWINGSTATEBLOCK = 12   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY1_CREATEWICBITMAPRENDERTARGET = 13   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY1_CREATEHWNDRENDERTARGET = 14   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY1_CREATEDXGISURFACERENDERTARGET = 15   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY1_CREATEDCRENDERTARGET = 16   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY1_CREATEDEVICE = 17   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY1_CREATESTROKESTYLE__2 = 18   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY1_CREATEPATHGEOMETRY__2 = 19   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY1_CREATEDRAWINGSTATEBLOCK__2 = 20   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY1_CREATEGDIMETAFILE = 21   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY1_REGISTEREFFECTFROMSTREAM = 22   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY1_REGISTEREFFECTFROMSTRING = 23   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY1_UNREGISTEREFFECT = 24   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY1_GETREGISTEREDEFFECTS = 25   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY1_GETEFFECTPROPERTIES = 26   ; 2 parameter(s) besides This

; --- ID2D1Device : public ID2D1Resource  (d2d1_1.h)  9 slots  IID 47DD575D-AC05-4CDD-8049-9B02CD16F44C  [order cross-checked against the reference, after-iunknown convention] ---
Global Const $NOVA_IID_ID2D1DEVICE = "47DD575D-AC05-4CDD-8049-9B02CD16F44C"   ; IID also present in the reference
Global Const $NOVA_VT_ID2D1DEVICE_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICE_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICE_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICE_GETFACTORY = 3   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICE_CREATEDEVICECONTEXT = 4   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICE_CREATEPRINTCONTROL = 5   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICE_SETMAXIMUMTEXTUREMEMORY = 6   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICE_GETMAXIMUMTEXTUREMEMORY = 7   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICE_CLEARRESOURCES = 8   ; 1 parameter(s) besides This

; --- ID2D1DeviceContext : public ID2D1RenderTarget  (d2d1_1.h)  92 slots  IID E8F7FE7A-191C-466D-AD95-975678BDA998  [order cross-checked against the reference, own-only convention] ---
Global Const $NOVA_IID_ID2D1DEVICECONTEXT = "E8F7FE7A-191C-466D-AD95-975678BDA998"   ; IID also present in the reference
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_GETFACTORY = 3   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_CREATEBITMAP = 4   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_CREATEBITMAPFROMWICBITMAP = 5   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_CREATESHAREDBITMAP = 6   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_CREATEBITMAPBRUSH = 7   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_CREATESOLIDCOLORBRUSH = 8   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_CREATEGRADIENTSTOPCOLLECTION = 9   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_CREATELINEARGRADIENTBRUSH = 10   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_CREATERADIALGRADIENTBRUSH = 11   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_CREATECOMPATIBLERENDERTARGET = 12   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_CREATELAYER = 13   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_CREATEMESH = 14   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_DRAWLINE = 15   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_DRAWRECTANGLE = 16   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_FILLRECTANGLE = 17   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_DRAWROUNDEDRECTANGLE = 18   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_FILLROUNDEDRECTANGLE = 19   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_DRAWELLIPSE = 20   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_FILLELLIPSE = 21   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_DRAWGEOMETRY = 22   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_FILLGEOMETRY = 23   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_FILLMESH = 24   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_FILLOPACITYMASK = 25   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_DRAWBITMAP = 26   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_DRAWTEXT = 27   ; 7 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_DRAWTEXTLAYOUT = 28   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_DRAWGLYPHRUN = 29   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_SETTRANSFORM = 30   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_GETTRANSFORM = 31   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_SETANTIALIASMODE = 32   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_GETANTIALIASMODE = 33   ; 0 parameter(s) besides This [BY-VALUE D2D1_ANTIALIAS_MODE : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_SETTEXTANTIALIASMODE = 34   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_GETTEXTANTIALIASMODE = 35   ; 0 parameter(s) besides This [BY-VALUE D2D1_TEXT_ANTIALIAS_MODE : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_SETTEXTRENDERINGPARAMS = 36   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_GETTEXTRENDERINGPARAMS = 37   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_SETTAGS = 38   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_GETTAGS = 39   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_PUSHLAYER = 40   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_POPLAYER = 41   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_FLUSH = 42   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_SAVEDRAWINGSTATE = 43   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_RESTOREDRAWINGSTATE = 44   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_PUSHAXISALIGNEDCLIP = 45   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_POPAXISALIGNEDCLIP = 46   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_CLEAR = 47   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_BEGINDRAW = 48   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_ENDDRAW = 49   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_GETPIXELFORMAT = 50   ; 0 parameter(s) besides This [BY-VALUE D2D1_PIXEL_FORMAT : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_SETDPI = 51   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_GETDPI = 52   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_GETSIZE = 53   ; 0 parameter(s) besides This [BY-VALUE D2D1_SIZE_F : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_GETPIXELSIZE = 54   ; 0 parameter(s) besides This [BY-VALUE D2D1_SIZE_U : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_GETMAXIMUMBITMAPSIZE = 55   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_ISSUPPORTED = 56   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_CREATEBITMAP__2 = 57   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_CREATEBITMAPFROMWICBITMAP__2 = 58   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_CREATECOLORCONTEXT = 59   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_CREATECOLORCONTEXTFROMFILENAME = 60   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_CREATECOLORCONTEXTFROMWICCOLORCONTEXT = 61   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_CREATEBITMAPFROMDXGISURFACE = 62   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_CREATEEFFECT = 63   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_CREATEGRADIENTSTOPCOLLECTION__2 = 64   ; 8 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_CREATEIMAGEBRUSH = 65   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_CREATEBITMAPBRUSH__2 = 66   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_CREATECOMMANDLIST = 67   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_ISDXGIFORMATSUPPORTED = 68   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_ISBUFFERPRECISIONSUPPORTED = 69   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_GETIMAGELOCALBOUNDS = 70   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_GETIMAGEWORLDBOUNDS = 71   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_GETGLYPHRUNWORLDBOUNDS = 72   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_GETDEVICE = 73   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_SETTARGET = 74   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_GETTARGET = 75   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_SETRENDERINGCONTROLS = 76   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_GETRENDERINGCONTROLS = 77   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_SETPRIMITIVEBLEND = 78   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_GETPRIMITIVEBLEND = 79   ; 0 parameter(s) besides This [BY-VALUE D2D1_PRIMITIVE_BLEND : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_SETUNITMODE = 80   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_GETUNITMODE = 81   ; 0 parameter(s) besides This [BY-VALUE D2D1_UNIT_MODE : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_DRAWGLYPHRUN__2 = 82   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_DRAWIMAGE = 83   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_DRAWGDIMETAFILE = 84   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_DRAWBITMAP__2 = 85   ; 6 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_PUSHLAYER__2 = 86   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_INVALIDATEEFFECTINPUTRECTANGLE = 87   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_GETEFFECTINVALIDRECTANGLECOUNT = 88   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_GETEFFECTINVALIDRECTANGLES = 89   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_GETEFFECTREQUIREDINPUTRECTANGLES = 90   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT_FILLOPACITYMASK__2 = 91   ; 4 parameter(s) besides This

; --- ID2D1Bitmap1 : public ID2D1Bitmap  (d2d1_1.h)  16 slots  IID A898A84C-3873-4588-B08B-EBBF978DF041  [order cross-checked against the reference, after-iunknown convention] ---
Global Const $NOVA_IID_ID2D1BITMAP1 = "A898A84C-3873-4588-B08B-EBBF978DF041"   ; IID also present in the reference
Global Const $NOVA_VT_ID2D1BITMAP1_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1BITMAP1_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1BITMAP1_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1BITMAP1_GETFACTORY = 3   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1BITMAP1_GETSIZE = 4   ; 0 parameter(s) besides This [BY-VALUE D2D1_SIZE_F : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1BITMAP1_GETPIXELSIZE = 5   ; 0 parameter(s) besides This [BY-VALUE D2D1_SIZE_U : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1BITMAP1_GETPIXELFORMAT = 6   ; 0 parameter(s) besides This [BY-VALUE D2D1_PIXEL_FORMAT : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1BITMAP1_GETDPI = 7   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1BITMAP1_COPYFROMBITMAP = 8   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1BITMAP1_COPYFROMRENDERTARGET = 9   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1BITMAP1_COPYFROMMEMORY = 10   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1BITMAP1_GETCOLORCONTEXT = 11   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1BITMAP1_GETOPTIONS = 12   ; 0 parameter(s) besides This [BY-VALUE D2D1_BITMAP_OPTIONS : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1BITMAP1_GETSURFACE = 13   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1BITMAP1_MAP = 14   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1BITMAP1_UNMAP = 15   ; 0 parameter(s) besides This

; --- ID2D1ImageBrush : public ID2D1Brush  (d2d1_1.h)  18 slots  IID FE9E984D-3F95-407C-B5DB-CB94D4E8F87C  [order cross-checked against the reference, after-iunknown convention] ---
Global Const $NOVA_IID_ID2D1IMAGEBRUSH = "FE9E984D-3F95-407C-B5DB-CB94D4E8F87C"   ; IID also present in the reference
Global Const $NOVA_VT_ID2D1IMAGEBRUSH_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1IMAGEBRUSH_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1IMAGEBRUSH_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1IMAGEBRUSH_GETFACTORY = 3   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1IMAGEBRUSH_SETOPACITY = 4   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1IMAGEBRUSH_SETTRANSFORM = 5   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1IMAGEBRUSH_GETOPACITY = 6   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1IMAGEBRUSH_GETTRANSFORM = 7   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1IMAGEBRUSH_SETIMAGE = 8   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1IMAGEBRUSH_SETEXTENDMODEX = 9   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1IMAGEBRUSH_SETEXTENDMODEY = 10   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1IMAGEBRUSH_SETINTERPOLATIONMODE = 11   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1IMAGEBRUSH_SETSOURCERECTANGLE = 12   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1IMAGEBRUSH_GETIMAGE = 13   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1IMAGEBRUSH_GETEXTENDMODEX = 14   ; 0 parameter(s) besides This [BY-VALUE D2D1_EXTEND_MODE : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1IMAGEBRUSH_GETEXTENDMODEY = 15   ; 0 parameter(s) besides This [BY-VALUE D2D1_EXTEND_MODE : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1IMAGEBRUSH_GETINTERPOLATIONMODE = 16   ; 0 parameter(s) besides This [BY-VALUE D2D1_INTERPOLATION_MODE : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1IMAGEBRUSH_GETSOURCERECTANGLE = 17   ; 1 parameter(s) besides This

; --- ID2D1Effect : public ID2D1Properties  (d2d1_1.h)  19 slots  IID 28211A43-7D89-476F-8181-2D6159B220AD  [order cross-checked against the reference, after-iunknown convention] ---
Global Const $NOVA_IID_ID2D1EFFECT = "28211A43-7D89-476F-8181-2D6159B220AD"   ; IID also present in the reference
Global Const $NOVA_VT_ID2D1EFFECT_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1EFFECT_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1EFFECT_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1EFFECT_GETPROPERTYCOUNT = 3   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1EFFECT_GETPROPERTYNAME = 4   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1EFFECT_GETPROPERTYNAMELENGTH = 5   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1EFFECT_GETTYPE = 6   ; 1 parameter(s) besides This [BY-VALUE D2D1_PROPERTY_TYPE : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1EFFECT_GETPROPERTYINDEX = 7   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1EFFECT_SETVALUEBYNAME = 8   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1EFFECT_SETVALUE = 9   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1EFFECT_GETVALUEBYNAME = 10   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1EFFECT_GETVALUE = 11   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1EFFECT_GETVALUESIZE = 12   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1EFFECT_GETSUBPROPERTIES = 13   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1EFFECT_SETINPUT = 14   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1EFFECT_SETINPUTCOUNT = 15   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1EFFECT_GETINPUT = 16   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1EFFECT_GETINPUTCOUNT = 17   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1EFFECT_GETOUTPUT = 18   ; 1 parameter(s) besides This

; --- ID2D1CommandSink : public IUnknown  (d2d1_1.h)  28 slots  IID 54D7898A-A061-40A7-BEC7-E465BCBA2C4F  [order cross-checked against the reference, after-iunknown convention] ---
Global Const $NOVA_IID_ID2D1COMMANDSINK = "54D7898A-A061-40A7-BEC7-E465BCBA2C4F"   ; IID also present in the reference
Global Const $NOVA_VT_ID2D1COMMANDSINK_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1COMMANDSINK_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1COMMANDSINK_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1COMMANDSINK_BEGINDRAW = 3   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1COMMANDSINK_ENDDRAW = 4   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1COMMANDSINK_SETANTIALIASMODE = 5   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1COMMANDSINK_SETTAGS = 6   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1COMMANDSINK_SETTEXTANTIALIASMODE = 7   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1COMMANDSINK_SETTEXTRENDERINGPARAMS = 8   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1COMMANDSINK_SETTRANSFORM = 9   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1COMMANDSINK_SETPRIMITIVEBLEND = 10   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1COMMANDSINK_SETUNITMODE = 11   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1COMMANDSINK_CLEAR = 12   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1COMMANDSINK_DRAWGLYPHRUN = 13   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1COMMANDSINK_DRAWLINE = 14   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1COMMANDSINK_DRAWGEOMETRY = 15   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1COMMANDSINK_DRAWRECTANGLE = 16   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1COMMANDSINK_DRAWBITMAP = 17   ; 6 parameter(s) besides This
Global Const $NOVA_VT_ID2D1COMMANDSINK_DRAWIMAGE = 18   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1COMMANDSINK_DRAWGDIMETAFILE = 19   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1COMMANDSINK_FILLMESH = 20   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1COMMANDSINK_FILLOPACITYMASK = 21   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1COMMANDSINK_FILLGEOMETRY = 22   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1COMMANDSINK_FILLRECTANGLE = 23   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1COMMANDSINK_PUSHAXISALIGNEDCLIP = 24   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1COMMANDSINK_PUSHLAYER = 25   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1COMMANDSINK_POPAXISALIGNEDCLIP = 26   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1COMMANDSINK_POPLAYER = 27   ; 0 parameter(s) besides This

; --- ID2D1CommandList : public ID2D1Image  (d2d1_1.h)  6 slots  IID B4F34A19-2383-4D76-94F6-EC343657C3DC  [order cross-checked against the reference, after-iunknown convention] ---
Global Const $NOVA_IID_ID2D1COMMANDLIST = "B4F34A19-2383-4D76-94F6-EC343657C3DC"   ; IID also present in the reference
Global Const $NOVA_VT_ID2D1COMMANDLIST_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1COMMANDLIST_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1COMMANDLIST_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1COMMANDLIST_GETFACTORY = 3   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1COMMANDLIST_STREAM = 4   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1COMMANDLIST_CLOSE = 5   ; 0 parameter(s) besides This

; --- ID2D1StrokeStyle1 : public ID2D1StrokeStyle  (d2d1_1.h)  14 slots  IID 10A72A66-E91C-43F4-993F-DDF4B82B0B4A  [order cross-checked against the reference, after-iunknown convention] ---
Global Const $NOVA_IID_ID2D1STROKESTYLE1 = "10A72A66-E91C-43F4-993F-DDF4B82B0B4A"   ; IID also present in the reference
Global Const $NOVA_VT_ID2D1STROKESTYLE1_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1STROKESTYLE1_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1STROKESTYLE1_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1STROKESTYLE1_GETFACTORY = 3   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1STROKESTYLE1_GETSTARTCAP = 4   ; 0 parameter(s) besides This [BY-VALUE D2D1_CAP_STYLE : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1STROKESTYLE1_GETENDCAP = 5   ; 0 parameter(s) besides This [BY-VALUE D2D1_CAP_STYLE : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1STROKESTYLE1_GETDASHCAP = 6   ; 0 parameter(s) besides This [BY-VALUE D2D1_CAP_STYLE : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1STROKESTYLE1_GETMITERLIMIT = 7   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1STROKESTYLE1_GETLINEJOIN = 8   ; 0 parameter(s) besides This [BY-VALUE D2D1_LINE_JOIN : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1STROKESTYLE1_GETDASHOFFSET = 9   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1STROKESTYLE1_GETDASHSTYLE = 10   ; 0 parameter(s) besides This [BY-VALUE D2D1_DASH_STYLE : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1STROKESTYLE1_GETDASHESCOUNT = 11   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1STROKESTYLE1_GETDASHES = 12   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1STROKESTYLE1_GETSTROKETRANSFORMTYPE = 13   ; 0 parameter(s) besides This [BY-VALUE D2D1_STROKE_TRANSFORM_TYPE : struct returned, x86 ABI = hidden buffer]

; --- ID2D1GradientStopCollection1 : public ID2D1GradientStopCollection  (d2d1_1.h)  13 slots  IID AE1572F4-5DD0-4777-998B-9279472AE63B  [order cross-checked against the reference, after-iunknown convention] ---
Global Const $NOVA_IID_ID2D1GRADIENTSTOPCOLLECTION1 = "AE1572F4-5DD0-4777-998B-9279472AE63B"   ; IID also present in the reference
Global Const $NOVA_VT_ID2D1GRADIENTSTOPCOLLECTION1_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GRADIENTSTOPCOLLECTION1_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GRADIENTSTOPCOLLECTION1_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GRADIENTSTOPCOLLECTION1_GETFACTORY = 3   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GRADIENTSTOPCOLLECTION1_GETGRADIENTSTOPCOUNT = 4   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GRADIENTSTOPCOLLECTION1_GETGRADIENTSTOPS = 5   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GRADIENTSTOPCOLLECTION1_GETCOLORINTERPOLATIONGAMMA = 6   ; 0 parameter(s) besides This [BY-VALUE D2D1_GAMMA : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1GRADIENTSTOPCOLLECTION1_GETEXTENDMODE = 7   ; 0 parameter(s) besides This [BY-VALUE D2D1_EXTEND_MODE : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1GRADIENTSTOPCOLLECTION1_GETGRADIENTSTOPS1 = 8   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GRADIENTSTOPCOLLECTION1_GETPREINTERPOLATIONSPACE = 9   ; 0 parameter(s) besides This [BY-VALUE D2D1_COLOR_SPACE : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1GRADIENTSTOPCOLLECTION1_GETPOSTINTERPOLATIONSPACE = 10   ; 0 parameter(s) besides This [BY-VALUE D2D1_COLOR_SPACE : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1GRADIENTSTOPCOLLECTION1_GETBUFFERPRECISION = 11   ; 0 parameter(s) besides This [BY-VALUE D2D1_BUFFER_PRECISION : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1GRADIENTSTOPCOLLECTION1_GETCOLORINTERPOLATIONMODE = 12   ; 0 parameter(s) besides This [BY-VALUE D2D1_COLOR_INTERPOLATION_MODE : struct returned, x86 ABI = hidden buffer]

; --- ID2D1ColorContext : public ID2D1Resource  (d2d1_1.h)  7 slots  IID 1C4820BB-5771-4518-A581-2FE4DD0EC657  [order cross-checked against the reference, after-iunknown convention] ---
Global Const $NOVA_IID_ID2D1COLORCONTEXT = "1C4820BB-5771-4518-A581-2FE4DD0EC657"   ; IID also present in the reference
Global Const $NOVA_VT_ID2D1COLORCONTEXT_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1COLORCONTEXT_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1COLORCONTEXT_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1COLORCONTEXT_GETFACTORY = 3   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1COLORCONTEXT_GETCOLORSPACE = 4   ; 0 parameter(s) besides This [BY-VALUE D2D1_COLOR_SPACE : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1COLORCONTEXT_GETPROFILESIZE = 5   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1COLORCONTEXT_GETPROFILE = 6   ; 2 parameter(s) besides This

; --- IDXGIObject : public IUnknown  (dxgi.h)  7 slots  IID AEC22FB8-76F3-4639-9BE0-28EB43A67A2E ---
Global Const $NOVA_IID_IDXGIOBJECT = "AEC22FB8-76F3-4639-9BE0-28EB43A67A2E"
Global Const $NOVA_VT_IDXGIOBJECT_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIOBJECT_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDXGIOBJECT_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDXGIOBJECT_SETPRIVATEDATA = 3   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGIOBJECT_SETPRIVATEDATAINTERFACE = 4   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIOBJECT_GETPRIVATEDATA = 5   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGIOBJECT_GETPARENT = 6   ; 2 parameter(s) besides This

; --- IDXGIDeviceSubObject : public IDXGIObject  (dxgi.h)  8 slots  IID 3D3E0379-F9DE-4D58-BB6C-18D62992F1A6 ---
Global Const $NOVA_IID_IDXGIDEVICESUBOBJECT = "3D3E0379-F9DE-4D58-BB6C-18D62992F1A6"
Global Const $NOVA_VT_IDXGIDEVICESUBOBJECT_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICESUBOBJECT_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICESUBOBJECT_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICESUBOBJECT_SETPRIVATEDATA = 3   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICESUBOBJECT_SETPRIVATEDATAINTERFACE = 4   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICESUBOBJECT_GETPRIVATEDATA = 5   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICESUBOBJECT_GETPARENT = 6   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICESUBOBJECT_GETDEVICE = 7   ; 2 parameter(s) besides This

; --- IDXGIResource : public IDXGIDeviceSubObject  (dxgi.h)  12 slots  IID 035F3AB4-482E-4E50-B41F-8A7F8BD8960B ---
Global Const $NOVA_IID_IDXGIRESOURCE = "035F3AB4-482E-4E50-B41F-8A7F8BD8960B"
Global Const $NOVA_VT_IDXGIRESOURCE_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIRESOURCE_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDXGIRESOURCE_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDXGIRESOURCE_SETPRIVATEDATA = 3   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGIRESOURCE_SETPRIVATEDATAINTERFACE = 4   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIRESOURCE_GETPRIVATEDATA = 5   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGIRESOURCE_GETPARENT = 6   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIRESOURCE_GETDEVICE = 7   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIRESOURCE_GETSHAREDHANDLE = 8   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGIRESOURCE_GETUSAGE = 9   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGIRESOURCE_SETEVICTIONPRIORITY = 10   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGIRESOURCE_GETEVICTIONPRIORITY = 11   ; 1 parameter(s) besides This

; --- IDXGISurface : public IDXGIDeviceSubObject  (dxgi.h)  11 slots  IID CAFCB56C-6AC3-4889-BF47-9E23BBD260EC ---
Global Const $NOVA_IID_IDXGISURFACE = "CAFCB56C-6AC3-4889-BF47-9E23BBD260EC"   ; IID also present in the reference
Global Const $NOVA_VT_IDXGISURFACE_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGISURFACE_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDXGISURFACE_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDXGISURFACE_SETPRIVATEDATA = 3   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGISURFACE_SETPRIVATEDATAINTERFACE = 4   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGISURFACE_GETPRIVATEDATA = 5   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGISURFACE_GETPARENT = 6   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGISURFACE_GETDEVICE = 7   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGISURFACE_GETDESC = 8   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGISURFACE_MAP = 9   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGISURFACE_UNMAP = 10   ; 0 parameter(s) besides This

; --- IDXGISurface1 : public IDXGISurface  (dxgi.h)  13 slots  IID 4AE63092-6327-4C1B-80AE-BFE12EA32B86 ---
Global Const $NOVA_IID_IDXGISURFACE1 = "4AE63092-6327-4C1B-80AE-BFE12EA32B86"
Global Const $NOVA_VT_IDXGISURFACE1_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGISURFACE1_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDXGISURFACE1_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDXGISURFACE1_SETPRIVATEDATA = 3   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGISURFACE1_SETPRIVATEDATAINTERFACE = 4   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGISURFACE1_GETPRIVATEDATA = 5   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGISURFACE1_GETPARENT = 6   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGISURFACE1_GETDEVICE = 7   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGISURFACE1_GETDESC = 8   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGISURFACE1_MAP = 9   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGISURFACE1_UNMAP = 10   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDXGISURFACE1_GETDC = 11   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGISURFACE1_RELEASEDC = 12   ; 1 parameter(s) besides This

; --- IDXGIAdapter : public IDXGIObject  (dxgi.h)  10 slots  IID 2411E7E1-12AC-4CCF-BD14-9798E8534DC0  [order cross-checked against the reference, after-iunknown convention] ---
Global Const $NOVA_IID_IDXGIADAPTER = "2411E7E1-12AC-4CCF-BD14-9798E8534DC0"   ; IID also present in the reference
Global Const $NOVA_VT_IDXGIADAPTER_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIADAPTER_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDXGIADAPTER_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDXGIADAPTER_SETPRIVATEDATA = 3   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGIADAPTER_SETPRIVATEDATAINTERFACE = 4   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIADAPTER_GETPRIVATEDATA = 5   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGIADAPTER_GETPARENT = 6   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIADAPTER_ENUMOUTPUTS = 7   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIADAPTER_GETDESC = 8   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGIADAPTER_CHECKINTERFACESUPPORT = 9   ; 2 parameter(s) besides This

; --- IDXGIAdapter1 : public IDXGIAdapter  (dxgi.h)  11 slots  IID 29038F61-3839-4626-91FD-086879011A05 ---
Global Const $NOVA_IID_IDXGIADAPTER1 = "29038F61-3839-4626-91FD-086879011A05"
Global Const $NOVA_VT_IDXGIADAPTER1_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIADAPTER1_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDXGIADAPTER1_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDXGIADAPTER1_SETPRIVATEDATA = 3   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGIADAPTER1_SETPRIVATEDATAINTERFACE = 4   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIADAPTER1_GETPRIVATEDATA = 5   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGIADAPTER1_GETPARENT = 6   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIADAPTER1_ENUMOUTPUTS = 7   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIADAPTER1_GETDESC = 8   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGIADAPTER1_CHECKINTERFACESUPPORT = 9   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIADAPTER1_GETDESC1 = 10   ; 1 parameter(s) besides This

; --- IDXGIDevice : public IDXGIObject  (dxgi.h)  12 slots  IID 54EC77FA-1377-44E6-8C32-88FD5F44C84C ---
Global Const $NOVA_IID_IDXGIDEVICE = "54EC77FA-1377-44E6-8C32-88FD5F44C84C"
Global Const $NOVA_VT_IDXGIDEVICE_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE_SETPRIVATEDATA = 3   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE_SETPRIVATEDATAINTERFACE = 4   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE_GETPRIVATEDATA = 5   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE_GETPARENT = 6   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE_GETADAPTER = 7   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE_CREATESURFACE = 8   ; 5 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE_QUERYRESOURCERESIDENCY = 9   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE_SETGPUTHREADPRIORITY = 10   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE_GETGPUTHREADPRIORITY = 11   ; 1 parameter(s) besides This

; --- IDXGIDevice1 : public IDXGIDevice  (dxgi.h)  14 slots  IID 77DB970F-6276-48BA-BA28-070143B4392C  [order cross-checked against the reference, after-iunknown convention] ---
Global Const $NOVA_IID_IDXGIDEVICE1 = "77DB970F-6276-48BA-BA28-070143B4392C"   ; IID also present in the reference
Global Const $NOVA_VT_IDXGIDEVICE1_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE1_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE1_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE1_SETPRIVATEDATA = 3   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE1_SETPRIVATEDATAINTERFACE = 4   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE1_GETPRIVATEDATA = 5   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE1_GETPARENT = 6   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE1_GETADAPTER = 7   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE1_CREATESURFACE = 8   ; 5 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE1_QUERYRESOURCERESIDENCY = 9   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE1_SETGPUTHREADPRIORITY = 10   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE1_GETGPUTHREADPRIORITY = 11   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE1_SETMAXIMUMFRAMELATENCY = 12   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE1_GETMAXIMUMFRAMELATENCY = 13   ; 1 parameter(s) besides This

; --- IDXGIDevice2 : public IDXGIDevice1  (dxgi1_2.h)  17 slots  IID 05008617-FBFD-4051-A790-144884B4F6A9 ---
Global Const $NOVA_IID_IDXGIDEVICE2 = "05008617-FBFD-4051-A790-144884B4F6A9"
Global Const $NOVA_VT_IDXGIDEVICE2_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE2_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE2_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE2_SETPRIVATEDATA = 3   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE2_SETPRIVATEDATAINTERFACE = 4   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE2_GETPRIVATEDATA = 5   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE2_GETPARENT = 6   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE2_GETADAPTER = 7   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE2_CREATESURFACE = 8   ; 5 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE2_QUERYRESOURCERESIDENCY = 9   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE2_SETGPUTHREADPRIORITY = 10   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE2_GETGPUTHREADPRIORITY = 11   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE2_SETMAXIMUMFRAMELATENCY = 12   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE2_GETMAXIMUMFRAMELATENCY = 13   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE2_OFFERRESOURCES = 14   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE2_RECLAIMRESOURCES = 15   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE2_ENQUEUESETEVENT = 16   ; 1 parameter(s) besides This

; --- IDXGISwapChain : public IDXGIDeviceSubObject  (dxgi.h)  18 slots  IID 310D36A0-D2E7-4C0A-AA04-6A9D23B8886A  [order cross-checked against the reference, after-iunknown convention] ---
Global Const $NOVA_IID_IDXGISWAPCHAIN = "310D36A0-D2E7-4C0A-AA04-6A9D23B8886A"   ; IID also present in the reference
Global Const $NOVA_VT_IDXGISWAPCHAIN_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN_SETPRIVATEDATA = 3   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN_SETPRIVATEDATAINTERFACE = 4   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN_GETPRIVATEDATA = 5   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN_GETPARENT = 6   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN_GETDEVICE = 7   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN_PRESENT = 8   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN_GETBUFFER = 9   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN_SETFULLSCREENSTATE = 10   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN_GETFULLSCREENSTATE = 11   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN_GETDESC = 12   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN_RESIZEBUFFERS = 13   ; 5 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN_RESIZETARGET = 14   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN_GETCONTAININGOUTPUT = 15   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN_GETFRAMESTATISTICS = 16   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN_GETLASTPRESENTCOUNT = 17   ; 1 parameter(s) besides This

; --- IDXGISwapChain1 : public IDXGISwapChain  (dxgi1_2.h)  29 slots  IID 790A45F7-0D42-4876-983A-0A55CFE6F4AA ---
Global Const $NOVA_IID_IDXGISWAPCHAIN1 = "790A45F7-0D42-4876-983A-0A55CFE6F4AA"
Global Const $NOVA_VT_IDXGISWAPCHAIN1_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN1_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN1_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN1_SETPRIVATEDATA = 3   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN1_SETPRIVATEDATAINTERFACE = 4   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN1_GETPRIVATEDATA = 5   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN1_GETPARENT = 6   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN1_GETDEVICE = 7   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN1_PRESENT = 8   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN1_GETBUFFER = 9   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN1_SETFULLSCREENSTATE = 10   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN1_GETFULLSCREENSTATE = 11   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN1_GETDESC = 12   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN1_RESIZEBUFFERS = 13   ; 5 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN1_RESIZETARGET = 14   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN1_GETCONTAININGOUTPUT = 15   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN1_GETFRAMESTATISTICS = 16   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN1_GETLASTPRESENTCOUNT = 17   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN1_GETDESC1 = 18   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN1_GETFULLSCREENDESC = 19   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN1_GETHWND = 20   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN1_GETCOREWINDOW = 21   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN1_PRESENT1 = 22   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN1_ISTEMPORARYMONOSUPPORTED = 23   ; 0 parameter(s) besides This [BY-VALUE WINBOOL : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_IDXGISWAPCHAIN1_GETRESTRICTTOOUTPUT = 24   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN1_SETBACKGROUNDCOLOR = 25   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN1_GETBACKGROUNDCOLOR = 26   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN1_SETROTATION = 27   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN1_GETROTATION = 28   ; 1 parameter(s) besides This

; --- IDXGIFactory : public IDXGIObject  (dxgi.h)  12 slots  IID 7B7166EC-21C7-44AE-B21A-C9AE321AE369 ---
Global Const $NOVA_IID_IDXGIFACTORY = "7B7166EC-21C7-44AE-B21A-C9AE321AE369"
Global Const $NOVA_VT_IDXGIFACTORY_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY_SETPRIVATEDATA = 3   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY_SETPRIVATEDATAINTERFACE = 4   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY_GETPRIVATEDATA = 5   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY_GETPARENT = 6   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY_ENUMADAPTERS = 7   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY_MAKEWINDOWASSOCIATION = 8   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY_GETWINDOWASSOCIATION = 9   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY_CREATESWAPCHAIN = 10   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY_CREATESOFTWAREADAPTER = 11   ; 2 parameter(s) besides This

; --- IDXGIFactory1 : public IDXGIFactory  (dxgi.h)  14 slots  IID 770AAE78-F26F-4DBA-A829-253C83D1B387  [order cross-checked against the reference, after-iunknown convention] ---
Global Const $NOVA_IID_IDXGIFACTORY1 = "770AAE78-F26F-4DBA-A829-253C83D1B387"
Global Const $NOVA_VT_IDXGIFACTORY1_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY1_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY1_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY1_SETPRIVATEDATA = 3   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY1_SETPRIVATEDATAINTERFACE = 4   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY1_GETPRIVATEDATA = 5   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY1_GETPARENT = 6   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY1_ENUMADAPTERS = 7   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY1_MAKEWINDOWASSOCIATION = 8   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY1_GETWINDOWASSOCIATION = 9   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY1_CREATESWAPCHAIN = 10   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY1_CREATESOFTWAREADAPTER = 11   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY1_ENUMADAPTERS1 = 12   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY1_ISCURRENT = 13   ; 0 parameter(s) besides This [BY-VALUE WINBOOL : struct returned, x86 ABI = hidden buffer]

; --- IDXGIFactory2 : public IDXGIFactory1  (dxgi1_2.h)  25 slots  IID 50C83A1C-E072-4C48-87B0-3630FA36A6D0  [DIVERGENCE ref(after-iunknown) @17 : ref=RegisterOcclusionStatusWindow ours=UnregisterStereoStatus] ---
Global Const $NOVA_IID_IDXGIFACTORY2 = "50C83A1C-E072-4C48-87B0-3630FA36A6D0"   ; IID also present in the reference
Global Const $NOVA_VT_IDXGIFACTORY2_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY2_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY2_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY2_SETPRIVATEDATA = 3   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY2_SETPRIVATEDATAINTERFACE = 4   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY2_GETPRIVATEDATA = 5   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY2_GETPARENT = 6   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY2_ENUMADAPTERS = 7   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY2_MAKEWINDOWASSOCIATION = 8   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY2_GETWINDOWASSOCIATION = 9   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY2_CREATESWAPCHAIN = 10   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY2_CREATESOFTWAREADAPTER = 11   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY2_ENUMADAPTERS1 = 12   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY2_ISCURRENT = 13   ; 0 parameter(s) besides This [BY-VALUE WINBOOL : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_IDXGIFACTORY2_ISWINDOWEDSTEREOENABLED = 14   ; 0 parameter(s) besides This [BY-VALUE WINBOOL : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_IDXGIFACTORY2_CREATESWAPCHAINFORHWND = 15   ; 6 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY2_CREATESWAPCHAINFORCOREWINDOW = 16   ; 5 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY2_GETSHAREDRESOURCEADAPTERLUID = 17   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY2_REGISTERSTEREOSTATUSWINDOW = 18   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY2_REGISTERSTEREOSTATUSEVENT = 19   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY2_UNREGISTERSTEREOSTATUS = 20   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY2_REGISTEROCCLUSIONSTATUSWINDOW = 21   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY2_REGISTEROCCLUSIONSTATUSEVENT = 22   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY2_UNREGISTEROCCLUSIONSTATUS = 23   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY2_CREATESWAPCHAINFORCOMPOSITION = 24   ; 4 parameter(s) besides This

; --- ID3D11DeviceChild : public IUnknown  (d3d11.h)  7 slots  IID 1841E5C8-16B0-489B-BCC8-44CFB0D5DEAE ---
Global Const $NOVA_IID_ID3D11DEVICECHILD = "1841E5C8-16B0-489B-BCC8-44CFB0D5DEAE"
Global Const $NOVA_VT_ID3D11DEVICECHILD_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECHILD_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECHILD_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECHILD_GETDEVICE = 3   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECHILD_GETPRIVATEDATA = 4   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECHILD_SETPRIVATEDATA = 5   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECHILD_SETPRIVATEDATAINTERFACE = 6   ; 2 parameter(s) besides This

; --- ID3D11Resource : public ID3D11DeviceChild  (d3d11.h)  10 slots  IID DC8E63F3-D12B-4952-B47B-5E45026A862D ---
Global Const $NOVA_IID_ID3D11RESOURCE = "DC8E63F3-D12B-4952-B47B-5E45026A862D"
Global Const $NOVA_VT_ID3D11RESOURCE_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11RESOURCE_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID3D11RESOURCE_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID3D11RESOURCE_GETDEVICE = 3   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11RESOURCE_GETPRIVATEDATA = 4   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11RESOURCE_SETPRIVATEDATA = 5   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11RESOURCE_SETPRIVATEDATAINTERFACE = 6   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11RESOURCE_GETTYPE = 7   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11RESOURCE_SETEVICTIONPRIORITY = 8   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11RESOURCE_GETEVICTIONPRIORITY = 9   ; 0 parameter(s) besides This

; --- ID3D11Texture2D : public ID3D11Resource  (d3d11.h)  11 slots  IID 6F15AAF2-D208-4E89-9AB4-489535D34F9C ---
Global Const $NOVA_IID_ID3D11TEXTURE2D = "6F15AAF2-D208-4E89-9AB4-489535D34F9C"   ; IID also present in the reference
Global Const $NOVA_VT_ID3D11TEXTURE2D_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11TEXTURE2D_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID3D11TEXTURE2D_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID3D11TEXTURE2D_GETDEVICE = 3   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11TEXTURE2D_GETPRIVATEDATA = 4   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11TEXTURE2D_SETPRIVATEDATA = 5   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11TEXTURE2D_SETPRIVATEDATAINTERFACE = 6   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11TEXTURE2D_GETTYPE = 7   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11TEXTURE2D_SETEVICTIONPRIORITY = 8   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11TEXTURE2D_GETEVICTIONPRIORITY = 9   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID3D11TEXTURE2D_GETDESC = 10   ; 1 parameter(s) besides This

; --- ID3D11Texture1D : public ID3D11Resource  (d3d11.h)  11 slots  IID F8FB5C27-C6B3-4F75-A4C8-439AF2EF564C ---
Global Const $NOVA_IID_ID3D11TEXTURE1D = "F8FB5C27-C6B3-4F75-A4C8-439AF2EF564C"
Global Const $NOVA_VT_ID3D11TEXTURE1D_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11TEXTURE1D_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID3D11TEXTURE1D_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID3D11TEXTURE1D_GETDEVICE = 3   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11TEXTURE1D_GETPRIVATEDATA = 4   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11TEXTURE1D_SETPRIVATEDATA = 5   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11TEXTURE1D_SETPRIVATEDATAINTERFACE = 6   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11TEXTURE1D_GETTYPE = 7   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11TEXTURE1D_SETEVICTIONPRIORITY = 8   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11TEXTURE1D_GETEVICTIONPRIORITY = 9   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID3D11TEXTURE1D_GETDESC = 10   ; 1 parameter(s) besides This

; --- ID3D11Texture3D : public ID3D11Resource  (d3d11.h)  11 slots  IID 037E866E-F56D-4357-A8AF-9DABBE6E250E ---
Global Const $NOVA_IID_ID3D11TEXTURE3D = "037E866E-F56D-4357-A8AF-9DABBE6E250E"
Global Const $NOVA_VT_ID3D11TEXTURE3D_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11TEXTURE3D_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID3D11TEXTURE3D_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID3D11TEXTURE3D_GETDEVICE = 3   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11TEXTURE3D_GETPRIVATEDATA = 4   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11TEXTURE3D_SETPRIVATEDATA = 5   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11TEXTURE3D_SETPRIVATEDATAINTERFACE = 6   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11TEXTURE3D_GETTYPE = 7   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11TEXTURE3D_SETEVICTIONPRIORITY = 8   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11TEXTURE3D_GETEVICTIONPRIORITY = 9   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID3D11TEXTURE3D_GETDESC = 10   ; 1 parameter(s) besides This

; --- ID3D11Buffer : public ID3D11Resource  (d3d11.h)  11 slots  IID 48570B85-D1EE-4FCD-A250-EB350722B037 ---
Global Const $NOVA_IID_ID3D11BUFFER = "48570B85-D1EE-4FCD-A250-EB350722B037"
Global Const $NOVA_VT_ID3D11BUFFER_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11BUFFER_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID3D11BUFFER_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID3D11BUFFER_GETDEVICE = 3   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11BUFFER_GETPRIVATEDATA = 4   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11BUFFER_SETPRIVATEDATA = 5   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11BUFFER_SETPRIVATEDATAINTERFACE = 6   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11BUFFER_GETTYPE = 7   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11BUFFER_SETEVICTIONPRIORITY = 8   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11BUFFER_GETEVICTIONPRIORITY = 9   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID3D11BUFFER_GETDESC = 10   ; 1 parameter(s) besides This

; --- ID3D11DepthStencilView : public ID3D11View  (d3d11.h)  9 slots  IID 9FDAC92A-1876-48C3-AFAD-25B94F84A9B6 ---
Global Const $NOVA_IID_ID3D11DEPTHSTENCILVIEW = "9FDAC92A-1876-48C3-AFAD-25B94F84A9B6"
Global Const $NOVA_VT_ID3D11DEPTHSTENCILVIEW_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEPTHSTENCILVIEW_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEPTHSTENCILVIEW_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEPTHSTENCILVIEW_GETDEVICE = 3   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEPTHSTENCILVIEW_GETPRIVATEDATA = 4   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEPTHSTENCILVIEW_SETPRIVATEDATA = 5   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEPTHSTENCILVIEW_SETPRIVATEDATAINTERFACE = 6   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEPTHSTENCILVIEW_GETRESOURCE = 7   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEPTHSTENCILVIEW_GETDESC = 8   ; 1 parameter(s) besides This

; --- ID3D11RenderTargetView : public ID3D11View  (d3d11.h)  9 slots  IID DFDBA067-0B8D-4865-875B-D7B4516CC164 ---
Global Const $NOVA_IID_ID3D11RENDERTARGETVIEW = "DFDBA067-0B8D-4865-875B-D7B4516CC164"
Global Const $NOVA_VT_ID3D11RENDERTARGETVIEW_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11RENDERTARGETVIEW_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID3D11RENDERTARGETVIEW_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID3D11RENDERTARGETVIEW_GETDEVICE = 3   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11RENDERTARGETVIEW_GETPRIVATEDATA = 4   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11RENDERTARGETVIEW_SETPRIVATEDATA = 5   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11RENDERTARGETVIEW_SETPRIVATEDATAINTERFACE = 6   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11RENDERTARGETVIEW_GETRESOURCE = 7   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11RENDERTARGETVIEW_GETDESC = 8   ; 1 parameter(s) besides This

; --- ID3D11ShaderResourceView : public ID3D11View  (d3d11.h)  9 slots  IID B0E06FE0-8192-4E1A-B1CA-36D7414710B2 ---
Global Const $NOVA_IID_ID3D11SHADERRESOURCEVIEW = "B0E06FE0-8192-4E1A-B1CA-36D7414710B2"
Global Const $NOVA_VT_ID3D11SHADERRESOURCEVIEW_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11SHADERRESOURCEVIEW_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID3D11SHADERRESOURCEVIEW_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID3D11SHADERRESOURCEVIEW_GETDEVICE = 3   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11SHADERRESOURCEVIEW_GETPRIVATEDATA = 4   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11SHADERRESOURCEVIEW_SETPRIVATEDATA = 5   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11SHADERRESOURCEVIEW_SETPRIVATEDATAINTERFACE = 6   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11SHADERRESOURCEVIEW_GETRESOURCE = 7   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11SHADERRESOURCEVIEW_GETDESC = 8   ; 1 parameter(s) besides This

; --- ID3D11Multithread : public IUnknown  (d3d11_4.h)  7 slots  IID 9B7E4E00-342C-4106-A19F-4F2704F689F0 ---
Global Const $NOVA_IID_ID3D11MULTITHREAD = "9B7E4E00-342C-4106-A19F-4F2704F689F0"
Global Const $NOVA_VT_ID3D11MULTITHREAD_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11MULTITHREAD_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID3D11MULTITHREAD_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID3D11MULTITHREAD_ENTER = 3   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID3D11MULTITHREAD_LEAVE = 4   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID3D11MULTITHREAD_SETMULTITHREADPROTECTED = 5   ; 1 parameter(s) besides This [BY-VALUE WINBOOL : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID3D11MULTITHREAD_GETMULTITHREADPROTECTED = 6   ; 0 parameter(s) besides This [BY-VALUE WINBOOL : struct returned, x86 ABI = hidden buffer]

; --- ID3D11Device : public IUnknown  (d3d11.h)  43 slots  IID DB6F6DDB-AC77-4E88-8253-819DF9BBF140 ---
Global Const $NOVA_IID_ID3D11DEVICE = "DB6F6DDB-AC77-4E88-8253-819DF9BBF140"   ; IID also present in the reference
Global Const $NOVA_VT_ID3D11DEVICE_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE_CREATEBUFFER = 3   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE_CREATETEXTURE1D = 4   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE_CREATETEXTURE2D = 5   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE_CREATETEXTURE3D = 6   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE_CREATESHADERRESOURCEVIEW = 7   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE_CREATEUNORDEREDACCESSVIEW = 8   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE_CREATERENDERTARGETVIEW = 9   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE_CREATEDEPTHSTENCILVIEW = 10   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE_CREATEINPUTLAYOUT = 11   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE_CREATEVERTEXSHADER = 12   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE_CREATEGEOMETRYSHADER = 13   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE_CREATEGEOMETRYSHADERWITHSTREAMOUTPUT = 14   ; 9 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE_CREATEPIXELSHADER = 15   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE_CREATEHULLSHADER = 16   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE_CREATEDOMAINSHADER = 17   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE_CREATECOMPUTESHADER = 18   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE_CREATECLASSLINKAGE = 19   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE_CREATEBLENDSTATE = 20   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE_CREATEDEPTHSTENCILSTATE = 21   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE_CREATERASTERIZERSTATE = 22   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE_CREATESAMPLERSTATE = 23   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE_CREATEQUERY = 24   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE_CREATEPREDICATE = 25   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE_CREATECOUNTER = 26   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE_CREATEDEFERREDCONTEXT = 27   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE_OPENSHAREDRESOURCE = 28   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE_CHECKFORMATSUPPORT = 29   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE_CHECKMULTISAMPLEQUALITYLEVELS = 30   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE_CHECKCOUNTERINFO = 31   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE_CHECKCOUNTER = 32   ; 9 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE_CHECKFEATURESUPPORT = 33   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE_GETPRIVATEDATA = 34   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE_SETPRIVATEDATA = 35   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE_SETPRIVATEDATAINTERFACE = 36   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE_GETFEATURELEVEL = 37   ; 0 parameter(s) besides This [BY-VALUE D3D_FEATURE_LEVEL : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID3D11DEVICE_GETCREATIONFLAGS = 38   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE_GETDEVICEREMOVEDREASON = 39   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE_GETIMMEDIATECONTEXT = 40   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE_SETEXCEPTIONMODE = 41   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE_GETEXCEPTIONMODE = 42   ; 0 parameter(s) besides This

; --- ID3D11DeviceContext : public ID3D11DeviceChild  (d3d11.h)  115 slots  IID C0BFA96C-E089-44FB-8EAF-26F8796190DA ---
Global Const $NOVA_IID_ID3D11DEVICECONTEXT = "C0BFA96C-E089-44FB-8EAF-26F8796190DA"
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_GETDEVICE = 3   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_GETPRIVATEDATA = 4   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_SETPRIVATEDATA = 5   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_SETPRIVATEDATAINTERFACE = 6   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_VSSETCONSTANTBUFFERS = 7   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_PSSETSHADERRESOURCES = 8   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_PSSETSHADER = 9   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_PSSETSAMPLERS = 10   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_VSSETSHADER = 11   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_DRAWINDEXED = 12   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_DRAW = 13   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_MAP = 14   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_UNMAP = 15   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_PSSETCONSTANTBUFFERS = 16   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_IASETINPUTLAYOUT = 17   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_IASETVERTEXBUFFERS = 18   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_IASETINDEXBUFFER = 19   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_DRAWINDEXEDINSTANCED = 20   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_DRAWINSTANCED = 21   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_GSSETCONSTANTBUFFERS = 22   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_GSSETSHADER = 23   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_IASETPRIMITIVETOPOLOGY = 24   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_VSSETSHADERRESOURCES = 25   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_VSSETSAMPLERS = 26   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_BEGIN = 27   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_END = 28   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_GETDATA = 29   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_SETPREDICATION = 30   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_GSSETSHADERRESOURCES = 31   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_GSSETSAMPLERS = 32   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_OMSETRENDERTARGETS = 33   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_OMSETRENDERTARGETSANDUNORDEREDACCESSVIEWS = 34   ; 7 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_OMSETBLENDSTATE = 35   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_OMSETDEPTHSTENCILSTATE = 36   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_SOSETTARGETS = 37   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_DRAWAUTO = 38   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_DRAWINDEXEDINSTANCEDINDIRECT = 39   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_DRAWINSTANCEDINDIRECT = 40   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_DISPATCH = 41   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_DISPATCHINDIRECT = 42   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_RSSETSTATE = 43   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_RSSETVIEWPORTS = 44   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_RSSETSCISSORRECTS = 45   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_COPYSUBRESOURCEREGION = 46   ; 8 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_COPYRESOURCE = 47   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_UPDATESUBRESOURCE = 48   ; 6 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_COPYSTRUCTURECOUNT = 49   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_CLEARRENDERTARGETVIEW = 50   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_CLEARUNORDEREDACCESSVIEWUINT = 51   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_CLEARUNORDEREDACCESSVIEWFLOAT = 52   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_CLEARDEPTHSTENCILVIEW = 53   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_GENERATEMIPS = 54   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_SETRESOURCEMINLOD = 55   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_GETRESOURCEMINLOD = 56   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_RESOLVESUBRESOURCE = 57   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_EXECUTECOMMANDLIST = 58   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_HSSETSHADERRESOURCES = 59   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_HSSETSHADER = 60   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_HSSETSAMPLERS = 61   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_HSSETCONSTANTBUFFERS = 62   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_DSSETSHADERRESOURCES = 63   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_DSSETSHADER = 64   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_DSSETSAMPLERS = 65   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_DSSETCONSTANTBUFFERS = 66   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_CSSETSHADERRESOURCES = 67   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_CSSETUNORDEREDACCESSVIEWS = 68   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_CSSETSHADER = 69   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_CSSETSAMPLERS = 70   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_CSSETCONSTANTBUFFERS = 71   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_VSGETCONSTANTBUFFERS = 72   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_PSGETSHADERRESOURCES = 73   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_PSGETSHADER = 74   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_PSGETSAMPLERS = 75   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_VSGETSHADER = 76   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_PSGETCONSTANTBUFFERS = 77   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_IAGETINPUTLAYOUT = 78   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_IAGETVERTEXBUFFERS = 79   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_IAGETINDEXBUFFER = 80   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_GSGETCONSTANTBUFFERS = 81   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_GSGETSHADER = 82   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_IAGETPRIMITIVETOPOLOGY = 83   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_VSGETSHADERRESOURCES = 84   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_VSGETSAMPLERS = 85   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_GETPREDICATION = 86   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_GSGETSHADERRESOURCES = 87   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_GSGETSAMPLERS = 88   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_OMGETRENDERTARGETS = 89   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_OMGETRENDERTARGETSANDUNORDEREDACCESSVIEWS = 90   ; 6 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_OMGETBLENDSTATE = 91   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_OMGETDEPTHSTENCILSTATE = 92   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_SOGETTARGETS = 93   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_RSGETSTATE = 94   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_RSGETVIEWPORTS = 95   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_RSGETSCISSORRECTS = 96   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_HSGETSHADERRESOURCES = 97   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_HSGETSHADER = 98   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_HSGETSAMPLERS = 99   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_HSGETCONSTANTBUFFERS = 100   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_DSGETSHADERRESOURCES = 101   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_DSGETSHADER = 102   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_DSGETSAMPLERS = 103   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_DSGETCONSTANTBUFFERS = 104   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_CSGETSHADERRESOURCES = 105   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_CSGETUNORDEREDACCESSVIEWS = 106   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_CSGETSHADER = 107   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_CSGETSAMPLERS = 108   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_CSGETCONSTANTBUFFERS = 109   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_CLEARSTATE = 110   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_FLUSH = 111   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_GETTYPE = 112   ; 0 parameter(s) besides This [BY-VALUE D3D11_DEVICE_CONTEXT_TYPE : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_GETCONTEXTFLAGS = 113   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT_FINISHCOMMANDLIST = 114   ; 2 parameter(s) besides This

; --- IWICBitmap : public IWICBitmapSource  (wincodec.h)  11 slots  IID 00000121-A8F2-4877-BA0A-FD2B6645FB94 ---
Global Const $NOVA_IID_IWICBITMAP = "00000121-A8F2-4877-BA0A-FD2B6645FB94"
Global Const $NOVA_VT_IWICBITMAP_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAP_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAP_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAP_GETSIZE = 3   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAP_GETPIXELFORMAT = 4   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAP_GETRESOLUTION = 5   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAP_COPYPALETTE = 6   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAP_COPYPIXELS = 7   ; 4 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAP_LOCK = 8   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAP_SETPALETTE = 9   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAP_SETRESOLUTION = 10   ; 2 parameter(s) besides This

; --- IWICBitmapSource : public IUnknown  (wincodec.h)  8 slots  IID 00000120-A8F2-4877-BA0A-FD2B6645FB94 ---
Global Const $NOVA_IID_IWICBITMAPSOURCE = "00000120-A8F2-4877-BA0A-FD2B6645FB94"
Global Const $NOVA_VT_IWICBITMAPSOURCE_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAPSOURCE_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAPSOURCE_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAPSOURCE_GETSIZE = 3   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAPSOURCE_GETPIXELFORMAT = 4   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAPSOURCE_GETRESOLUTION = 5   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAPSOURCE_COPYPALETTE = 6   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAPSOURCE_COPYPIXELS = 7   ; 4 parameter(s) besides This

; --- IWICFormatConverter : public IWICBitmapSource  (wincodec.h)  10 slots  IID 00000301-A8F2-4877-BA0A-FD2B6645FB94 ---
Global Const $NOVA_IID_IWICFORMATCONVERTER = "00000301-A8F2-4877-BA0A-FD2B6645FB94"
Global Const $NOVA_VT_IWICFORMATCONVERTER_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IWICFORMATCONVERTER_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IWICFORMATCONVERTER_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IWICFORMATCONVERTER_GETSIZE = 3   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IWICFORMATCONVERTER_GETPIXELFORMAT = 4   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IWICFORMATCONVERTER_GETRESOLUTION = 5   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IWICFORMATCONVERTER_COPYPALETTE = 6   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IWICFORMATCONVERTER_COPYPIXELS = 7   ; 4 parameter(s) besides This
Global Const $NOVA_VT_IWICFORMATCONVERTER_INITIALIZE = 8   ; 6 parameter(s) besides This
Global Const $NOVA_VT_IWICFORMATCONVERTER_CANCONVERT = 9   ; 3 parameter(s) besides This

; --- IWICBitmapDecoder : public IUnknown  (wincodec.h)  14 slots  IID 9EDDE9E7-8DEE-47EA-99DF-E6FAF2ED44BF ---
Global Const $NOVA_IID_IWICBITMAPDECODER = "9EDDE9E7-8DEE-47EA-99DF-E6FAF2ED44BF"
Global Const $NOVA_VT_IWICBITMAPDECODER_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAPDECODER_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAPDECODER_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAPDECODER_QUERYCAPABILITY = 3   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAPDECODER_INITIALIZE = 4   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAPDECODER_GETCONTAINERFORMAT = 5   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAPDECODER_GETDECODERINFO = 6   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAPDECODER_COPYPALETTE = 7   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAPDECODER_GETMETADATAQUERYREADER = 8   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAPDECODER_GETPREVIEW = 9   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAPDECODER_GETCOLORCONTEXTS = 10   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAPDECODER_GETTHUMBNAIL = 11   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAPDECODER_GETFRAMECOUNT = 12   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAPDECODER_GETFRAME = 13   ; 2 parameter(s) besides This

; --- IWICBitmapFrameDecode : public IWICBitmapSource  (wincodec.h)  11 slots  IID 3B16811B-6A43-4EC9-A813-3D930C13B940 ---
Global Const $NOVA_IID_IWICBITMAPFRAMEDECODE = "3B16811B-6A43-4EC9-A813-3D930C13B940"
Global Const $NOVA_VT_IWICBITMAPFRAMEDECODE_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAPFRAMEDECODE_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAPFRAMEDECODE_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAPFRAMEDECODE_GETSIZE = 3   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAPFRAMEDECODE_GETPIXELFORMAT = 4   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAPFRAMEDECODE_GETRESOLUTION = 5   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAPFRAMEDECODE_COPYPALETTE = 6   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAPFRAMEDECODE_COPYPIXELS = 7   ; 4 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAPFRAMEDECODE_GETMETADATAQUERYREADER = 8   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAPFRAMEDECODE_GETCOLORCONTEXTS = 9   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAPFRAMEDECODE_GETTHUMBNAIL = 10   ; 1 parameter(s) besides This

; --- IWICImagingFactory : public IUnknown  (wincodec.h)  28 slots  IID EC5EC8A9-C395-4314-9C77-54D7A935FF70 ---
Global Const $NOVA_IID_IWICIMAGINGFACTORY = "EC5EC8A9-C395-4314-9C77-54D7A935FF70"
Global Const $NOVA_VT_IWICIMAGINGFACTORY_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IWICIMAGINGFACTORY_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IWICIMAGINGFACTORY_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IWICIMAGINGFACTORY_CREATEDECODERFROMFILENAME = 3   ; 5 parameter(s) besides This
Global Const $NOVA_VT_IWICIMAGINGFACTORY_CREATEDECODERFROMSTREAM = 4   ; 4 parameter(s) besides This
Global Const $NOVA_VT_IWICIMAGINGFACTORY_CREATEDECODERFROMFILEHANDLE = 5   ; 4 parameter(s) besides This
Global Const $NOVA_VT_IWICIMAGINGFACTORY_CREATECOMPONENTINFO = 6   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IWICIMAGINGFACTORY_CREATEDECODER = 7   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IWICIMAGINGFACTORY_CREATEENCODER = 8   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IWICIMAGINGFACTORY_CREATEPALETTE = 9   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IWICIMAGINGFACTORY_CREATEFORMATCONVERTER = 10   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IWICIMAGINGFACTORY_CREATEBITMAPSCALER = 11   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IWICIMAGINGFACTORY_CREATEBITMAPCLIPPER = 12   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IWICIMAGINGFACTORY_CREATEBITMAPFLIPROTATOR = 13   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IWICIMAGINGFACTORY_CREATESTREAM = 14   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IWICIMAGINGFACTORY_CREATECOLORCONTEXT = 15   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IWICIMAGINGFACTORY_CREATECOLORTRANSFORMER = 16   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IWICIMAGINGFACTORY_CREATEBITMAP = 17   ; 5 parameter(s) besides This
Global Const $NOVA_VT_IWICIMAGINGFACTORY_CREATEBITMAPFROMSOURCE = 18   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IWICIMAGINGFACTORY_CREATEBITMAPFROMSOURCERECT = 19   ; 6 parameter(s) besides This
Global Const $NOVA_VT_IWICIMAGINGFACTORY_CREATEBITMAPFROMMEMORY = 20   ; 7 parameter(s) besides This
Global Const $NOVA_VT_IWICIMAGINGFACTORY_CREATEBITMAPFROMHBITMAP = 21   ; 4 parameter(s) besides This
Global Const $NOVA_VT_IWICIMAGINGFACTORY_CREATEBITMAPFROMHICON = 22   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IWICIMAGINGFACTORY_CREATECOMPONENTENUMERATOR = 23   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IWICIMAGINGFACTORY_CREATEFASTMETADATAENCODERFROMDECODER = 24   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IWICIMAGINGFACTORY_CREATEFASTMETADATAENCODERFROMFRAMEDECODE = 25   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IWICIMAGINGFACTORY_CREATEQUERYWRITER = 26   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IWICIMAGINGFACTORY_CREATEQUERYWRITERFROMREADER = 27   ; 3 parameter(s) besides This

; --- IWICStream : public IStream  (wincodec.h)  18 slots  IID 135FF860-22B7-4DDF-B0F6-218F4F299A43 ---
Global Const $NOVA_IID_IWICSTREAM = "135FF860-22B7-4DDF-B0F6-218F4F299A43"
Global Const $NOVA_VT_IWICSTREAM_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IWICSTREAM_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IWICSTREAM_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IWICSTREAM_READ = 3   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IWICSTREAM_WRITE = 4   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IWICSTREAM_SEEK = 5   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IWICSTREAM_SETSIZE = 6   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IWICSTREAM_COPYTO = 7   ; 4 parameter(s) besides This
Global Const $NOVA_VT_IWICSTREAM_COMMIT = 8   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IWICSTREAM_REVERT = 9   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IWICSTREAM_LOCKREGION = 10   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IWICSTREAM_UNLOCKREGION = 11   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IWICSTREAM_STAT = 12   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IWICSTREAM_CLONE = 13   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IWICSTREAM_INITIALIZEFROMISTREAM = 14   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IWICSTREAM_INITIALIZEFROMFILENAME = 15   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IWICSTREAM_INITIALIZEFROMMEMORY = 16   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IWICSTREAM_INITIALIZEFROMISTREAMREGION = 17   ; 3 parameter(s) besides This

; --- IWICPalette : public IUnknown  (wincodec.h)  13 slots  IID 00000040-A8F2-4877-BA0A-FD2B6645FB94 ---
Global Const $NOVA_IID_IWICPALETTE = "00000040-A8F2-4877-BA0A-FD2B6645FB94"
Global Const $NOVA_VT_IWICPALETTE_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IWICPALETTE_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IWICPALETTE_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IWICPALETTE_INITIALIZEPREDEFINED = 3   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IWICPALETTE_INITIALIZECUSTOM = 4   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IWICPALETTE_INITIALIZEFROMBITMAP = 5   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IWICPALETTE_INITIALIZEFROMPALETTE = 6   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IWICPALETTE_GETTYPE = 7   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IWICPALETTE_GETCOLORCOUNT = 8   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IWICPALETTE_GETCOLORS = 9   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IWICPALETTE_ISBLACKWHITE = 10   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IWICPALETTE_ISGRAYSCALE = 11   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IWICPALETTE_HASALPHA = 12   ; 1 parameter(s) besides This

; --- IWICBitmapEncoder : public IUnknown  (wincodec.h)  13 slots  IID 00000103-A8F2-4877-BA0A-FD2B6645FB94 ---
Global Const $NOVA_IID_IWICBITMAPENCODER = "00000103-A8F2-4877-BA0A-FD2B6645FB94"
Global Const $NOVA_VT_IWICBITMAPENCODER_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAPENCODER_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAPENCODER_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAPENCODER_INITIALIZE = 3   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAPENCODER_GETCONTAINERFORMAT = 4   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAPENCODER_GETENCODERINFO = 5   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAPENCODER_SETCOLORCONTEXTS = 6   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAPENCODER_SETPALETTE = 7   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAPENCODER_SETTHUMBNAIL = 8   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAPENCODER_SETPREVIEW = 9   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAPENCODER_CREATENEWFRAME = 10   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAPENCODER_COMMIT = 11   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAPENCODER_GETMETADATAQUERYWRITER = 12   ; 1 parameter(s) besides This

; --- IWICBitmapFrameEncode : public IUnknown  (wincodec.h)  14 slots  IID 00000105-A8F2-4877-BA0A-FD2B6645FB94 ---
Global Const $NOVA_IID_IWICBITMAPFRAMEENCODE = "00000105-A8F2-4877-BA0A-FD2B6645FB94"
Global Const $NOVA_VT_IWICBITMAPFRAMEENCODE_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAPFRAMEENCODE_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAPFRAMEENCODE_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAPFRAMEENCODE_INITIALIZE = 3   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAPFRAMEENCODE_SETSIZE = 4   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAPFRAMEENCODE_SETRESOLUTION = 5   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAPFRAMEENCODE_SETPIXELFORMAT = 6   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAPFRAMEENCODE_SETCOLORCONTEXTS = 7   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAPFRAMEENCODE_SETPALETTE = 8   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAPFRAMEENCODE_SETTHUMBNAIL = 9   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAPFRAMEENCODE_WRITEPIXELS = 10   ; 4 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAPFRAMEENCODE_WRITESOURCE = 11   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAPFRAMEENCODE_COMMIT = 12   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IWICBITMAPFRAMEENCODE_GETMETADATAQUERYWRITER = 13   ; 1 parameter(s) besides This

; --- IDWriteFactory : public IUnknown  (dwrite.h)  24 slots  IID B859EE5A-D838-4B5B-A2E8-1ADC7D93DB48  [order cross-checked against the reference, after-iunknown convention] ---
Global Const $NOVA_IID_IDWRITEFACTORY = "B859EE5A-D838-4B5B-A2E8-1ADC7D93DB48"   ; IID also present in the reference
Global Const $NOVA_VT_IDWRITEFACTORY_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFACTORY_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFACTORY_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFACTORY_GETSYSTEMFONTCOLLECTION = 3   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFACTORY_CREATECUSTOMFONTCOLLECTION = 4   ; 4 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFACTORY_REGISTERFONTCOLLECTIONLOADER = 5   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFACTORY_UNREGISTERFONTCOLLECTIONLOADER = 6   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFACTORY_CREATEFONTFILEREFERENCE = 7   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFACTORY_CREATECUSTOMFONTFILEREFERENCE = 8   ; 4 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFACTORY_CREATEFONTFACE = 9   ; 6 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFACTORY_CREATERENDERINGPARAMS = 10   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFACTORY_CREATEMONITORRENDERINGPARAMS = 11   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFACTORY_CREATECUSTOMRENDERINGPARAMS = 12   ; 6 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFACTORY_REGISTERFONTFILELOADER = 13   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFACTORY_UNREGISTERFONTFILELOADER = 14   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFACTORY_CREATETEXTFORMAT = 15   ; 8 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFACTORY_CREATETYPOGRAPHY = 16   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFACTORY_GETGDIINTEROP = 17   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFACTORY_CREATETEXTLAYOUT = 18   ; 6 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFACTORY_CREATEGDICOMPATIBLETEXTLAYOUT = 19   ; 9 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFACTORY_CREATEELLIPSISTRIMMINGSIGN = 20   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFACTORY_CREATETEXTANALYZER = 21   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFACTORY_CREATENUMBERSUBSTITUTION = 22   ; 4 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFACTORY_CREATEGLYPHRUNANALYSIS = 23   ; 8 parameter(s) besides This

; --- IDWriteFont : public IUnknown  (dwrite.h)  14 slots  IID ACD16696-8C14-4F5D-877E-FE3FC1D32737  [order cross-checked against the reference, after-iunknown convention] ---
Global Const $NOVA_IID_IDWRITEFONT = "ACD16696-8C14-4F5D-877E-FE3FC1D32737"   ; IID also present in the reference
Global Const $NOVA_VT_IDWRITEFONT_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFONT_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFONT_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFONT_GETFONTFAMILY = 3   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFONT_GETWEIGHT = 4   ; 0 parameter(s) besides This [BY-VALUE DWRITE_FONT_WEIGHT : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_IDWRITEFONT_GETSTRETCH = 5   ; 0 parameter(s) besides This [BY-VALUE DWRITE_FONT_STRETCH : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_IDWRITEFONT_GETSTYLE = 6   ; 0 parameter(s) besides This [BY-VALUE DWRITE_FONT_STYLE : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_IDWRITEFONT_ISSYMBOLFONT = 7   ; 0 parameter(s) besides This [BY-VALUE WINBOOL : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_IDWRITEFONT_GETFACENAMES = 8   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFONT_GETINFORMATIONALSTRINGS = 9   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFONT_GETSIMULATIONS = 10   ; 0 parameter(s) besides This [BY-VALUE DWRITE_FONT_SIMULATIONS : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_IDWRITEFONT_GETMETRICS = 11   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFONT_HASCHARACTER = 12   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFONT_CREATEFONTFACE = 13   ; 1 parameter(s) besides This

; --- IDWriteFontFace : public IUnknown  (dwrite.h)  18 slots  IID 5F49804D-7024-4D43-BFA9-D25984F53849  [DIVERGENCE ref(after-iunknown) @6 : ref=GetDesignGlyphMetrics ours=GetGlyphCount] ---
Global Const $NOVA_IID_IDWRITEFONTFACE = "5F49804D-7024-4D43-BFA9-D25984F53849"   ; IID also present in the reference
Global Const $NOVA_VT_IDWRITEFONTFACE_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFONTFACE_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFONTFACE_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFONTFACE_GETTYPE = 3   ; 0 parameter(s) besides This [BY-VALUE DWRITE_FONT_FACE_TYPE : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_IDWRITEFONTFACE_GETFILES = 4   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFONTFACE_GETINDEX = 5   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFONTFACE_GETSIMULATIONS = 6   ; 0 parameter(s) besides This [BY-VALUE DWRITE_FONT_SIMULATIONS : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_IDWRITEFONTFACE_ISSYMBOLFONT = 7   ; 0 parameter(s) besides This [BY-VALUE WINBOOL : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_IDWRITEFONTFACE_GETMETRICS = 8   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFONTFACE_GETGLYPHCOUNT = 9   ; 0 parameter(s) besides This [BY-VALUE UINT16 : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_IDWRITEFONTFACE_GETDESIGNGLYPHMETRICS = 10   ; 4 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFONTFACE_GETGLYPHINDICES = 11   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFONTFACE_TRYGETFONTTABLE = 12   ; 5 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFONTFACE_RELEASEFONTTABLE = 13   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFONTFACE_GETGLYPHRUNOUTLINE = 14   ; 8 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFONTFACE_GETRECOMMENDEDRENDERINGMODE = 15   ; 5 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFONTFACE_GETGDICOMPATIBLEMETRICS = 16   ; 4 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFONTFACE_GETGDICOMPATIBLEGLYPHMETRICS = 17   ; 8 parameter(s) besides This

; --- IDWriteFontFile : public IUnknown  (dwrite.h)  6 slots  IID 739D886A-CEF5-47DC-8769-1A8B41BEBBB0  [order cross-checked against the reference, after-iunknown convention] ---
Global Const $NOVA_IID_IDWRITEFONTFILE = "739D886A-CEF5-47DC-8769-1A8B41BEBBB0"   ; IID also present in the reference
Global Const $NOVA_VT_IDWRITEFONTFILE_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFONTFILE_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFONTFILE_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFONTFILE_GETREFERENCEKEY = 3   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFONTFILE_GETLOADER = 4   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFONTFILE_ANALYZE = 5   ; 4 parameter(s) besides This

; --- IDWriteFontCollection : public IUnknown  (dwrite.h)  7 slots  IID A84CEE02-3EEA-4EEE-A827-87C1A02A0FCC  [order cross-checked against the reference, after-iunknown convention] ---
Global Const $NOVA_IID_IDWRITEFONTCOLLECTION = "A84CEE02-3EEA-4EEE-A827-87C1A02A0FCC"   ; IID also present in the reference
Global Const $NOVA_VT_IDWRITEFONTCOLLECTION_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFONTCOLLECTION_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFONTCOLLECTION_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFONTCOLLECTION_GETFONTFAMILYCOUNT = 3   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFONTCOLLECTION_GETFONTFAMILY = 4   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFONTCOLLECTION_FINDFAMILYNAME = 5   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFONTCOLLECTION_GETFONTFROMFONTFACE = 6   ; 2 parameter(s) besides This

; --- IDWriteFontFamily : public IDWriteFontList  (dwrite.h)  9 slots  IID DA20D8EF-812A-4C43-9802-62EC4ABD7ADD  [order cross-checked against the reference, after-iunknown convention] ---
Global Const $NOVA_IID_IDWRITEFONTFAMILY = "DA20D8EF-812A-4C43-9802-62EC4ABD7ADD"   ; IID also present in the reference
Global Const $NOVA_VT_IDWRITEFONTFAMILY_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFONTFAMILY_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFONTFAMILY_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFONTFAMILY_GETFONTCOLLECTION = 3   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFONTFAMILY_GETFONTCOUNT = 4   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFONTFAMILY_GETFONT = 5   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFONTFAMILY_GETFAMILYNAMES = 6   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFONTFAMILY_GETFIRSTMATCHINGFONT = 7   ; 4 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEFONTFAMILY_GETMATCHINGFONTS = 8   ; 4 parameter(s) besides This

; --- IDWriteTextFormat : public IUnknown  (dwrite.h)  28 slots  IID 9C906818-31D7-4FD3-A151-7C5E225DB55A  [order cross-checked against the reference, after-iunknown convention] ---
Global Const $NOVA_IID_IDWRITETEXTFORMAT = "9C906818-31D7-4FD3-A151-7C5E225DB55A"   ; IID also present in the reference
Global Const $NOVA_VT_IDWRITETEXTFORMAT_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTFORMAT_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTFORMAT_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTFORMAT_SETTEXTALIGNMENT = 3   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTFORMAT_SETPARAGRAPHALIGNMENT = 4   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTFORMAT_SETWORDWRAPPING = 5   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTFORMAT_SETREADINGDIRECTION = 6   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTFORMAT_SETFLOWDIRECTION = 7   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTFORMAT_SETINCREMENTALTABSTOP = 8   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTFORMAT_SETTRIMMING = 9   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTFORMAT_SETLINESPACING = 10   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTFORMAT_GETTEXTALIGNMENT = 11   ; 0 parameter(s) besides This [BY-VALUE DWRITE_TEXT_ALIGNMENT : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_IDWRITETEXTFORMAT_GETPARAGRAPHALIGNMENT = 12   ; 0 parameter(s) besides This [BY-VALUE DWRITE_PARAGRAPH_ALIGNMENT : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_IDWRITETEXTFORMAT_GETWORDWRAPPING = 13   ; 0 parameter(s) besides This [BY-VALUE DWRITE_WORD_WRAPPING : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_IDWRITETEXTFORMAT_GETREADINGDIRECTION = 14   ; 0 parameter(s) besides This [BY-VALUE DWRITE_READING_DIRECTION : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_IDWRITETEXTFORMAT_GETFLOWDIRECTION = 15   ; 0 parameter(s) besides This [BY-VALUE DWRITE_FLOW_DIRECTION : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_IDWRITETEXTFORMAT_GETINCREMENTALTABSTOP = 16   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTFORMAT_GETTRIMMING = 17   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTFORMAT_GETLINESPACING = 18   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTFORMAT_GETFONTCOLLECTION = 19   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTFORMAT_GETFONTFAMILYNAMELENGTH = 20   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTFORMAT_GETFONTFAMILYNAME = 21   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTFORMAT_GETFONTWEIGHT = 22   ; 0 parameter(s) besides This [BY-VALUE DWRITE_FONT_WEIGHT : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_IDWRITETEXTFORMAT_GETFONTSTYLE = 23   ; 0 parameter(s) besides This [BY-VALUE DWRITE_FONT_STYLE : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_IDWRITETEXTFORMAT_GETFONTSTRETCH = 24   ; 0 parameter(s) besides This [BY-VALUE DWRITE_FONT_STRETCH : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_IDWRITETEXTFORMAT_GETFONTSIZE = 25   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTFORMAT_GETLOCALENAMELENGTH = 26   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTFORMAT_GETLOCALENAME = 27   ; 2 parameter(s) besides This

; --- IDWriteTextLayout : public IDWriteTextFormat  (dwrite.h)  67 slots  IID 53737037-6D14-410B-9BFE-0B182BB70961  [order cross-checked against the reference, after-iunknown convention] ---
Global Const $NOVA_IID_IDWRITETEXTLAYOUT = "53737037-6D14-410B-9BFE-0B182BB70961"   ; IID also present in the reference
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_SETTEXTALIGNMENT = 3   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_SETPARAGRAPHALIGNMENT = 4   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_SETWORDWRAPPING = 5   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_SETREADINGDIRECTION = 6   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_SETFLOWDIRECTION = 7   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_SETINCREMENTALTABSTOP = 8   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_SETTRIMMING = 9   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_SETLINESPACING = 10   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_GETTEXTALIGNMENT = 11   ; 0 parameter(s) besides This [BY-VALUE DWRITE_TEXT_ALIGNMENT : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_GETPARAGRAPHALIGNMENT = 12   ; 0 parameter(s) besides This [BY-VALUE DWRITE_PARAGRAPH_ALIGNMENT : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_GETWORDWRAPPING = 13   ; 0 parameter(s) besides This [BY-VALUE DWRITE_WORD_WRAPPING : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_GETREADINGDIRECTION = 14   ; 0 parameter(s) besides This [BY-VALUE DWRITE_READING_DIRECTION : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_GETFLOWDIRECTION = 15   ; 0 parameter(s) besides This [BY-VALUE DWRITE_FLOW_DIRECTION : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_GETINCREMENTALTABSTOP = 16   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_GETTRIMMING = 17   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_GETLINESPACING = 18   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_GETFONTCOLLECTION = 19   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_GETFONTFAMILYNAMELENGTH = 20   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_GETFONTFAMILYNAME = 21   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_GETFONTWEIGHT = 22   ; 0 parameter(s) besides This [BY-VALUE DWRITE_FONT_WEIGHT : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_GETFONTSTYLE = 23   ; 0 parameter(s) besides This [BY-VALUE DWRITE_FONT_STYLE : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_GETFONTSTRETCH = 24   ; 0 parameter(s) besides This [BY-VALUE DWRITE_FONT_STRETCH : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_GETFONTSIZE = 25   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_GETLOCALENAMELENGTH = 26   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_GETLOCALENAME = 27   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_SETMAXWIDTH = 28   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_SETMAXHEIGHT = 29   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_SETFONTCOLLECTION = 30   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_SETFONTFAMILYNAME = 31   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_SETFONTWEIGHT = 32   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_SETFONTSTYLE = 33   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_SETFONTSTRETCH = 34   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_SETFONTSIZE = 35   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_SETUNDERLINE = 36   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_SETSTRIKETHROUGH = 37   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_SETDRAWINGEFFECT = 38   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_SETINLINEOBJECT = 39   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_SETTYPOGRAPHY = 40   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_SETLOCALENAME = 41   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_GETMAXWIDTH = 42   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_GETMAXHEIGHT = 43   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_GETFONTCOLLECTION__2 = 44   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_GETFONTFAMILYNAMELENGTH__2 = 45   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_GETFONTFAMILYNAME__2 = 46   ; 4 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_GETFONTWEIGHT__2 = 47   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_GETFONTSTYLE__2 = 48   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_GETFONTSTRETCH__2 = 49   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_GETFONTSIZE__2 = 50   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_GETUNDERLINE = 51   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_GETSTRIKETHROUGH = 52   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_GETDRAWINGEFFECT = 53   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_GETINLINEOBJECT = 54   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_GETTYPOGRAPHY = 55   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_GETLOCALENAMELENGTH__2 = 56   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_GETLOCALENAME__2 = 57   ; 4 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_DRAW = 58   ; 4 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_GETLINEMETRICS = 59   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_GETMETRICS = 60   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_GETOVERHANGMETRICS = 61   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_GETCLUSTERMETRICS = 62   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_DETERMINEMINWIDTH = 63   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_HITTESTPOINT = 64   ; 5 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_HITTESTTEXTPOSITION = 65   ; 5 parameter(s) besides This
Global Const $NOVA_VT_IDWRITETEXTLAYOUT_HITTESTTEXTRANGE = 66   ; 7 parameter(s) besides This

; --- IDWriteInlineObject : public IUnknown  (dwrite.h)  7 slots  IID 8339FDE3-106F-47AB-8373-1C6295EB10B3  [order cross-checked against the reference, after-iunknown convention] ---
Global Const $NOVA_IID_IDWRITEINLINEOBJECT = "8339FDE3-106F-47AB-8373-1C6295EB10B3"   ; IID also present in the reference
Global Const $NOVA_VT_IDWRITEINLINEOBJECT_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEINLINEOBJECT_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEINLINEOBJECT_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEINLINEOBJECT_DRAW = 3   ; 7 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEINLINEOBJECT_GETMETRICS = 4   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEINLINEOBJECT_GETOVERHANGMETRICS = 5   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEINLINEOBJECT_GETBREAKCONDITIONS = 6   ; 2 parameter(s) besides This

; --- IDWriteRenderingParams : public IUnknown  (dwrite.h)  8 slots  IID 2F0DA53A-2ADD-47CD-82EE-D9EC34688E75  [order cross-checked against the reference, after-iunknown convention] ---
Global Const $NOVA_IID_IDWRITERENDERINGPARAMS = "2F0DA53A-2ADD-47CD-82EE-D9EC34688E75"   ; IID also present in the reference
Global Const $NOVA_VT_IDWRITERENDERINGPARAMS_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDWRITERENDERINGPARAMS_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDWRITERENDERINGPARAMS_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDWRITERENDERINGPARAMS_GETGAMMA = 3   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDWRITERENDERINGPARAMS_GETENHANCEDCONTRAST = 4   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDWRITERENDERINGPARAMS_GETCLEARTYPELEVEL = 5   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDWRITERENDERINGPARAMS_GETPIXELGEOMETRY = 6   ; 0 parameter(s) besides This [BY-VALUE DWRITE_PIXEL_GEOMETRY : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_IDWRITERENDERINGPARAMS_GETRENDERINGMODE = 7   ; 0 parameter(s) besides This [BY-VALUE DWRITE_RENDERING_MODE : struct returned, x86 ABI = hidden buffer]

; --- IDWriteGdiInterop : public IUnknown  (dwrite.h)  8 slots  IID 1EDD9491-9853-4299-898F-6432983B6F3A  [order cross-checked against the reference, after-iunknown convention] ---
Global Const $NOVA_IID_IDWRITEGDIINTEROP = "1EDD9491-9853-4299-898F-6432983B6F3A"   ; IID also present in the reference
Global Const $NOVA_VT_IDWRITEGDIINTEROP_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEGDIINTEROP_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEGDIINTEROP_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEGDIINTEROP_CREATEFONTFROMLOGFONT = 3   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEGDIINTEROP_CONVERTFONTTOLOGFONT = 4   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEGDIINTEROP_CONVERTFONTFACETOLOGFONT = 5   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEGDIINTEROP_CREATEFONTFACEFROMHDC = 6   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDWRITEGDIINTEROP_CREATEBITMAPRENDERTARGET = 7   ; 4 parameter(s) besides This

; --- IDXGISwapChain2 : public IDXGISwapChain1  (dxgi1_3.h)  36 slots  IID A8BE2AC4-199F-4946-B331-79599FB98DE7 ---
Global Const $NOVA_IID_IDXGISWAPCHAIN2 = "A8BE2AC4-199F-4946-B331-79599FB98DE7"
Global Const $NOVA_VT_IDXGISWAPCHAIN2_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN2_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN2_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN2_SETPRIVATEDATA = 3   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN2_SETPRIVATEDATAINTERFACE = 4   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN2_GETPRIVATEDATA = 5   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN2_GETPARENT = 6   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN2_GETDEVICE = 7   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN2_PRESENT = 8   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN2_GETBUFFER = 9   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN2_SETFULLSCREENSTATE = 10   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN2_GETFULLSCREENSTATE = 11   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN2_GETDESC = 12   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN2_RESIZEBUFFERS = 13   ; 5 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN2_RESIZETARGET = 14   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN2_GETCONTAININGOUTPUT = 15   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN2_GETFRAMESTATISTICS = 16   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN2_GETLASTPRESENTCOUNT = 17   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN2_GETDESC1 = 18   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN2_GETFULLSCREENDESC = 19   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN2_GETHWND = 20   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN2_GETCOREWINDOW = 21   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN2_PRESENT1 = 22   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN2_ISTEMPORARYMONOSUPPORTED = 23   ; 0 parameter(s) besides This [BY-VALUE WINBOOL : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_IDXGISWAPCHAIN2_GETRESTRICTTOOUTPUT = 24   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN2_SETBACKGROUNDCOLOR = 25   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN2_GETBACKGROUNDCOLOR = 26   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN2_SETROTATION = 27   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN2_GETROTATION = 28   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN2_SETSOURCESIZE = 29   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN2_GETSOURCESIZE = 30   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN2_SETMAXIMUMFRAMELATENCY = 31   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN2_GETMAXIMUMFRAMELATENCY = 32   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN2_GETFRAMELATENCYWAITABLEOBJECT = 33   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN2_SETMATRIXTRANSFORM = 34   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGISWAPCHAIN2_GETMATRIXTRANSFORM = 35   ; 1 parameter(s) besides This

; --- IDXGIFactory3 : public IDXGIFactory2  (dxgi1_3.h)  26 slots  IID 25483823-CD46-4C7D-86CA-47AA95B837BD ---
Global Const $NOVA_IID_IDXGIFACTORY3 = "25483823-CD46-4C7D-86CA-47AA95B837BD"
Global Const $NOVA_VT_IDXGIFACTORY3_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY3_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY3_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY3_SETPRIVATEDATA = 3   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY3_SETPRIVATEDATAINTERFACE = 4   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY3_GETPRIVATEDATA = 5   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY3_GETPARENT = 6   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY3_ENUMADAPTERS = 7   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY3_MAKEWINDOWASSOCIATION = 8   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY3_GETWINDOWASSOCIATION = 9   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY3_CREATESWAPCHAIN = 10   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY3_CREATESOFTWAREADAPTER = 11   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY3_ENUMADAPTERS1 = 12   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY3_ISCURRENT = 13   ; 0 parameter(s) besides This [BY-VALUE WINBOOL : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_IDXGIFACTORY3_ISWINDOWEDSTEREOENABLED = 14   ; 0 parameter(s) besides This [BY-VALUE WINBOOL : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_IDXGIFACTORY3_CREATESWAPCHAINFORHWND = 15   ; 6 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY3_CREATESWAPCHAINFORCOREWINDOW = 16   ; 5 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY3_GETSHAREDRESOURCEADAPTERLUID = 17   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY3_REGISTERSTEREOSTATUSWINDOW = 18   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY3_REGISTERSTEREOSTATUSEVENT = 19   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY3_UNREGISTERSTEREOSTATUS = 20   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY3_REGISTEROCCLUSIONSTATUSWINDOW = 21   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY3_REGISTEROCCLUSIONSTATUSEVENT = 22   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY3_UNREGISTEROCCLUSIONSTATUS = 23   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY3_CREATESWAPCHAINFORCOMPOSITION = 24   ; 4 parameter(s) besides This
Global Const $NOVA_VT_IDXGIFACTORY3_GETCREATIONFLAGS = 25   ; 0 parameter(s) besides This

; --- IDXGIDevice3 : public IDXGIDevice2  (dxgi1_3.h)  18 slots  IID 6007896C-3244-4AFD-BF18-A6D3BEDA5023 ---
Global Const $NOVA_IID_IDXGIDEVICE3 = "6007896C-3244-4AFD-BF18-A6D3BEDA5023"
Global Const $NOVA_VT_IDXGIDEVICE3_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE3_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE3_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE3_SETPRIVATEDATA = 3   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE3_SETPRIVATEDATAINTERFACE = 4   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE3_GETPRIVATEDATA = 5   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE3_GETPARENT = 6   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE3_GETADAPTER = 7   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE3_CREATESURFACE = 8   ; 5 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE3_QUERYRESOURCERESIDENCY = 9   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE3_SETGPUTHREADPRIORITY = 10   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE3_GETGPUTHREADPRIORITY = 11   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE3_SETMAXIMUMFRAMELATENCY = 12   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE3_GETMAXIMUMFRAMELATENCY = 13   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE3_OFFERRESOURCES = 14   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE3_RECLAIMRESOURCES = 15   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE3_ENQUEUESETEVENT = 16   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGIDEVICE3_TRIM = 17   ; 0 parameter(s) besides This

; --- IDXGIOutput1 : public IDXGIOutput  (dxgi1_2.h)  23 slots  IID 00CDDEA8-939B-4B83-A340-A685226666CC ---
Global Const $NOVA_IID_IDXGIOUTPUT1 = "00CDDEA8-939B-4B83-A340-A685226666CC"
Global Const $NOVA_VT_IDXGIOUTPUT1_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIOUTPUT1_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDXGIOUTPUT1_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDXGIOUTPUT1_SETPRIVATEDATA = 3   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGIOUTPUT1_SETPRIVATEDATAINTERFACE = 4   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIOUTPUT1_GETPRIVATEDATA = 5   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGIOUTPUT1_GETPARENT = 6   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIOUTPUT1_GETDESC = 7   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGIOUTPUT1_GETDISPLAYMODELIST = 8   ; 4 parameter(s) besides This
Global Const $NOVA_VT_IDXGIOUTPUT1_FINDCLOSESTMATCHINGMODE = 9   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGIOUTPUT1_WAITFORVBLANK = 10   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDXGIOUTPUT1_TAKEOWNERSHIP = 11   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDXGIOUTPUT1_RELEASEOWNERSHIP = 12   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDXGIOUTPUT1_GETGAMMACONTROLCAPABILITIES = 13   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGIOUTPUT1_SETGAMMACONTROL = 14   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGIOUTPUT1_GETGAMMACONTROL = 15   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGIOUTPUT1_SETDISPLAYSURFACE = 16   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGIOUTPUT1_GETDISPLAYSURFACEDATA = 17   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGIOUTPUT1_GETFRAMESTATISTICS = 18   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGIOUTPUT1_GETDISPLAYMODELIST1 = 19   ; 4 parameter(s) besides This
Global Const $NOVA_VT_IDXGIOUTPUT1_FINDCLOSESTMATCHINGMODE1 = 20   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDXGIOUTPUT1_GETDISPLAYSURFACEDATA1 = 21   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDXGIOUTPUT1_DUPLICATEOUTPUT = 22   ; 2 parameter(s) besides This

; --- ID3D11Device1 : public ID3D11Device  (d3d11_1.h)  50 slots  IID A04BFB29-08EF-43D6-A49C-A9BDBDCBE686 ---
Global Const $NOVA_IID_ID3D11DEVICE1 = "A04BFB29-08EF-43D6-A49C-A9BDBDCBE686"
Global Const $NOVA_VT_ID3D11DEVICE1_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE1_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE1_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE1_CREATEBUFFER = 3   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE1_CREATETEXTURE1D = 4   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE1_CREATETEXTURE2D = 5   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE1_CREATETEXTURE3D = 6   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE1_CREATESHADERRESOURCEVIEW = 7   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE1_CREATEUNORDEREDACCESSVIEW = 8   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE1_CREATERENDERTARGETVIEW = 9   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE1_CREATEDEPTHSTENCILVIEW = 10   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE1_CREATEINPUTLAYOUT = 11   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE1_CREATEVERTEXSHADER = 12   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE1_CREATEGEOMETRYSHADER = 13   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE1_CREATEGEOMETRYSHADERWITHSTREAMOUTPUT = 14   ; 9 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE1_CREATEPIXELSHADER = 15   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE1_CREATEHULLSHADER = 16   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE1_CREATEDOMAINSHADER = 17   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE1_CREATECOMPUTESHADER = 18   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE1_CREATECLASSLINKAGE = 19   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE1_CREATEBLENDSTATE = 20   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE1_CREATEDEPTHSTENCILSTATE = 21   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE1_CREATERASTERIZERSTATE = 22   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE1_CREATESAMPLERSTATE = 23   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE1_CREATEQUERY = 24   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE1_CREATEPREDICATE = 25   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE1_CREATECOUNTER = 26   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE1_CREATEDEFERREDCONTEXT = 27   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE1_OPENSHAREDRESOURCE = 28   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE1_CHECKFORMATSUPPORT = 29   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE1_CHECKMULTISAMPLEQUALITYLEVELS = 30   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE1_CHECKCOUNTERINFO = 31   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE1_CHECKCOUNTER = 32   ; 9 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE1_CHECKFEATURESUPPORT = 33   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE1_GETPRIVATEDATA = 34   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE1_SETPRIVATEDATA = 35   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE1_SETPRIVATEDATAINTERFACE = 36   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE1_GETFEATURELEVEL = 37   ; 0 parameter(s) besides This [BY-VALUE D3D_FEATURE_LEVEL : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID3D11DEVICE1_GETCREATIONFLAGS = 38   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE1_GETDEVICEREMOVEDREASON = 39   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE1_GETIMMEDIATECONTEXT = 40   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE1_SETEXCEPTIONMODE = 41   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE1_GETEXCEPTIONMODE = 42   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE1_GETIMMEDIATECONTEXT1 = 43   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE1_CREATEDEFERREDCONTEXT1 = 44   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE1_CREATEBLENDSTATE1 = 45   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE1_CREATERASTERIZERSTATE1 = 46   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE1_CREATEDEVICECONTEXTSTATE = 47   ; 7 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE1_OPENSHAREDRESOURCE1 = 48   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICE1_OPENSHAREDRESOURCEBYNAME = 49   ; 4 parameter(s) besides This

; --- ID3D11DeviceContext1 : public ID3D11DeviceContext  (d3d11_1.h)  134 slots  IID BB2C6FAA-B5FB-4082-8E6B-388B8CFA90E1 ---
Global Const $NOVA_IID_ID3D11DEVICECONTEXT1 = "BB2C6FAA-B5FB-4082-8E6B-388B8CFA90E1"
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_GETDEVICE = 3   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_GETPRIVATEDATA = 4   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_SETPRIVATEDATA = 5   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_SETPRIVATEDATAINTERFACE = 6   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_VSSETCONSTANTBUFFERS = 7   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_PSSETSHADERRESOURCES = 8   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_PSSETSHADER = 9   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_PSSETSAMPLERS = 10   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_VSSETSHADER = 11   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_DRAWINDEXED = 12   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_DRAW = 13   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_MAP = 14   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_UNMAP = 15   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_PSSETCONSTANTBUFFERS = 16   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_IASETINPUTLAYOUT = 17   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_IASETVERTEXBUFFERS = 18   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_IASETINDEXBUFFER = 19   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_DRAWINDEXEDINSTANCED = 20   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_DRAWINSTANCED = 21   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_GSSETCONSTANTBUFFERS = 22   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_GSSETSHADER = 23   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_IASETPRIMITIVETOPOLOGY = 24   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_VSSETSHADERRESOURCES = 25   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_VSSETSAMPLERS = 26   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_BEGIN = 27   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_END = 28   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_GETDATA = 29   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_SETPREDICATION = 30   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_GSSETSHADERRESOURCES = 31   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_GSSETSAMPLERS = 32   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_OMSETRENDERTARGETS = 33   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_OMSETRENDERTARGETSANDUNORDEREDACCESSVIEWS = 34   ; 7 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_OMSETBLENDSTATE = 35   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_OMSETDEPTHSTENCILSTATE = 36   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_SOSETTARGETS = 37   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_DRAWAUTO = 38   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_DRAWINDEXEDINSTANCEDINDIRECT = 39   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_DRAWINSTANCEDINDIRECT = 40   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_DISPATCH = 41   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_DISPATCHINDIRECT = 42   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_RSSETSTATE = 43   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_RSSETVIEWPORTS = 44   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_RSSETSCISSORRECTS = 45   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_COPYSUBRESOURCEREGION = 46   ; 8 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_COPYRESOURCE = 47   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_UPDATESUBRESOURCE = 48   ; 6 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_COPYSTRUCTURECOUNT = 49   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_CLEARRENDERTARGETVIEW = 50   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_CLEARUNORDEREDACCESSVIEWUINT = 51   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_CLEARUNORDEREDACCESSVIEWFLOAT = 52   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_CLEARDEPTHSTENCILVIEW = 53   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_GENERATEMIPS = 54   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_SETRESOURCEMINLOD = 55   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_GETRESOURCEMINLOD = 56   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_RESOLVESUBRESOURCE = 57   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_EXECUTECOMMANDLIST = 58   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_HSSETSHADERRESOURCES = 59   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_HSSETSHADER = 60   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_HSSETSAMPLERS = 61   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_HSSETCONSTANTBUFFERS = 62   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_DSSETSHADERRESOURCES = 63   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_DSSETSHADER = 64   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_DSSETSAMPLERS = 65   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_DSSETCONSTANTBUFFERS = 66   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_CSSETSHADERRESOURCES = 67   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_CSSETUNORDEREDACCESSVIEWS = 68   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_CSSETSHADER = 69   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_CSSETSAMPLERS = 70   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_CSSETCONSTANTBUFFERS = 71   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_VSGETCONSTANTBUFFERS = 72   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_PSGETSHADERRESOURCES = 73   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_PSGETSHADER = 74   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_PSGETSAMPLERS = 75   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_VSGETSHADER = 76   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_PSGETCONSTANTBUFFERS = 77   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_IAGETINPUTLAYOUT = 78   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_IAGETVERTEXBUFFERS = 79   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_IAGETINDEXBUFFER = 80   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_GSGETCONSTANTBUFFERS = 81   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_GSGETSHADER = 82   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_IAGETPRIMITIVETOPOLOGY = 83   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_VSGETSHADERRESOURCES = 84   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_VSGETSAMPLERS = 85   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_GETPREDICATION = 86   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_GSGETSHADERRESOURCES = 87   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_GSGETSAMPLERS = 88   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_OMGETRENDERTARGETS = 89   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_OMGETRENDERTARGETSANDUNORDEREDACCESSVIEWS = 90   ; 6 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_OMGETBLENDSTATE = 91   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_OMGETDEPTHSTENCILSTATE = 92   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_SOGETTARGETS = 93   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_RSGETSTATE = 94   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_RSGETVIEWPORTS = 95   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_RSGETSCISSORRECTS = 96   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_HSGETSHADERRESOURCES = 97   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_HSGETSHADER = 98   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_HSGETSAMPLERS = 99   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_HSGETCONSTANTBUFFERS = 100   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_DSGETSHADERRESOURCES = 101   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_DSGETSHADER = 102   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_DSGETSAMPLERS = 103   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_DSGETCONSTANTBUFFERS = 104   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_CSGETSHADERRESOURCES = 105   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_CSGETUNORDEREDACCESSVIEWS = 106   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_CSGETSHADER = 107   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_CSGETSAMPLERS = 108   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_CSGETCONSTANTBUFFERS = 109   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_CLEARSTATE = 110   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_FLUSH = 111   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_GETTYPE = 112   ; 0 parameter(s) besides This [BY-VALUE D3D11_DEVICE_CONTEXT_TYPE : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_GETCONTEXTFLAGS = 113   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_FINISHCOMMANDLIST = 114   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_COPYSUBRESOURCEREGION1 = 115   ; 9 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_UPDATESUBRESOURCE1 = 116   ; 7 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_DISCARDRESOURCE = 117   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_DISCARDVIEW = 118   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_VSSETCONSTANTBUFFERS1 = 119   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_HSSETCONSTANTBUFFERS1 = 120   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_DSSETCONSTANTBUFFERS1 = 121   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_GSSETCONSTANTBUFFERS1 = 122   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_PSSETCONSTANTBUFFERS1 = 123   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_CSSETCONSTANTBUFFERS1 = 124   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_VSGETCONSTANTBUFFERS1 = 125   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_HSGETCONSTANTBUFFERS1 = 126   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_DSGETCONSTANTBUFFERS1 = 127   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_GSGETCONSTANTBUFFERS1 = 128   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_PSGETCONSTANTBUFFERS1 = 129   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_CSGETCONSTANTBUFFERS1 = 130   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_SWAPDEVICECONTEXTSTATE = 131   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_CLEARVIEW = 132   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID3D11DEVICECONTEXT1_DISCARDVIEW1 = 133   ; 3 parameter(s) besides This

; --- ID3D11Texture2D1 : public ID3D11Texture2D  (d3d11_3.h)  12 slots  IID 51218251-1E33-4617-9CCB-4D3A4367E7BB ---
Global Const $NOVA_IID_ID3D11TEXTURE2D1 = "51218251-1E33-4617-9CCB-4D3A4367E7BB"
Global Const $NOVA_VT_ID3D11TEXTURE2D1_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11TEXTURE2D1_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID3D11TEXTURE2D1_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID3D11TEXTURE2D1_GETDEVICE = 3   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11TEXTURE2D1_GETPRIVATEDATA = 4   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11TEXTURE2D1_SETPRIVATEDATA = 5   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID3D11TEXTURE2D1_SETPRIVATEDATAINTERFACE = 6   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID3D11TEXTURE2D1_GETTYPE = 7   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11TEXTURE2D1_SETEVICTIONPRIORITY = 8   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11TEXTURE2D1_GETEVICTIONPRIORITY = 9   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID3D11TEXTURE2D1_GETDESC = 10   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID3D11TEXTURE2D1_GETDESC1 = 11   ; 1 parameter(s) besides This

; --- ID2D1DeviceContext1 : public ID2D1DeviceContext  (d2d1_2.h)  95 slots  IID D37F57E4-6908-459F-A199-E72F24F79987 ---
Global Const $NOVA_IID_ID2D1DEVICECONTEXT1 = "D37F57E4-6908-459F-A199-E72F24F79987"
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_GETFACTORY = 3   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_CREATEBITMAP = 4   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_CREATEBITMAPFROMWICBITMAP = 5   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_CREATESHAREDBITMAP = 6   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_CREATEBITMAPBRUSH = 7   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_CREATESOLIDCOLORBRUSH = 8   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_CREATEGRADIENTSTOPCOLLECTION = 9   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_CREATELINEARGRADIENTBRUSH = 10   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_CREATERADIALGRADIENTBRUSH = 11   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_CREATECOMPATIBLERENDERTARGET = 12   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_CREATELAYER = 13   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_CREATEMESH = 14   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_DRAWLINE = 15   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_DRAWRECTANGLE = 16   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_FILLRECTANGLE = 17   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_DRAWROUNDEDRECTANGLE = 18   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_FILLROUNDEDRECTANGLE = 19   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_DRAWELLIPSE = 20   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_FILLELLIPSE = 21   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_DRAWGEOMETRY = 22   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_FILLGEOMETRY = 23   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_FILLMESH = 24   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_FILLOPACITYMASK = 25   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_DRAWBITMAP = 26   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_DRAWTEXT = 27   ; 7 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_DRAWTEXTLAYOUT = 28   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_DRAWGLYPHRUN = 29   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_SETTRANSFORM = 30   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_GETTRANSFORM = 31   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_SETANTIALIASMODE = 32   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_GETANTIALIASMODE = 33   ; 0 parameter(s) besides This [BY-VALUE D2D1_ANTIALIAS_MODE : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_SETTEXTANTIALIASMODE = 34   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_GETTEXTANTIALIASMODE = 35   ; 0 parameter(s) besides This [BY-VALUE D2D1_TEXT_ANTIALIAS_MODE : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_SETTEXTRENDERINGPARAMS = 36   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_GETTEXTRENDERINGPARAMS = 37   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_SETTAGS = 38   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_GETTAGS = 39   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_PUSHLAYER = 40   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_POPLAYER = 41   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_FLUSH = 42   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_SAVEDRAWINGSTATE = 43   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_RESTOREDRAWINGSTATE = 44   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_PUSHAXISALIGNEDCLIP = 45   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_POPAXISALIGNEDCLIP = 46   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_CLEAR = 47   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_BEGINDRAW = 48   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_ENDDRAW = 49   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_GETPIXELFORMAT = 50   ; 0 parameter(s) besides This [BY-VALUE D2D1_PIXEL_FORMAT : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_SETDPI = 51   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_GETDPI = 52   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_GETSIZE = 53   ; 0 parameter(s) besides This [BY-VALUE D2D1_SIZE_F : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_GETPIXELSIZE = 54   ; 0 parameter(s) besides This [BY-VALUE D2D1_SIZE_U : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_GETMAXIMUMBITMAPSIZE = 55   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_ISSUPPORTED = 56   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_CREATEBITMAP__2 = 57   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_CREATEBITMAPFROMWICBITMAP__2 = 58   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_CREATECOLORCONTEXT = 59   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_CREATECOLORCONTEXTFROMFILENAME = 60   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_CREATECOLORCONTEXTFROMWICCOLORCONTEXT = 61   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_CREATEBITMAPFROMDXGISURFACE = 62   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_CREATEEFFECT = 63   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_CREATEGRADIENTSTOPCOLLECTION__2 = 64   ; 8 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_CREATEIMAGEBRUSH = 65   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_CREATEBITMAPBRUSH__2 = 66   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_CREATECOMMANDLIST = 67   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_ISDXGIFORMATSUPPORTED = 68   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_ISBUFFERPRECISIONSUPPORTED = 69   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_GETIMAGELOCALBOUNDS = 70   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_GETIMAGEWORLDBOUNDS = 71   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_GETGLYPHRUNWORLDBOUNDS = 72   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_GETDEVICE = 73   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_SETTARGET = 74   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_GETTARGET = 75   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_SETRENDERINGCONTROLS = 76   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_GETRENDERINGCONTROLS = 77   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_SETPRIMITIVEBLEND = 78   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_GETPRIMITIVEBLEND = 79   ; 0 parameter(s) besides This [BY-VALUE D2D1_PRIMITIVE_BLEND : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_SETUNITMODE = 80   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_GETUNITMODE = 81   ; 0 parameter(s) besides This [BY-VALUE D2D1_UNIT_MODE : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_DRAWGLYPHRUN__2 = 82   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_DRAWIMAGE = 83   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_DRAWGDIMETAFILE = 84   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_DRAWBITMAP__2 = 85   ; 6 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_PUSHLAYER__2 = 86   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_INVALIDATEEFFECTINPUTRECTANGLE = 87   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_GETEFFECTINVALIDRECTANGLECOUNT = 88   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_GETEFFECTINVALIDRECTANGLES = 89   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_GETEFFECTREQUIREDINPUTRECTANGLES = 90   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_FILLOPACITYMASK__2 = 91   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_CREATEFILLEDGEOMETRYREALIZATION = 92   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_CREATESTROKEDGEOMETRYREALIZATION = 93   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT1_DRAWGEOMETRYREALIZATION = 94   ; 2 parameter(s) besides This

; --- ID2D1DeviceContext2 : public ID2D1DeviceContext1  (d2d1_3.h)  106 slots  IID 394EA6A3-0C34-4321-950B-6CA20F0BE6C7 ---
Global Const $NOVA_IID_ID2D1DEVICECONTEXT2 = "394EA6A3-0C34-4321-950B-6CA20F0BE6C7"
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_GETFACTORY = 3   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_CREATEBITMAP = 4   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_CREATEBITMAPFROMWICBITMAP = 5   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_CREATESHAREDBITMAP = 6   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_CREATEBITMAPBRUSH = 7   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_CREATESOLIDCOLORBRUSH = 8   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_CREATEGRADIENTSTOPCOLLECTION = 9   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_CREATELINEARGRADIENTBRUSH = 10   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_CREATERADIALGRADIENTBRUSH = 11   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_CREATECOMPATIBLERENDERTARGET = 12   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_CREATELAYER = 13   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_CREATEMESH = 14   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_DRAWLINE = 15   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_DRAWRECTANGLE = 16   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_FILLRECTANGLE = 17   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_DRAWROUNDEDRECTANGLE = 18   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_FILLROUNDEDRECTANGLE = 19   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_DRAWELLIPSE = 20   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_FILLELLIPSE = 21   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_DRAWGEOMETRY = 22   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_FILLGEOMETRY = 23   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_FILLMESH = 24   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_FILLOPACITYMASK = 25   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_DRAWBITMAP = 26   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_DRAWTEXT = 27   ; 7 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_DRAWTEXTLAYOUT = 28   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_DRAWGLYPHRUN = 29   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_SETTRANSFORM = 30   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_GETTRANSFORM = 31   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_SETANTIALIASMODE = 32   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_GETANTIALIASMODE = 33   ; 0 parameter(s) besides This [BY-VALUE D2D1_ANTIALIAS_MODE : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_SETTEXTANTIALIASMODE = 34   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_GETTEXTANTIALIASMODE = 35   ; 0 parameter(s) besides This [BY-VALUE D2D1_TEXT_ANTIALIAS_MODE : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_SETTEXTRENDERINGPARAMS = 36   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_GETTEXTRENDERINGPARAMS = 37   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_SETTAGS = 38   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_GETTAGS = 39   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_PUSHLAYER = 40   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_POPLAYER = 41   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_FLUSH = 42   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_SAVEDRAWINGSTATE = 43   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_RESTOREDRAWINGSTATE = 44   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_PUSHAXISALIGNEDCLIP = 45   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_POPAXISALIGNEDCLIP = 46   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_CLEAR = 47   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_BEGINDRAW = 48   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_ENDDRAW = 49   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_GETPIXELFORMAT = 50   ; 0 parameter(s) besides This [BY-VALUE D2D1_PIXEL_FORMAT : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_SETDPI = 51   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_GETDPI = 52   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_GETSIZE = 53   ; 0 parameter(s) besides This [BY-VALUE D2D1_SIZE_F : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_GETPIXELSIZE = 54   ; 0 parameter(s) besides This [BY-VALUE D2D1_SIZE_U : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_GETMAXIMUMBITMAPSIZE = 55   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_ISSUPPORTED = 56   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_CREATEBITMAP__2 = 57   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_CREATEBITMAPFROMWICBITMAP__2 = 58   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_CREATECOLORCONTEXT = 59   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_CREATECOLORCONTEXTFROMFILENAME = 60   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_CREATECOLORCONTEXTFROMWICCOLORCONTEXT = 61   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_CREATEBITMAPFROMDXGISURFACE = 62   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_CREATEEFFECT = 63   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_CREATEGRADIENTSTOPCOLLECTION__2 = 64   ; 8 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_CREATEIMAGEBRUSH = 65   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_CREATEBITMAPBRUSH__2 = 66   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_CREATECOMMANDLIST = 67   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_ISDXGIFORMATSUPPORTED = 68   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_ISBUFFERPRECISIONSUPPORTED = 69   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_GETIMAGELOCALBOUNDS = 70   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_GETIMAGEWORLDBOUNDS = 71   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_GETGLYPHRUNWORLDBOUNDS = 72   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_GETDEVICE = 73   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_SETTARGET = 74   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_GETTARGET = 75   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_SETRENDERINGCONTROLS = 76   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_GETRENDERINGCONTROLS = 77   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_SETPRIMITIVEBLEND = 78   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_GETPRIMITIVEBLEND = 79   ; 0 parameter(s) besides This [BY-VALUE D2D1_PRIMITIVE_BLEND : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_SETUNITMODE = 80   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_GETUNITMODE = 81   ; 0 parameter(s) besides This [BY-VALUE D2D1_UNIT_MODE : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_DRAWGLYPHRUN__2 = 82   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_DRAWIMAGE = 83   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_DRAWGDIMETAFILE = 84   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_DRAWBITMAP__2 = 85   ; 6 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_PUSHLAYER__2 = 86   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_INVALIDATEEFFECTINPUTRECTANGLE = 87   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_GETEFFECTINVALIDRECTANGLECOUNT = 88   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_GETEFFECTINVALIDRECTANGLES = 89   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_GETEFFECTREQUIREDINPUTRECTANGLES = 90   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_FILLOPACITYMASK__2 = 91   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_CREATEFILLEDGEOMETRYREALIZATION = 92   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_CREATESTROKEDGEOMETRYREALIZATION = 93   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_DRAWGEOMETRYREALIZATION = 94   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_CREATEINK = 95   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_CREATEINKSTYLE = 96   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_CREATEGRADIENTMESH = 97   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_CREATEIMAGESOURCEFROMWIC = 98   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_CREATELOOKUPTABLE3D = 99   ; 6 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_CREATEIMAGESOURCEFROMDXGI = 100   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_GETGRADIENTMESHWORLDBOUNDS = 101   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_DRAWINK = 102   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_DRAWGRADIENTMESH = 103   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_DRAWGDIMETAFILE__2 = 104   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICECONTEXT2_CREATETRANSFORMEDIMAGESOURCE = 105   ; 3 parameter(s) besides This

; --- ID2D1Device1 : public ID2D1Device  (d2d1_2.h)  12 slots  IID D21768E1-23A4-4823-A14B-7C3EBA85D658 ---
Global Const $NOVA_IID_ID2D1DEVICE1 = "D21768E1-23A4-4823-A14B-7C3EBA85D658"
Global Const $NOVA_VT_ID2D1DEVICE1_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICE1_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICE1_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICE1_GETFACTORY = 3   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICE1_CREATEDEVICECONTEXT = 4   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICE1_CREATEPRINTCONTROL = 5   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICE1_SETMAXIMUMTEXTUREMEMORY = 6   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICE1_GETMAXIMUMTEXTUREMEMORY = 7   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICE1_CLEARRESOURCES = 8   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICE1_GETRENDERINGPRIORITY = 9   ; 0 parameter(s) besides This [BY-VALUE D2D1_RENDERING_PRIORITY : struct returned, x86 ABI = hidden buffer]
Global Const $NOVA_VT_ID2D1DEVICE1_SETRENDERINGPRIORITY = 10   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1DEVICE1_CREATEDEVICECONTEXT__2 = 11   ; 2 parameter(s) besides This

; --- ID2D1Factory2 : public ID2D1Factory1  (d2d1_2.h)  28 slots  IID 94F81A73-9212-4376-9C58-B16A3A0D3992 ---
Global Const $NOVA_IID_ID2D1FACTORY2 = "94F81A73-9212-4376-9C58-B16A3A0D3992"
Global Const $NOVA_VT_ID2D1FACTORY2_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY2_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY2_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY2_RELOADSYSTEMMETRICS = 3   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY2_GETDESKTOPDPI = 4   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY2_CREATERECTANGLEGEOMETRY = 5   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY2_CREATEROUNDEDRECTANGLEGEOMETRY = 6   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY2_CREATEELLIPSEGEOMETRY = 7   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY2_CREATEGEOMETRYGROUP = 8   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY2_CREATETRANSFORMEDGEOMETRY = 9   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY2_CREATEPATHGEOMETRY = 10   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY2_CREATESTROKESTYLE = 11   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY2_CREATEDRAWINGSTATEBLOCK = 12   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY2_CREATEWICBITMAPRENDERTARGET = 13   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY2_CREATEHWNDRENDERTARGET = 14   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY2_CREATEDXGISURFACERENDERTARGET = 15   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY2_CREATEDCRENDERTARGET = 16   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY2_CREATEDEVICE = 17   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY2_CREATESTROKESTYLE__2 = 18   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY2_CREATEPATHGEOMETRY__2 = 19   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY2_CREATEDRAWINGSTATEBLOCK__2 = 20   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY2_CREATEGDIMETAFILE = 21   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY2_REGISTEREFFECTFROMSTREAM = 22   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY2_REGISTEREFFECTFROMSTRING = 23   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY2_UNREGISTEREFFECT = 24   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY2_GETREGISTEREDEFFECTS = 25   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY2_GETEFFECTPROPERTIES = 26   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY2_CREATEDEVICE__2 = 27   ; 2 parameter(s) besides This

; --- ID2D1Factory3 : public ID2D1Factory2  (d2d1_3.h)  29 slots  IID 0869759F-4F00-413F-B03E-2BDA45404D0F ---
Global Const $NOVA_IID_ID2D1FACTORY3 = "0869759F-4F00-413F-B03E-2BDA45404D0F"
Global Const $NOVA_VT_ID2D1FACTORY3_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY3_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY3_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY3_RELOADSYSTEMMETRICS = 3   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY3_GETDESKTOPDPI = 4   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY3_CREATERECTANGLEGEOMETRY = 5   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY3_CREATEROUNDEDRECTANGLEGEOMETRY = 6   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY3_CREATEELLIPSEGEOMETRY = 7   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY3_CREATEGEOMETRYGROUP = 8   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY3_CREATETRANSFORMEDGEOMETRY = 9   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY3_CREATEPATHGEOMETRY = 10   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY3_CREATESTROKESTYLE = 11   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY3_CREATEDRAWINGSTATEBLOCK = 12   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY3_CREATEWICBITMAPRENDERTARGET = 13   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY3_CREATEHWNDRENDERTARGET = 14   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY3_CREATEDXGISURFACERENDERTARGET = 15   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY3_CREATEDCRENDERTARGET = 16   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY3_CREATEDEVICE = 17   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY3_CREATESTROKESTYLE__2 = 18   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY3_CREATEPATHGEOMETRY__2 = 19   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY3_CREATEDRAWINGSTATEBLOCK__2 = 20   ; 3 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY3_CREATEGDIMETAFILE = 21   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY3_REGISTEREFFECTFROMSTREAM = 22   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY3_REGISTEREFFECTFROMSTRING = 23   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY3_UNREGISTEREFFECT = 24   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY3_GETREGISTEREDEFFECTS = 25   ; 4 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY3_GETEFFECTPROPERTIES = 26   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY3_CREATEDEVICE__2 = 27   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1FACTORY3_CREATEDEVICE__3 = 28   ; 2 parameter(s) besides This

; --- ID2D1PrintControl : public IUnknown  (d2d1_1.h)  5 slots  IID 2C1D867D-C290-41C8-AE7E-34A98702E9A5  [order cross-checked against the reference, after-iunknown convention] ---
Global Const $NOVA_IID_ID2D1PRINTCONTROL = "2C1D867D-C290-41C8-AE7E-34A98702E9A5"   ; IID also present in the reference
Global Const $NOVA_VT_ID2D1PRINTCONTROL_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1PRINTCONTROL_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1PRINTCONTROL_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1PRINTCONTROL_ADDPAGE = 3   ; 5 parameter(s) besides This
Global Const $NOVA_VT_ID2D1PRINTCONTROL_CLOSE = 4   ; 0 parameter(s) besides This

; --- ID2D1GdiMetafile : public ID2D1Resource  (d2d1_1.h)  6 slots  IID 2F543DC3-CFC1-4211-864F-CFD91C6F3395  [order cross-checked against the reference, after-iunknown convention] ---
Global Const $NOVA_IID_ID2D1GDIMETAFILE = "2F543DC3-CFC1-4211-864F-CFD91C6F3395"   ; IID also present in the reference
Global Const $NOVA_VT_ID2D1GDIMETAFILE_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GDIMETAFILE_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GDIMETAFILE_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GDIMETAFILE_GETFACTORY = 3   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GDIMETAFILE_STREAM = 4   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GDIMETAFILE_GETBOUNDS = 5   ; 1 parameter(s) besides This

; --- ID2D1GdiMetafile1 : public ID2D1GdiMetafile  (d2d1_3.h)  8 slots  IID 2E69F9E8-DD3F-4BF9-95BA-C04F49D788DF ---
Global Const $NOVA_IID_ID2D1GDIMETAFILE1 = "2E69F9E8-DD3F-4BF9-95BA-C04F49D788DF"
Global Const $NOVA_VT_ID2D1GDIMETAFILE1_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GDIMETAFILE1_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GDIMETAFILE1_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GDIMETAFILE1_GETFACTORY = 3   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GDIMETAFILE1_STREAM = 4   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GDIMETAFILE1_GETBOUNDS = 5   ; 1 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GDIMETAFILE1_GETDPI = 6   ; 2 parameter(s) besides This
Global Const $NOVA_VT_ID2D1GDIMETAFILE1_GETSOURCEBOUNDS = 7   ; 1 parameter(s) besides This

; --- IDirectSound : public IUnknown  (dsound.h)  11 slots  IID 279AFA83-4981-11CE-A521-0020AF0BE560 ---
;   CAVEAT Wine omits CreateListener and SetPrimaryBufferFormat: indexes 11+ exist on Windows but are NOT emitted here - slots 3 to 10 are exact.
Global Const $NOVA_IID_IDIRECTSOUND = "279AFA83-4981-11CE-A521-0020AF0BE560"
Global Const $NOVA_VT_IDIRECTSOUND_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUND_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUND_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUND_CREATESOUNDBUFFER = 3   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUND_GETCAPS = 4   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUND_DUPLICATESOUNDBUFFER = 5   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUND_SETCOOPERATIVELEVEL = 6   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUND_COMPACT = 7   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUND_GETSPEAKERCONFIG = 8   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUND_SETSPEAKERCONFIG = 9   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUND_INITIALIZE = 10   ; 1 parameter(s) besides This

; --- IDirectSound8 : public IUnknown  (dsound.h)  12 slots  IID C50A7E93-F395-4834-9EF6-7FA99DE50966 ---
;   CAVEAT Wine declares VerifyCertification at 11; the Windows table has CreateListener 11, SetPrimaryBufferFormat 12, SetDolbyAC3OutputEnabled 13, GetDolbyAC3OutputEnabled 14, CreateSoundBuffer8 15, Restore 16 - only slots 3 to 10 are exact.
Global Const $NOVA_IID_IDIRECTSOUND8 = "C50A7E93-F395-4834-9EF6-7FA99DE50966"
Global Const $NOVA_VT_IDIRECTSOUND8_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUND8_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUND8_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUND8_CREATESOUNDBUFFER = 3   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUND8_GETCAPS = 4   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUND8_DUPLICATESOUNDBUFFER = 5   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUND8_SETCOOPERATIVELEVEL = 6   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUND8_COMPACT = 7   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUND8_GETSPEAKERCONFIG = 8   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUND8_SETSPEAKERCONFIG = 9   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUND8_INITIALIZE = 10   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUND8_VERIFYCERTIFICATION = 11   ; 1 parameter(s) besides This

; --- IDirectSoundBuffer : public IUnknown  (dsound.h)  21 slots  IID 279AFA85-4981-11CE-A521-0020AF0BE560 ---
Global Const $NOVA_IID_IDIRECTSOUNDBUFFER = "279AFA85-4981-11CE-A521-0020AF0BE560"
Global Const $NOVA_VT_IDIRECTSOUNDBUFFER_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUNDBUFFER_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUNDBUFFER_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUNDBUFFER_GETCAPS = 3   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUNDBUFFER_GETCURRENTPOSITION = 4   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUNDBUFFER_GETFORMAT = 5   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUNDBUFFER_GETVOLUME = 6   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUNDBUFFER_GETPAN = 7   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUNDBUFFER_GETFREQUENCY = 8   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUNDBUFFER_GETSTATUS = 9   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUNDBUFFER_INITIALIZE = 10   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUNDBUFFER_LOCK = 11   ; 7 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUNDBUFFER_PLAY = 12   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUNDBUFFER_SETCURRENTPOSITION = 13   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUNDBUFFER_SETFORMAT = 14   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUNDBUFFER_SETVOLUME = 15   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUNDBUFFER_SETPAN = 16   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUNDBUFFER_SETFREQUENCY = 17   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUNDBUFFER_STOP = 18   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUNDBUFFER_UNLOCK = 19   ; 4 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUNDBUFFER_RESTORE = 20   ; 0 parameter(s) besides This

; --- IDirectSoundBuffer8 : public IUnknown  (dsound.h)  24 slots  IID 6825A449-7524-4D82-920F-50E36AB3AB1E ---
Global Const $NOVA_IID_IDIRECTSOUNDBUFFER8 = "6825A449-7524-4D82-920F-50E36AB3AB1E"
Global Const $NOVA_VT_IDIRECTSOUNDBUFFER8_QUERYINTERFACE = 0   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUNDBUFFER8_ADDREF = 1   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUNDBUFFER8_RELEASE = 2   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUNDBUFFER8_GETCAPS = 3   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUNDBUFFER8_GETCURRENTPOSITION = 4   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUNDBUFFER8_GETFORMAT = 5   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUNDBUFFER8_GETVOLUME = 6   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUNDBUFFER8_GETPAN = 7   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUNDBUFFER8_GETFREQUENCY = 8   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUNDBUFFER8_GETSTATUS = 9   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUNDBUFFER8_INITIALIZE = 10   ; 2 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUNDBUFFER8_LOCK = 11   ; 7 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUNDBUFFER8_PLAY = 12   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUNDBUFFER8_SETCURRENTPOSITION = 13   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUNDBUFFER8_SETFORMAT = 14   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUNDBUFFER8_SETVOLUME = 15   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUNDBUFFER8_SETPAN = 16   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUNDBUFFER8_SETFREQUENCY = 17   ; 1 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUNDBUFFER8_STOP = 18   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUNDBUFFER8_UNLOCK = 19   ; 4 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUNDBUFFER8_RESTORE = 20   ; 0 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUNDBUFFER8_SETFX = 21   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUNDBUFFER8_ACQUIRERESOURCES = 22   ; 3 parameter(s) besides This
Global Const $NOVA_VT_IDIRECTSOUNDBUFFER8_GETOBJECTINPATH = 23   ; 4 parameter(s) besides This


; --- CLSID and format GUIDs (wincodec.h, dcommon.h) : pass through __Nova_IID ---
Global Const $NOVA_CATID_WICBITMAPDECODERS = "7ED96837-96F0-4812-B211-F13C24117ED3"
Global Const $NOVA_CATID_WICBITMAPENCODERS = "AC757296-3522-4E11-9862-C17BE5A1767E"
Global Const $NOVA_CATID_WICFORMATCONVERTERS = "7835EAE8-BF14-49D1-93CE-533A407B2248"
Global Const $NOVA_CATID_WICMETADATAREADER = "05AF94D8-7174-4CD2-BE4A-4124B80EE4B8"
Global Const $NOVA_CATID_WICMETADATAWRITER = "ABE3B9A4-257D-4B97-BD1A-294AF496222E"
Global Const $NOVA_CATID_WICPIXELFORMATS = "2B46E70F-CDA7-473E-89F6-DC9630A2390B"
Global Const $NOVA_CLSID_DIRECTSOUND = "47D4D946-62E8-11CF-93BC-444553540000"
Global Const $NOVA_CLSID_DIRECTSOUND8 = "3901CC3F-84B5-4FA4-BA35-AA8172B8A09B"
Global Const $NOVA_CLSID_DIRECTSOUNDCAPTURE = "B0210780-89CD-11D0-AF08-00A0C925CD16"
Global Const $NOVA_CLSID_DIRECTSOUNDCAPTURE8 = "E4BCAC13-7F99-4908-9A8E-74E3BF24B6E1"
Global Const $NOVA_CLSID_DIRECTSOUNDFULLDUPLEX = "FEA4300C-7959-4147-B26A-2377B9E7A91D"
Global Const $NOVA_CLSID_WICADNGDECODER = "981D9411-909E-42A7-8F5D-A747FF052EDB"
Global Const $NOVA_CLSID_WICBMPDECODER = "6B462062-7CBF-400D-9FDB-813DD10F2778"
Global Const $NOVA_CLSID_WICBMPENCODER = "69BE8BB4-D66D-47C8-865A-ED1589433782"
Global Const $NOVA_CLSID_WICDDSDECODER = "9053699F-A341-429D-9E90-EE437CF80C73"
Global Const $NOVA_CLSID_WICDDSENCODER = "A61DDE94-66CE-4AC1-881B-71680588895E"
Global Const $NOVA_CLSID_WICDEFAULTFORMATCONVERTER = "1A3F11DC-B514-4B17-8C5F-2154513852F1"
Global Const $NOVA_CLSID_WICFORMATCONVERTERHIGHCOLOR = "AC75D454-9F37-48F8-B972-4E19BC856011"
Global Const $NOVA_CLSID_WICFORMATCONVERTERNCHANNEL = "C17CABB2-D4A3-47D7-A557-339B2EFBD4F1"
Global Const $NOVA_CLSID_WICFORMATCONVERTERWMPHOTO = "9CB5172B-D600-46BA-AB77-77BB7E3A00D9"
Global Const $NOVA_CLSID_WICGIFDECODER = "381DDA3C-9CE9-4834-A23E-1F98F8FC52BE"
Global Const $NOVA_CLSID_WICGIFENCODER = "114F5598-0B22-40A0-86A1-C83EA495ADBD"
Global Const $NOVA_CLSID_WICHEIFDECODER = "E9A4A80A-44FE-4DE4-8971-7150B10A5199"
Global Const $NOVA_CLSID_WICHEIFENCODER = "0DBECEC1-9EB3-4860-9C6F-DDBE86634575"
Global Const $NOVA_CLSID_WICICODECODER = "C61BFCDF-2E0F-4AAD-A8D7-E06BAFEBCDFE"
Global Const $NOVA_CLSID_WICIMAGINGCATEGORIES = "FAE3D380-FEA4-4623-8C75-C6B61110B681"
Global Const $NOVA_CLSID_WICIMAGINGFACTORY = "CACAF262-9370-4615-A13B-9F5539DA4C0A"
Global Const $NOVA_CLSID_WICIMAGINGFACTORY1 = "CACAF262-9370-4615-A13B-9F5539DA4C0A"
Global Const $NOVA_CLSID_WICIMAGINGFACTORY2 = "317D06E8-5F24-433D-BDF7-79CE68D8ABC2"
Global Const $NOVA_CLSID_WICJPEGDECODER = "9456A480-E88B-43EA-9E73-0B2D9B71B1CA"
Global Const $NOVA_CLSID_WICJPEGENCODER = "1A34F5C1-4A5A-46DC-B644-1F4567E7A676"
Global Const $NOVA_CLSID_WICJPEGQUALCOMMPHONEENCODER = "68ED5C62-F534-4979-B2B3-686A12B2B34C"
Global Const $NOVA_CLSID_WICPLANARFORMATCONVERTER = "184132B8-32F8-4784-9131-DD7224B23438"
Global Const $NOVA_CLSID_WICPNGDECODER = "389EA17B-5078-4CDE-B6EF-25C15175C751"
Global Const $NOVA_CLSID_WICPNGDECODER1 = "389EA17B-5078-4CDE-B6EF-25C15175C751"
Global Const $NOVA_CLSID_WICPNGDECODER2 = "E018945B-AA86-4008-9BD4-6777A1E40C11"
Global Const $NOVA_CLSID_WICPNGENCODER = "27949969-876A-41D7-9447-568F6A35A4DC"
Global Const $NOVA_CLSID_WICRAWDECODER = "41945702-8302-44A6-9445-AC98E8AFA086"
Global Const $NOVA_CLSID_WICTIFFDECODER = "B54E85D9-FE23-499F-8B88-6ACEA713752B"
Global Const $NOVA_CLSID_WICTIFFENCODER = "0131BE10-2001-4C5F-A9B0-CC88FAB64CE8"
Global Const $NOVA_CLSID_WICWEBPDECODER = "7693E886-51C9-4070-8419-9F70738EC8FA"
Global Const $NOVA_CLSID_WICWMPDECODER = "A26CEC36-234C-4950-AE16-E34AACE71D0D"
Global Const $NOVA_CLSID_WICWMPENCODER = "AC4CE3CB-E1C1-44CD-8215-5A1665509EC2"
Global Const $NOVA_GUID_ALL_OBJECTS = "AA114DE5-C262-4169-A1C8-23D698CC73B5"
Global Const $NOVA_GUID_CONTAINERFORMATADNG = "F3FF6D0D-38C0-41C4-B1FE-1F3824F17B84"
Global Const $NOVA_GUID_CONTAINERFORMATBMP = "0AF1D87E-FCFE-4188-BDEB-A7906471CBE3"
Global Const $NOVA_GUID_CONTAINERFORMATDDS = "9967CB95-2E85-4AC8-8CA2-83D7CCD425C9"
Global Const $NOVA_GUID_CONTAINERFORMATGIF = "1F8A5601-7D4D-4CBD-9C82-1BC8D4EEB9A5"
Global Const $NOVA_GUID_CONTAINERFORMATHEIF = "E1E62521-6787-405B-A339-500715B5763F"
Global Const $NOVA_GUID_CONTAINERFORMATICO = "A3A860C4-338F-4C17-919A-FBA4B5628F21"
Global Const $NOVA_GUID_CONTAINERFORMATJPEG = "19E4A5AA-5662-4FC5-A0C0-1758028E1057"
Global Const $NOVA_GUID_CONTAINERFORMATPNG = "1B7CFAF4-713F-473C-BBCD-6137425FAEAF"
Global Const $NOVA_GUID_CONTAINERFORMATRAW = "FE99CE60-F19C-433C-A3AE-00ACEFA9CA21"
Global Const $NOVA_GUID_CONTAINERFORMATTIFF = "163BCC30-E2E9-4F0B-961D-A3E9FDB788A3"
Global Const $NOVA_GUID_CONTAINERFORMATWEBP = "E094B0E2-67F2-45B3-B0EA-115337CA7CF3"
Global Const $NOVA_GUID_CONTAINERFORMATWMP = "57A37CAA-367A-4540-916B-F183C5093A4B"
Global Const $NOVA_GUID_DSCFX_CLASS_AEC = "BF963D80-C559-11D0-8A2B-00A0C9255AC1"
Global Const $NOVA_GUID_DSCFX_CLASS_NS = "E07F903F-62FD-4E60-8CDD-DEA7236665B5"
Global Const $NOVA_GUID_DSCFX_MS_AEC = "CDEBB919-379A-488A-8765-F53CFD36DE40"
Global Const $NOVA_GUID_DSCFX_MS_NS = "11C5C73B-66E9-4BA1-A0BA-E814C6EED92D"
Global Const $NOVA_GUID_DSCFX_SYSTEM_AEC = "1C22C56D-9879-4F5B-A389-27996DDC2810"
Global Const $NOVA_GUID_DSCFX_SYSTEM_NS = "5AB0882E-7274-4516-877D-4EEE99BA4FD0"
Global Const $NOVA_GUID_DSFX_STANDARD_CHORUS = "EFE6629C-81F7-4281-BD91-C9D604A95AF6"
Global Const $NOVA_GUID_DSFX_STANDARD_COMPRESSOR = "EF011F79-4000-406D-87AF-BFFB3FC39D57"
Global Const $NOVA_GUID_DSFX_STANDARD_DISTORTION = "EF114C90-CD1D-484E-96E5-09CFAF912A21"
Global Const $NOVA_GUID_DSFX_STANDARD_ECHO = "EF3E932C-D40B-4F51-8CCF-3F98F1B29D5D"
Global Const $NOVA_GUID_DSFX_STANDARD_FLANGER = "EFCA3D92-DFD8-4672-A603-7420894BAD98"
Global Const $NOVA_GUID_DSFX_STANDARD_GARGLE = "DAFD8210-5711-4B91-9FE3-F75B7AE279BF"
Global Const $NOVA_GUID_DSFX_STANDARD_I3DL2REVERB = "EF985E71-D5C7-42D4-BA4D-2D073E2E96F4"
Global Const $NOVA_GUID_DSFX_STANDARD_PARAMEQ = "120CED89-3BF4-4173-A132-3CB406CF3231"
Global Const $NOVA_GUID_DSFX_WAVES_REVERB = "87FC0268-9A55-4360-95AA-004A1D9DE26C"
Global Const $NOVA_GUID_VENDORMICROSOFT = "F0E749CA-EDEF-4589-A73A-EE0E626A2A2B"
Global Const $NOVA_GUID_VENDORMICROSOFTBUILTIN = "257A30FD-06B6-462B-AEA4-63F70B86E533"
Global Const $NOVA_GUID_WICPIXELFORMAT112BPP6CHANNELSALPHA = "6FDDC324-4E03-4BFE-B185-3D77768DC937"
Global Const $NOVA_GUID_WICPIXELFORMAT112BPP7CHANNELS = "6FDDC324-4E03-4BFE-B185-3D77768DC92A"
Global Const $NOVA_GUID_WICPIXELFORMAT128BPP7CHANNELSALPHA = "6FDDC324-4E03-4BFE-B185-3D77768DC938"
Global Const $NOVA_GUID_WICPIXELFORMAT128BPP8CHANNELS = "6FDDC324-4E03-4BFE-B185-3D77768DC92B"
Global Const $NOVA_GUID_WICPIXELFORMAT128BPPPRGBAFLOAT = "6FDDC324-4E03-4BFE-B185-3D77768DC91A"
Global Const $NOVA_GUID_WICPIXELFORMAT128BPPRGBAFIXEDPOINT = "6FDDC324-4E03-4BFE-B185-3D77768DC91E"
Global Const $NOVA_GUID_WICPIXELFORMAT128BPPRGBAFLOAT = "6FDDC324-4E03-4BFE-B185-3D77768DC919"
Global Const $NOVA_GUID_WICPIXELFORMAT128BPPRGBFIXEDPOINT = "6FDDC324-4E03-4BFE-B185-3D77768DC941"
Global Const $NOVA_GUID_WICPIXELFORMAT128BPPRGBFLOAT = "6FDDC324-4E03-4BFE-B185-3D77768DC91B"
Global Const $NOVA_GUID_WICPIXELFORMAT144BPP8CHANNELSALPHA = "6FDDC324-4E03-4BFE-B185-3D77768DC939"
Global Const $NOVA_GUID_WICPIXELFORMAT16BPPBGR555 = "6FDDC324-4E03-4BFE-B185-3D77768DC909"
Global Const $NOVA_GUID_WICPIXELFORMAT16BPPBGR565 = "6FDDC324-4E03-4BFE-B185-3D77768DC90A"
Global Const $NOVA_GUID_WICPIXELFORMAT16BPPBGRA5551 = "05EC7C2B-F1E6-4961-AD46-E1CC810A87D2"
Global Const $NOVA_GUID_WICPIXELFORMAT16BPPCBCR = "FF95BA6E-11E0-4263-BB45-01721F3460A4"
Global Const $NOVA_GUID_WICPIXELFORMAT16BPPCBQUANTIZEDDCTCOEFFICIENTS = "D2C4FF61-56A5-49C2-8B5C-4C1925964837"
Global Const $NOVA_GUID_WICPIXELFORMAT16BPPCRQUANTIZEDDCTCOEFFICIENTS = "2FE354F0-1680-42D8-9231-E73C0565BFC1"
Global Const $NOVA_GUID_WICPIXELFORMAT16BPPGRAY = "6FDDC324-4E03-4BFE-B185-3D77768DC90B"
Global Const $NOVA_GUID_WICPIXELFORMAT16BPPGRAYFIXEDPOINT = "6FDDC324-4E03-4BFE-B185-3D77768DC913"
Global Const $NOVA_GUID_WICPIXELFORMAT16BPPGRAYHALF = "6FDDC324-4E03-4BFE-B185-3D77768DC93E"
Global Const $NOVA_GUID_WICPIXELFORMAT16BPPYQUANTIZEDDCTCOEFFICIENTS = "A355F433-48E8-4A42-84D8-E2AA26CA80A4"
Global Const $NOVA_GUID_WICPIXELFORMAT1BPPINDEXED = "6FDDC324-4E03-4BFE-B185-3D77768DC901"
Global Const $NOVA_GUID_WICPIXELFORMAT24BPP3CHANNELS = "6FDDC324-4E03-4BFE-B185-3D77768DC920"
Global Const $NOVA_GUID_WICPIXELFORMAT24BPPBGR = "6FDDC324-4E03-4BFE-B185-3D77768DC90C"
Global Const $NOVA_GUID_WICPIXELFORMAT24BPPRGB = "6FDDC324-4E03-4BFE-B185-3D77768DC90D"
Global Const $NOVA_GUID_WICPIXELFORMAT2BPPGRAY = "6FDDC324-4E03-4BFE-B185-3D77768DC906"
Global Const $NOVA_GUID_WICPIXELFORMAT2BPPINDEXED = "6FDDC324-4E03-4BFE-B185-3D77768DC902"
Global Const $NOVA_GUID_WICPIXELFORMAT32BPP3CHANNELSALPHA = "6FDDC324-4E03-4BFE-B185-3D77768DC92E"
Global Const $NOVA_GUID_WICPIXELFORMAT32BPP4CHANNELS = "6FDDC324-4E03-4BFE-B185-3D77768DC921"
Global Const $NOVA_GUID_WICPIXELFORMAT32BPPBGR = "6FDDC324-4E03-4BFE-B185-3D77768DC90E"
Global Const $NOVA_GUID_WICPIXELFORMAT32BPPBGR101010 = "6FDDC324-4E03-4BFE-B185-3D77768DC914"
Global Const $NOVA_GUID_WICPIXELFORMAT32BPPBGRA = "6FDDC324-4E03-4BFE-B185-3D77768DC90F"
Global Const $NOVA_GUID_WICPIXELFORMAT32BPPCMYK = "6FDDC324-4E03-4BFE-B185-3D77768DC91C"
Global Const $NOVA_GUID_WICPIXELFORMAT32BPPGRAYFIXEDPOINT = "6FDDC324-4E03-4BFE-B185-3D77768DC93F"
Global Const $NOVA_GUID_WICPIXELFORMAT32BPPGRAYFLOAT = "6FDDC324-4E03-4BFE-B185-3D77768DC911"
Global Const $NOVA_GUID_WICPIXELFORMAT32BPPPBGRA = "6FDDC324-4E03-4BFE-B185-3D77768DC910"
Global Const $NOVA_GUID_WICPIXELFORMAT32BPPPRGBA = "3CC4A650-A527-4D37-A916-3142C7EBEDBA"
Global Const $NOVA_GUID_WICPIXELFORMAT32BPPR10G10B10A2 = "604E1BB5-8A3C-4B65-B11C-BC0B8DD75B7F"
Global Const $NOVA_GUID_WICPIXELFORMAT32BPPR10G10B10A2HDR10 = "9C215C5D-1ACC-4F0E-A4BC-70FB3AE8FD28"
Global Const $NOVA_GUID_WICPIXELFORMAT32BPPRGB = "D98C6B95-3EFE-47D6-BB25-EB1748AB0CF1"
Global Const $NOVA_GUID_WICPIXELFORMAT32BPPRGBA = "F5C7AD2D-6A8D-43DD-A7A8-A29935261AE9"
Global Const $NOVA_GUID_WICPIXELFORMAT32BPPRGBA1010102 = "25238D72-FCF9-4522-B514-5578E5AD55E0"
Global Const $NOVA_GUID_WICPIXELFORMAT32BPPRGBA1010102XR = "00DE6B9A-C101-434B-B502-D0165EE1122C"
Global Const $NOVA_GUID_WICPIXELFORMAT32BPPRGBE = "6FDDC324-4E03-4BFE-B185-3D77768DC93D"
Global Const $NOVA_GUID_WICPIXELFORMAT40BPP4CHANNELSALPHA = "6FDDC324-4E03-4BFE-B185-3D77768DC92F"
Global Const $NOVA_GUID_WICPIXELFORMAT40BPP5CHANNELS = "6FDDC324-4E03-4BFE-B185-3D77768DC922"
Global Const $NOVA_GUID_WICPIXELFORMAT40BPPCMYKALPHA = "6FDDC324-4E03-4BFE-B185-3D77768DC92C"
Global Const $NOVA_GUID_WICPIXELFORMAT48BPP3CHANNELS = "6FDDC324-4E03-4BFE-B185-3D77768DC926"
Global Const $NOVA_GUID_WICPIXELFORMAT48BPP5CHANNELSALPHA = "6FDDC324-4E03-4BFE-B185-3D77768DC930"
Global Const $NOVA_GUID_WICPIXELFORMAT48BPP6CHANNELS = "6FDDC324-4E03-4BFE-B185-3D77768DC923"
Global Const $NOVA_GUID_WICPIXELFORMAT48BPPBGR = "E605A384-B468-46CE-BB2E-36F180E64313"
Global Const $NOVA_GUID_WICPIXELFORMAT48BPPBGRFIXEDPOINT = "49CA140E-CAB6-493B-9DDF-60187C37532A"
Global Const $NOVA_GUID_WICPIXELFORMAT48BPPRGB = "6FDDC324-4E03-4BFE-B185-3D77768DC915"
Global Const $NOVA_GUID_WICPIXELFORMAT48BPPRGBFIXEDPOINT = "6FDDC324-4E03-4BFE-B185-3D77768DC912"
Global Const $NOVA_GUID_WICPIXELFORMAT48BPPRGBHALF = "6FDDC324-4E03-4BFE-B185-3D77768DC93B"
Global Const $NOVA_GUID_WICPIXELFORMAT4BPPGRAY = "6FDDC324-4E03-4BFE-B185-3D77768DC907"
Global Const $NOVA_GUID_WICPIXELFORMAT4BPPINDEXED = "6FDDC324-4E03-4BFE-B185-3D77768DC903"
Global Const $NOVA_GUID_WICPIXELFORMAT56BPP6CHANNELSALPHA = "6FDDC324-4E03-4BFE-B185-3D77768DC931"
Global Const $NOVA_GUID_WICPIXELFORMAT56BPP7CHANNELS = "6FDDC324-4E03-4BFE-B185-3D77768DC924"
Global Const $NOVA_GUID_WICPIXELFORMAT64BPP3CHANNELSALPHA = "6FDDC324-4E03-4BFE-B185-3D77768DC934"
Global Const $NOVA_GUID_WICPIXELFORMAT64BPP4CHANNELS = "6FDDC324-4E03-4BFE-B185-3D77768DC927"
Global Const $NOVA_GUID_WICPIXELFORMAT64BPP7CHANNELSALPHA = "6FDDC324-4E03-4BFE-B185-3D77768DC932"
Global Const $NOVA_GUID_WICPIXELFORMAT64BPP8CHANNELS = "6FDDC324-4E03-4BFE-B185-3D77768DC925"
Global Const $NOVA_GUID_WICPIXELFORMAT64BPPBGRA = "1562FF7C-D352-46F9-979E-42976B792246"
Global Const $NOVA_GUID_WICPIXELFORMAT64BPPBGRAFIXEDPOINT = "356DE33C-54D2-4A23-BB04-9B7BF9B1D42D"
Global Const $NOVA_GUID_WICPIXELFORMAT64BPPCMYK = "6FDDC324-4E03-4BFE-B185-3D77768DC91F"
Global Const $NOVA_GUID_WICPIXELFORMAT64BPPPBGRA = "8C518E8E-A4EC-468B-AE70-C9A35A9C5530"
Global Const $NOVA_GUID_WICPIXELFORMAT64BPPPRGBA = "6FDDC324-4E03-4BFE-B185-3D77768DC917"
Global Const $NOVA_GUID_WICPIXELFORMAT64BPPPRGBAHALF = "58AD26C2-C623-4D9D-B320-387E49F8C442"
Global Const $NOVA_GUID_WICPIXELFORMAT64BPPRGB = "A1182111-186D-4D42-BC6A-9C8303A8DFF9"
Global Const $NOVA_GUID_WICPIXELFORMAT64BPPRGBA = "6FDDC324-4E03-4BFE-B185-3D77768DC916"
Global Const $NOVA_GUID_WICPIXELFORMAT64BPPRGBAFIXEDPOINT = "6FDDC324-4E03-4BFE-B185-3D77768DC91D"
Global Const $NOVA_GUID_WICPIXELFORMAT64BPPRGBAHALF = "6FDDC324-4E03-4BFE-B185-3D77768DC93A"
Global Const $NOVA_GUID_WICPIXELFORMAT64BPPRGBFIXEDPOINT = "6FDDC324-4E03-4BFE-B185-3D77768DC940"
Global Const $NOVA_GUID_WICPIXELFORMAT64BPPRGBHALF = "6FDDC324-4E03-4BFE-B185-3D77768DC942"
Global Const $NOVA_GUID_WICPIXELFORMAT72BPP8CHANNELSALPHA = "6FDDC324-4E03-4BFE-B185-3D77768DC933"
Global Const $NOVA_GUID_WICPIXELFORMAT80BPP4CHANNELSALPHA = "6FDDC324-4E03-4BFE-B185-3D77768DC935"
Global Const $NOVA_GUID_WICPIXELFORMAT80BPP5CHANNELS = "6FDDC324-4E03-4BFE-B185-3D77768DC928"
Global Const $NOVA_GUID_WICPIXELFORMAT80BPPCMYKALPHA = "6FDDC324-4E03-4BFE-B185-3D77768DC92D"
Global Const $NOVA_GUID_WICPIXELFORMAT8BPPALPHA = "E6CD0116-EEBA-4161-AA85-27DD9FB3A895"
Global Const $NOVA_GUID_WICPIXELFORMAT8BPPCB = "1339F224-6BFE-4C3E-9302-E4F3A6D0CA2A"
Global Const $NOVA_GUID_WICPIXELFORMAT8BPPCR = "B8145053-2116-49F0-8835-ED844B205C51"
Global Const $NOVA_GUID_WICPIXELFORMAT8BPPGRAY = "6FDDC324-4E03-4BFE-B185-3D77768DC908"
Global Const $NOVA_GUID_WICPIXELFORMAT8BPPINDEXED = "6FDDC324-4E03-4BFE-B185-3D77768DC904"
Global Const $NOVA_GUID_WICPIXELFORMAT8BPPY = "91B4DB54-2DF9-42F0-B449-2909BB3DF88E"
Global Const $NOVA_GUID_WICPIXELFORMAT96BPP5CHANNELSALPHA = "6FDDC324-4E03-4BFE-B185-3D77768DC936"
Global Const $NOVA_GUID_WICPIXELFORMAT96BPP6CHANNELS = "6FDDC324-4E03-4BFE-B185-3D77768DC929"
Global Const $NOVA_GUID_WICPIXELFORMAT96BPPRGBFIXEDPOINT = "6FDDC324-4E03-4BFE-B185-3D77768DC918"
Global Const $NOVA_GUID_WICPIXELFORMAT96BPPRGBFLOAT = "E3FED78F-E8DB-4ACF-84C1-E97F6136B327"
Global Const $NOVA_GUID_WICPIXELFORMATBLACKWHITE = "6FDDC324-4E03-4BFE-B185-3D77768DC905"
Global Const $NOVA_GUID_WICPIXELFORMATDONTCARE = "6FDDC324-4E03-4BFE-B185-3D77768DC900"

; Summary : 106 interfaces, 105 IID, 163 GUID/CLSID, 2196 slot constants.
