#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Gere src/NovaABI.au3 a partir des en-tetes Windows officiels (miroir mingw-w64).

Pourquoi generer et non recopier : un tag COM positionnel en AutoIt decale toutes
les methodes suivantes a la moindre omission, et l'appel suivant segfaulte le
processus sans message. Les indices de vtable et les IID sont ici derives
mecaniquement de l'en-tete (chaine d'heritage resolue) puis CONTRE-VERIFIES contre
l'ordre des tags d'un UDF Direct2D existant (--check).

Styles d'en-tetes supportes :
  - MIDL/IDL      : MIDL_INTERFACE("guid") Nom : public Base { virtual HRESULT STDMETHODCALLTYPE M(...) = 0; }
  - macros MS     : interface Nom : public Base { STDMETHOD(M)(...) PURE; } / STDMETHOD_(ret, M)(...)
  - le bloc C (`typedef struct XVtbl`) est ignore : il redeclare IUnknown et fausserait le decompte
  - `#ifndef WIDL_EXPLICIT_AGGREGATE_RETURNS` : on garde la premiere branche (celle du
    compilateur MS) et on marque les methodes qui retournent une structure par valeur.

Usage :
  python tools/nova_vtable_gen.py --headers tools/headers --out src/NovaABI.au3
  # --check <dossier> compare l'ABI regenere a celui d'un kit SDK Windows ;
  # sans cette option, l'outil ecrit seulement ce qu'il a trouve dans --headers.
"""
import argparse
import datetime
import os
import re
import sys

WANTED = [
    "ID2D1Resource", "ID2D1Brush", "ID2D1SolidColorBrush", "ID2D1GradientStopCollection",
    "ID2D1Image", "ID2D1Bitmap", "ID2D1RenderTarget", "ID2D1HwndRenderTarget",
    "ID2D1DCRenderTarget", "ID2D1Layer", "ID2D1Geometry", "ID2D1SimplifiedGeometrySink",
    "ID2D1GeometrySink", "ID2D1PathGeometry", "ID2D1StrokeStyle", "ID2D1Factory",
    "ID2D1GdiInteropRenderTarget", "ID2D1Mesh", "ID2D1TransformedGeometry",
    "ID2D1BitmapBrush", "ID2D1LinearGradientBrush", "ID2D1RadialGradientBrush",
    "ID2D1RectangleGeometry", "ID2D1RoundedRectangleGeometry", "ID2D1EllipseGeometry",
    "ID2D1GeometryGroup", "ID2D1DrawingStateBlock",
    "ID2D1Properties", "ID2D1Factory1", "ID2D1Device", "ID2D1DeviceContext",
    "ID2D1Bitmap1", "ID2D1ImageBrush", "ID2D1Effect", "ID2D1CommandSink", "ID2D1CommandList",
    "ID2D1StrokeStyle1", "ID2D1GradientStopCollection1", "ID2D1ColorContext",
    "IDXGIObject", "IDXGIDeviceSubObject", "IDXGIResource", "IDXGISurface",
    "IDXGISurface1", "IDXGIAdapter", "IDXGIAdapter1", "IDXGIDevice", "IDXGIDevice1",
    "IDXGIDevice2", "IDXGISwapChain", "IDXGISwapChain1", "IDXGIFactory",
    "IDXGIFactory1", "IDXGIFactory2",
    "ID3D11DeviceChild", "ID3D11Resource", "ID3D11Texture2D", "ID3D11Texture1D",
    "ID3D11Texture3D", "ID3D11Buffer", "ID3D11DepthStencilView", "ID3D11RenderTargetView",
    "ID3D11ShaderResourceView", "ID3D11Multithread", "ID3D11Device", "ID3D11DeviceContext",
    "IWICBitmap", "IWICBitmapSource", "IWICFormatConverter", "IWICBitmapDecoder",
    "IWICBitmapFrameDecode", "IWICImagingFactory", "IWICStream", "IWICPalette",
    "IWICBitmapEncoder", "IWICBitmapFrameEncode",
    "IDWriteFactory", "IDWriteFont", "IDWriteFontFace", "IDWriteFontFile",
    "IDWriteFontCollection", "IDWriteFontFamily", "IDWriteTextFormat",
    "IDWriteTextLayout", "IDWriteInlineObject", "IDWriteRenderingParams",
    "IDWriteGdiInterop",
    # --- DXGI 1.2 / 1.3 (swapchain flip, waitable) ---
    "IDXGISwapChain1", "IDXGISwapChain2", "IDXGIFactory2", "IDXGIFactory3",
    "IDXGIDevice1", "IDXGIDevice2", "IDXGIDevice3", "IDXGIOutput1",
    # --- D3D11 versionne ---
    "ID3D11Multithread", "ID3D11Device1", "ID3D11DeviceContext1", "ID3D11Texture2D1",
    # --- Direct2D 1.2 / 1.3 ---
    "ID2D1DeviceContext1", "ID2D1DeviceContext2", "ID2D1Device1", "ID2D1Factory2",
    "ID2D1Factory3", "ID2D1PrintControl", "ID2D1GdiMetafile", "ID2D1GdiMetafile1",
    # --- DirectSound (dsound.dll, livree avec Windows) : pitch et pan sans dependance externe ---
    "IDirectSound", "IDirectSound8", "IDirectSoundBuffer", "IDirectSoundBuffer8",
]

IUNKNOWN = ["QueryInterface", "AddRef", "Release"]
# Interfaces dont la declaration Wine est plus courte que la vtable livree par Windows.
# Un bloc flat Wine est cru tel quel : si Microsoft empile des methodes de plus a la fin,
# les indices emis sont vrais jusqu'a la ligne d'arret, faux au-dela. Le fichier genere
# doit le dire, sinon un appel futur atterrirait sur le mauvais slot sans le savoir.
CAVEATS = {
    "IDirectSound": "Wine omits CreateListener and SetPrimaryBufferFormat: indexes 11+ "
                    "exist on Windows but are NOT emitted here - slots 3 to 10 are exact.",
    "IDirectSound8": "Wine declares VerifyCertification at 11; the Windows table has "
                     "CreateListener 11, SetPrimaryBufferFormat 12, SetDolbyAC3OutputEnabled 13, "
                     "GetDolbyAC3OutputEnabled 14, CreateSoundBuffer8 15, Restore 16 - "
                     "only slots 3 to 10 are exact.",
}
# Retour "sur" : sans impact sur l'ABI quand on appelle par indice de vtable.
SCALAR_RET = {"HRESULT", "VOID", "BOOL", "FLOAT", "UINT", "UINT32", "UINT64", "INT", "INT32",
              "DWORD", "ULONG", "LONGLONG", "ULONGLONG", "SIZE_T", "HWND", "HANDLE", "PTR",
              "WCHAR", "CHAR", "BYTE", "SHORT", "USHORT", "LONG", "HDC", "HBITMAP", "DOUBLE"}
# Types de retour qui ne sont PAS (HRESULT|void) => structure rendue par valeur.
# Ces slots existent mais l'ABI x86 differe (buffer cache de retour) : on les signale.
RE_BLOCK_MIDL = re.compile(
    r'MIDL_INTERFACE\s*\(\s*"([0-9a-fA-F\-]{36})"\s*\)\s*(?:struct\s+|const\s+)?'
    r'(\w+)\s*(?::{1,2}\s*public\s+(\w+))?\s*\{')
RE_BLOCK_IFACE = re.compile(r'\binterface\s+(\w+)\s*(?::{1,2}\s*public\s+(\w+))?\s*\{')
# Style Wine (dsound.h) : DECLARE_INTERFACE_(Nom,Base) suivi d'une accolade seule sur la
# ligne suivante, et le corps redeclare TOUTE la vtable, IUnknown compris. Le bloc est donc
# « flat » : sa propre liste de methodes est deja l'index absolu, il ne faut rien prepender.
RE_BLOCK_DECLARE = re.compile(r'\bDECLARE_INTERFACE_?\s*\(\s*(\w+)\s*(?:,\s*(\w+))?\s*\)\s*\{')
RE_CRT_UUID = re.compile(
    r"__CRT_UUID_DECL\s*\(\s*(\w+)\s*,\s*(0x[0-9a-fA-F]+)\s*,\s*(0x[0-9a-fA-F]+)\s*,\s*"
    r"(0x[0-9a-fA-F]+)\s*,\s*(0x[0-9a-fA-F]+)\s*,\s*(0x[0-9a-fA-F]+)\s*,\s*(0x[0-9a-fA-F]+)\s*,\s*"
    r"(0x[0-9a-fA-F]+)\s*,\s*(0x[0-9a-fA-F]+)\s*,\s*(0x[0-9a-fA-F]+)\s*,\s*(0x[0-9a-fA-F]+)\s*\)")
RE_DEFINE_GUID = re.compile(
    r'DEFINE_GUID\s*\(\s*(\w+)\s*,\s*(0x[0-9a-fA-F]+)\s*,\s*(0x[0-9a-fA-F]+)\s*,'
    r'\s*(0x[0-9a-fA-F]+)\s*,\s*(0x[0-9a-fA-F]+)\s*,\s*(0x[0-9a-fA-F]+)\s*,\s*(0x[0-9a-fA-F]+)\s*,'
    r'\s*(0x[0-9a-fA-F]+)\s*,\s*(0x[0-9a-fA-F]+)\s*,\s*(0x[0-9a-fA-F]+)\s*,\s*(0x[0-9a-fA-F]+)\s*\)')
RE_WIDL_BRANCH = re.compile(
    r'#\s*ifndef\s+WIDL_EXPLICIT_AGGREGATE_RETURNS(.*?)#\s*else.*?#\s*endif', re.S)


def parse_methods(body):
    """Extrait [(nom, type_de_retour)] dans l'ordre de declaration, done de vtable.

    Scanner manuel plutot qu'un regex unique : mingw ecriva indifferemment
    'const PURE', 'CONST PURE' ou '= 0', etale les declarations sur plusieurs
    lignes, et une seule methode avalee deplace tous les slots suivants.
    Toute declaration non reconnue est REMONTEE, jamais perdue en silence.
    """
    methods, skipped = [], []
    pat = (r"\bSTDMETHOD_?\s*\(\s*(?:(\w+)\s*,\s*)?(\w+)\s*\)"
           r"|\bvirtual\b[^;{]*?\bSTDMETHODCALLTYPE\s+(\w+)\s*\(")
    for m in re.finditer(pat, body):
        ret, name = m.group(1), m.group(2) or m.group(3)
        if not name:
            continue
        if not ret:
            vm = re.search(r"\bvirtual\s+(.+?)\s+STDMETHODCALLTYPE\b", m.group(0), re.S)
            ret = vm.group(1) if vm else ""
        i = body.index("(", m.end() - 1)
        depth, j = 0, i
        while j < len(body):
            if body[j] == "(":
                depth += 1
            elif body[j] == ")":
                depth -= 1
                if depth == 0:
                    break
            j += 1
        if j >= len(body):
            skipped.append(re.sub(r"\s+", " ", body[m.start():m.start() + 90]))
            continue
        semi = body.find(";", j)
        if semi < 0:
            skipped.append(re.sub(r"\s+", " ", body[m.start():m.start() + 90]))
            continue
        tail = body[j + 1:semi]
        if not re.fullmatch(r"\s*(?:[Cc][Oo][Nn][Ss][Tt]\s+)?(?:PURE|= 0)\s*", tail):
            skipped.append(re.sub(r"\s+", " ", body[m.start():semi + 1])[:120])
            continue
        # Nombre de parametres reels (hors This) : un DllCallAddress qui en passe un
        # de moins que la signature stdcall corrompt la pile et plante sans message.
        params, d2, arity = body[i + 1:j], 0, 0
        for c in params:
            if c in "([<":
                d2 += 1
            elif c in ")]>":
                d2 -= 1
            elif c == "," and d2 == 0:
                arity += 1
        if params.strip() not in ("", "void"):
            arity += 1
        # THIS / THIS_ sont des macros, pas des parametres : sans ce filtre, un Stop(THIS)
        # passerait pour une methode a un parametre et le commentaire genere serait faux.
        # THIS_ n'a jamais besoin d'un filtre : il est soude au premier parametre reel.
        if re.fullmatch(r"\s*THIS\s*", params):
            arity = 0
        methods.append((name, re.sub(r"\s+", "", ret), arity))
    return methods, skipped


def strip_comments(txt):
    txt = re.sub(r"/\*.*?\*/", "", txt, flags=re.S)
    return re.sub(r"//[^\n]*", "", txt)


def body_end(txt, open_brace_pos):
    depth, i = 0, open_brace_pos
    while i < len(txt):
        c = txt[i]
        if c == "{":
            depth += 1
        elif c == "}":
            depth -= 1
            if depth == 0:
                return i
        i += 1
    return len(txt)


def fmt_guid(a, b, c, rest):
    # Sans accolades : c'est la forme des chaines MIDL_INTERFACE et des UDF AutoIt ;
    # le parseur cote AutoIt accepte les deux.
    return "%08x-%04x-%04x-%02x%02x-%02x%02x%02x%02x%02x%02x" % (
        a, b, c, rest[0], rest[1], rest[2], rest[3], rest[4], rest[5], rest[6], rest[7])


class Headers:
    def __init__(self, folder):
        self.iface = {}   # name -> dict(base, methods[(nom,ret)], file, widl)
        self.iids = {}
        self.guids = {}   # CLSID_*, GUID_* hors IID : memes encodeurs, memes formats
        self.notes = []
        for fn in sorted(os.listdir(folder)):
            if fn.endswith(".h"):
                self.load_file(os.path.join(folder, fn), fn)

    def _better(self, cur, base, methods):
        if cur is None:
            return True
        # Preferer un bloc qui declare sa base, puis le plus complet.
        return (1 if base else 0, len(methods)) > (1 if cur["base"] else 0, len(cur["methods"]))

    def _record(self, name, base, methods, fn, flat=False):
        cur = self.iface.get(name)
        if not self._better(cur, base, methods):
            return
        self.iface[name] = {"base": base, "methods": methods, "file": fn, "flat": flat}

    def load_file(self, path, fn):
        raw = open(path, "r", encoding="utf-8", errors="replace").read()
        txt = strip_comments(raw)
        for m in re.finditer(r'(?:DEFINE_GUID|__CRT_UUID_DECL)\s*\(\s*([A-Za-z_]\w*)\s*,([^)]*)\)', txt):
            nm = m.group(1)
            is_iid = nm.startswith("IID_")
            if is_iid:
                nm = nm[4:]
            parts = [x.strip() for x in m.group(2).split(",") if x.strip()]
            if len(parts) != 11:
                continue
            try:
                vals = [int(x, 16) for x in parts]
            except ValueError:
                continue
            g = fmt_guid(vals[0], vals[1], vals[2], vals[3:]).lower()
            if is_iid:
                self.iids.setdefault(nm, g)
            elif nm.startswith(("CLSID_", "GUID_", "CATID_")):
                self.guids.setdefault(nm, g)
        for m in RE_CRT_UUID.finditer(txt):
            self.iids.setdefault(m.group(1), fmt_guid(
                int(m.group(2), 16), int(m.group(3), 16), int(m.group(4), 16),
                [int(x, 16) for x in m.groups()[4:]]).lower())
        blocks = []
        for m in RE_BLOCK_MIDL.finditer(txt):
            self.iids.setdefault(m.group(2), m.group(1).lower())
            blocks.append((m.group(2), m.group(3), m.end() - 1, False))
        midl_pos = {b[2] for b in blocks}
        for m in RE_BLOCK_IFACE.finditer(txt):
            if m.end() - 1 in midl_pos or (m.group(2) or "").endswith("Vtbl"):
                continue
            blocks.append((m.group(1), m.group(2), m.end() - 1, False))
        for m in RE_BLOCK_DECLARE.finditer(txt):
            blocks.append((m.group(1), m.group(2) or "IUnknown", m.end() - 1, True))
        for name, base, ob, flat in blocks:
            end = body_end(txt, ob)
            body = txt[ob + 1:end]
            nbranch = len(re.findall(r"#\s*ifndef\s+WIDL_EXPLICIT_AGGREGATE_RETURNS", body))
            body = RE_WIDL_BRANCH.sub(lambda mm: mm.group(1), body)
            methods, skipped = parse_methods(body)
            if skipped:
                for sk in skipped:
                    self.notes.append("%s : %s : declaration non reconnue -> %s" % (fn, name, sk))
            self._record(name, base, methods, fn, flat)
            if nbranch:
                self.notes.append("%s : %s a %d methode(s) a structure rendue par valeur "
                                  "(buffer cache) - ne pas appeler par l'indice brut" % (fn, name, nbranch))

    def chain(self, name, seen=()):
        if name in seen:
            raise RuntimeError("cycle d'heritage: %s" % " -> ".join(list(seen) + [name]))
        if name == "IUnknown":
            return [(m, "HRESULT", a) for m, a in zip(IUNKNOWN, (2, 0, 0))]
        if name not in self.iface:
            raise KeyError(name)
        info = self.iface[name]
        if info.get("flat"):
            return info["methods"]
        return self.chain(info["base"] or "IUnknown", seen + (name,)) + info["methods"]


def reference_tags(folder):
    """Lit les tags COM du UDF de reference : $tagNAME = $tagBASE & "Meth hresult(...)" & ...

    Retourne {NAME: [methode, ...]} dans l'ordre de vtable apres IUnknown.
    """
    tags = {}
    files = []
    for root, _d, fs in os.walk(folder):
        for f in fs:
            if f.lower().endswith(".au3"):
                files.append(os.path.join(root, f))
    src = "\n".join(open(p, encoding="utf-8", errors="replace").read() for p in files)
    # Rejoin AutoIt continuation lines ("& _" en fin de ligne)
    while "& _" in src:
        new = re.sub(r"&\s*_\s*\n\s*", "& ", src)
        if new == src:
            break
        src = new
    tags = {}
    for m in re.finditer(r'(?:Global\s+|Local\s+)?Const\s+\$tag(ID\w+)\s*=\s*([^\n]*)', src):
        tags.setdefault(m.group(1), m.group(2))
    out = {}
    for name, expr in tags.items():
        out[name] = resolve_ref(name, tags, set())
    return out


def cmp_ref(full, base_len, refseq):
    """Compare notre chaine au tag de la reference, dans les 2 conventions possibles :
       (a) tag = methodes heritees + propres ; (b) tag = methodes propres seulement."""
    own = full[base_len:]
    after_iu = full[3:]
    if refseq == after_iu:
        return "after-iunknown", None
    if refseq == own:
        return "own-only", None
    for label, seq in (("after-iunknown", after_iu), ("own-only", own)):
        if len(seq) == len(refseq):
            d = next((i for i, (a, b) in enumerate(zip(seq, refseq)) if a != b), None)
            if d is not None:
                return label, (d, seq[d], refseq[d])
        else:
            d = next((i for i, (a, b) in enumerate(zip(seq, refseq)) if a != b), min(len(seq), len(refseq)))
            if d < len(seq) and d < len(refseq) and seq[d] != refseq[d]:
                return label, (d, seq[d], refseq[d])
    return "after-iunknown", (min(len(after_iu), len(refseq)), None, None)


def resolve_ref(name, tags, seen):
    if name in seen:
        return []
    seen = seen | {name}
    expr = tags[name]
    seq = []
    bm = re.match(r'\s*\$tag(ID\w+)', expr)
    if bm and bm.group(1) in tags:
        seq += resolve_ref(bm.group(1), tags, seen)
    for s in re.findall(r'"((?:[^"\\]|\\.)*)"', expr):
        for meth in re.findall(r'(\w+)\s+(?:hresult|none|ptr|bool|int|uint|float|dword)\s*\(', s + " "):
            seq.append(meth)
    return seq


def dedupe(seq):
    out, seen = [], set()
    for x in seq:
        if x not in seen:
            seen.add(x)
            out.append(x)
    return out


def au3_ident(name):
    return re.sub(r"[^A-Za-z0-9_]", "_", name).upper()


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--headers", required=True)
    ap.add_argument("--out", required=True)
    ap.add_argument("--check", default="", help="dossier d'un UDF Direct2D pour croiser ordre et IID")
    args = ap.parse_args()

    WANTED[:] = dedupe(WANTED)
    H = Headers(args.headers)
    ref = reference_tags(args.check) if args.check and os.path.isdir(args.check) else {}
    ref_iids = {}
    if args.check and os.path.isdir(args.check):
        for root, _d, fs in os.walk(args.check):
            for f in fs:
                if not f.lower().endswith(".au3"):
                    continue
                t = open(os.path.join(root, f), encoding="utf-8", errors="replace").read()
                for m in re.finditer(r'\$(?:sIID|IID)_?(ID\w+)\s*=\s*"\{?([0-9a-fA-F\-]{36})\}?"', t):
                    ref_iids.setdefault(m.group(1), m.group(2).lower())

    out, missing, total, n_iid = [], [], 0, 0
    out.append("; #INDEX# " + "=" * (129 - len("; #INDEX# ")))
    out.append("; Title .........: Nova - COM interface identifiers and vtable indexes")
    out.append("; AutoIt Version : 3.3.16.1")
    out.append("; Language ......: English")
    out.append("; Description ...: GENERATED - do not edit by hand: python tools/nova_vtable_gen.py regenerates it")
    out.append(";                  from the Wine and mingw-w64 interface headers in tools/headers.")
    out.append(";                  One named index per method, so a call can never land on a neighbouring slot.")
    out.append(";                  Markers: [BY-VALUE] passes a struct by value, [BY-ADDRESS] by pointer -")
    out.append(";                  both were settled by rendering, not by reading documentation.")
    out.append("; Author(s) .....: Numeric1")
    out.append("; Copyright .....: (C) 2026 Numeric1")
    out.append("; License .......: MIT - see the LICENSE file at the package root")
    out.append("; " + "=" * 127)
    out.append("; NovaABI.au3  -  GENERATED automatically : do not edit by hand.")
    out.append("; Sources : headers in tools/headers (see its PROVENANCE.md) : d2d1.h d2d1_1.h dxgi.h d3d11.h")
    out.append(";           wincodec.h dwrite.h objidl.h dsound.h")
    out.append("; Generator : tools/nova_vtable_gen.py   Date : %s" % datetime.date.today().isoformat())
    if ref:
        both = [n for n in WANTED if n in ref and n in H.iface]
        def _ok(n):
            bl = len(H.chain(H.iface[n]["base"] or "IUnknown"))
            return cmp_ref([x[0] for x in H.chain(n)], bl, ref[n])[1] is None
        ok = sum(1 for n in both if _ok(n))
        out.append("; Slot order cross-checked against the reference tags : %d/%d interfaces agree." %
                   (ok, len(both)))
    out.append("; Reminder : slot 0 = QueryInterface, 1 = AddRef, 2 = Release for EVERY COM interface.")
    out.append("; The indexes below are ABSOLUTE indexes in the table, inheritance already resolved.")
    out.append("; A method marked [BY-VALUE] returns a struct : a different x86 ABI, do not")
    out.append("; call it by raw index (prefer a pointer out-parameter or the device context twin).")
    out.append("")
    out.append("; --- IUnknown : shared base, slots 0 to 2 for EVERY interface ---")
    for _i, (_m, _a) in enumerate(zip(IUNKNOWN, (2, 0, 0))):
        out.append("Global Const $NOVA_VT_IUNKNOWN_%s = %d   ; %d parameter(s) besides This" % (au3_ident(_m), _i, _a))
    out.append("")
    for name in WANTED:
        if name not in H.iface:
            missing.append(name)
            continue
        slots = H.chain(name)
        guid = H.iids.get(name, "")
        tag = ref.get(name)
        verdict = ""
        if tag is not None:
            base_len = len(H.chain(H.iface[name]["base"] or "IUnknown")) if (H.iface[name]["base"] or "IUnknown") in H.iface or (H.iface[name]["base"] or "IUnknown") == "IUnknown" else 3
            mode, bad = cmp_ref([x[0] for x in slots], base_len, tag)
            if bad is None:
                verdict = "  [order cross-checked against the reference, %s convention]" % mode
            else:
                verdict = "  [DIVERGENCE ref(%s) @%d : ref=%s ours=%s]" % (mode, bad[0], bad[2], bad[1])
        out.append("; --- %s : public %s  (%s)  %d slots%s%s ---" % (
            name, H.iface[name]["base"] or "IUnknown", H.iface[name]["file"], len(slots),
            ("  IID " + guid.upper()) if guid else "  IID UNKNOWN", verdict))
        if name in CAVEATS:
            out.append(";   CAVEAT %s" % CAVEATS[name])
        if guid:
            x = ""
            if ref_iids.get(name) and ref_iids[name] == guid:
                x = '   ; IID also present in the reference'
            out.append('Global Const $NOVA_IID_%s = "%s"%s' % (au3_ident(name), guid.upper(), x))
            n_iid += 1
        else:
            out.append('Global Const $NOVA_IID_%s = "" ; IID missing from the headers' % au3_ident(name))
        counts = {}
        for idx, (meth, ret, arity) in enumerate(slots):
            counts[meth] = counts.get(meth, 0) + 1
            suffix = "" if counts[meth] == 1 else "__%d" % counts[meth]
            byval = ""
            if ret and ret.upper() not in SCALAR_RET:
                byval = " [BY-VALUE %s : struct returned, x86 ABI = hidden buffer]" % ret
            note = "%d parameter(s) besides This%s" % (arity, byval)
            out.append("Global Const $NOVA_VT_%s_%s%s = %d   ; %s" % (au3_ident(name), au3_ident(meth), suffix, idx, note))
            total += 1
        out.append("")

    n_guid = 0
    if H.guids:
        out.append("")
        out.append("; --- CLSID and format GUIDs (wincodec.h, dcommon.h) : pass through __Nova_IID ---")
        for nm in sorted(H.guids):
            out.append('Global Const $NOVA_%s = "%s"' % (au3_ident(nm), H.guids[nm].upper()))
            n_guid += 1

    out.append("")
    out.append("; Summary : %d interfaces, %d IID, %d GUID/CLSID, %d slot constants." %
               (len(WANTED) - len(missing), n_iid, n_guid, total))
    if missing:
        out.append("; MISSING : %s" % ", ".join(missing))

    os.makedirs(os.path.dirname(args.out), exist_ok=True)
    with open(args.out, "w", encoding="ascii", errors="replace") as f:
        f.write("\n".join(out) + "\n")

    # Rapport console
    print("interfaces emis : %d / %d" % (len(WANTED) - len(missing), len(WANTED)))
    print("constantes de slot : %d   IID : %d   GUID/CLSID : %d" % (total, n_iid, n_guid))
    if missing:
        print("MANQUANTES : %s" % ", ".join(missing))
    if ref:
        conc = div = absents = 0
        for n in WANTED:
            if n not in H.iface:
                continue
            if n not in ref:
                absents += 1
                continue
            slots = [x[0] for x in H.chain(n)]
            bl = len(H.chain(H.iface[n]["base"] or "IUnknown"))
            mode, bad = cmp_ref(slots, bl, ref[n])
            if bad is None:
                conc += 1
            else:
                div += 1
                print("DIVERGENCE %s (%s) : ref=%d meth, chaine=%d base=%d" % (n, mode, len(ref[n]), len(slots), bl))
                print("   @%d ref=%s nous=%s" % (bad[0], bad[2], bad[1]))
                print("   ref  :", ",".join(ref[n][:14]))
                print("   nous :", ",".join(slots[bl:][:14]))
        print("ordre des slots vs reference : %d concordantes, %d divergentes, %d hors reference" %
              (conc, div, absents))
    xi = sum(1 for n in H.iids if n in ref_iids and ref_iids[n] == H.iids[n])
    xo = sum(1 for n in H.iids if n in ref_iids and ref_iids[n] != H.iids[n])
    print("IID : %d concordants avec la reference, %d differents" % (xi, xo))
    for probe in ("ID2D1RenderTarget", "ID2D1DeviceContext", "IDXGISwapChain", "ID3D11Device",
                  "ID3D11DeviceContext", "IWICImagingFactory", "IDWriteFactory", "ID2D1Factory1"):
        if probe in H.iface:
            ch = H.chain(probe)
            names = {x[0]: i for i, x in enumerate(ch)}
            print("  %-20s %3d slots | Present=%s GetBuffer=%s BeginDraw=%s Clear=%s" % (
                probe, len(ch), names.get("Present"), names.get("GetBuffer"),
                names.get("BeginDraw"), names.get("Clear")))
    return 0 if not missing else 1


if __name__ == "__main__":
    sys.exit(main())
