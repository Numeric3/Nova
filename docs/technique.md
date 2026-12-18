# Nova — notes techniques vérifiables

Tout ce qui suit a été **mesuré sur la machine de développement** (Windows 10,
AutoIt 3.3.16.1 x86) et est couvert par la scène de référence
`tests/01_reference.au3` + son verrou d'image `tools/nova_png_check.py`.
Les structures natives et la lecture des vtables sont adaptées à la largeur des
pointeurs du processus; la suite a été exécutée sur les deux interpréteurs
(32 bits et 64 bits) et donne le même verdict, avec des captures identiques pixel
pour pixel — voir la note 22 pour la seule méthode qui a dû être contournée.
Ce document sert de référence quand un appel COM « ne marche pas » : il décrit les
règles qui font la différence entre un HRESULT propre et une violation d'accès.

## 1. Arithmétique d'appel : le nombre de paramètres est une loi

`DllCallAddress` sur une vtable COM exige **exactement** le nombre de mots de pile de
la signature stdcall, `This` compris.

- Un paramètre de trop : la pile n'est pas restaurée, le processus meurt
  immédiatement, sans message. Mesuré sur `ID2D1DeviceContext::EndDraw` appelé avec
  trois pointeurs de sortie au lieu de deux.
- Un paramètre de moins : même sanction, parfois différée.
- « Paramètre optionnel » ne signifie pas « paramètre omissible » : il faut passer
  sa valeur par défaut, en respectant le nombre déclaré.

`tools/nova_arity_check.py` vérifie chaque appel du projet contre `src/NovaABI.au3`
(généré à partir des en-têtes Wine/mingw-w64 conservés dans `tools/headers/`, dont la
provenance et la licence sont détaillées dans `tools/headers/PROVENANCE.md`). Résultat
actuel : 59 appels conformes, 0 non conforme, 1 non vérifiable. Le non vérifiable est
`src/NovaCore.au3:473`, à l'intérieur de `__Nova_FN` elle-même : c'est le lecteur de
vtable, donc le seul endroit du projet où le numéro de slot arrive par variable et où
l'adresse est résolue ailleurs.

Pour une structure passée **par valeur**, on écrit au-dessus de l'appel :

```autoit
;~nova:NOVA_VT_ID2D1DEVICECONTEXT_CREATEBITMAP__2 stack=6
```

`stack` = nombre de mots de pile **après** `This`. `D2D1_SIZE_U` vaut deux mots là où
la signature ne compte qu'un paramètre : 5 paramètres déclarés, 6 mots passés.

## 2. `Clear` prend un pointeur, pas quatre flottants

`ID2D1RenderTarget::Clear(CONST D2D1_COLOR_F *color)` attend l'adresse de la couleur.
Passer les quatre canaux par valeur fait déréférencer le premier flottant comme une
adresse : violation d'accès immédiate. Les en-têtes mingw de `tools/headers` sont la
référence, pas l'habitude.

## 3. Pas de relecture GPU sur cette machine

- `ID3D11Device::CreateTexture2D` refuse tout `Usage != DEFAULT` : pas de texture de
  staging, donc pas de `CopyResource` + `Map`.
- `ID2D1DeviceContext::CreateBitmap` refuse `CPU_READ` et `CPU_WRITE`.
- Conséquence : une image rendue dans la chaîne d'échange ne peut pas être relue en
  mémoire CPU sur cette configuration.

La capture d'écran utilise donc une **cible logicielle** :

1. `CreateDIBSection` top-down 32 bpp (les pixels restent en mémoire CPU) ;
2. `ID2D1Factory::CreateDCRenderTarget` avec `type=SOFTWARE(1)`, `format=87`
   (B8G8R8A8_UNORM), `alpha=IGNORE(3)`, `usage=0` — seule combinaison acceptée des
   quatre testées ;
3. `ID2D1DCRenderTarget::BindDC` puis la même scène que sur le GPU ;
4. `EndDraw` + `Flush`, puis lecture directe des pixels.

Le test vérifie le rectangle rouge (`255,0,0,255`), le fond (`20,30,40,255`) et la
présence du texte DirectWrite (pixels clairs), puis compare le PNG relu à la source.

## 4. WIC : le décodeur fonctionne, l'encodeur non

- `IWICImagingFactory::CreateDecoderFromFilename`, `GetFrame`,
  `CreateFormatConverter`, `CopyPixels` : **fonctionnent**. C'est le chemin de
  chargement des sprites du moteur.
- `IWICBitmapEncoder::Initialize` répond `0x88982F81`
  (`WINCODEC_ERR_UNSUPPORTEDOPERATION`, « L'opération n'est pas prise en charge »)
  pour PNG, BMP et JPEG, avec un flux fichier en écriture, un flux fichier en
  lecture/écriture et un flux mémoire. L'objet encodeur est pourtant valide :
  `GetContainerFormat` rend bien `GUID_ContainerFormatPng`.
- **L'écriture d'images passe donc par GDI+**, présent sur toute machine Windows.

## 5. GDI+ : ne jamais deviner le CLSID d'un codeur

`GdipGetImageEncodersSize` annonce 1040 octets pour 5 codeurs. Le pas `1040/5 = 208`
est **faux** : les en-têtes font 76 octets (2 GUID + 5 `wchar*` + 6 DWORD), suivis
d'un bloc de chaînes commun. Itérer avec 208 lit du garbage dès la deuxième entrée et
plante le processus.

Le moteur balaie donc le tampon et ne retient une entrée que si les trois signatures
concordent : `+00 = 557CF4NN`, `+04 = 1A04-11D3`, `+48 = pointeur vers le MIME`
demandé. Le CLSID est copié dans une structure propre avant de libérer le tampon.
Mesuré : BMP, JPEG, GIF, TIFF et PNG écrits sans erreur, signature PNG
`89 50 4E 47 0D 0A 1A 0A`.

Autres faits mesurés : `GdipCreateBitmapFromScan0` avec `PixelFormat32bppARGB`
(`0x26200A`) et un **pas positif** conserve l'ordre des rangées d'un tampon top-down
(vérifié par relecture WIC d'une image moitié rouge, moitié bleue) ; un pas négatif
l'inverse.

## 6. Chargement des DLL : obligatoire avant le premier `DllCall`

`DllCall` ne référence pas la DLL dans la liste des modules du processus. Les vtables
des objets rendus pointent alors sur des pages non valides et le premier appel de
méthode est une violation d'accès. `_Nova_LoadLib` (`LoadLibraryExW`) est donc appelé
pour `d3d11`, `dxgi`, `d2d1`, `dwrite`, `windowscodecs`, `gdiplus` avant toute
utilisation.

## 7. Repères de vtable réellement exercés

| Interface | Méthode | Slot | Paramètres hors `This` |
|---|---|---|---|
| `IDXGIFactory2` | `CreateSwapChainForHwnd` | 15 | 6 |
| `IDXGISwapChain` | `GetBuffer` | 9 | 3 |
| `IDXGISwapChain` | `Present` | 8 | 2 |
| `IDXGISwapChain` | `ResizeBuffers` | 39 | 6 |
| `ID2D1Factory1` | `CreateDevice` | 17 | 2 |
| `ID2D1Device` | `CreateDeviceContext` | 4 | 2 |
| `ID2D1DeviceContext` | `CreateBitmap` (par valeur) | 57 | 5 (6 mots) |
| `ID2D1DeviceContext` | `CreateBitmapFromDxgiSurface` | 62 | 3 |
| `ID2D1DeviceContext` | `CreateSolidColorBrush` | 8 | 3 |
| `ID2D1DeviceContext` | `DrawBitmap` | 26 | 5 |
| `ID2D1DeviceContext` | `DrawText` | 27 | 7 |
| `ID2D1DeviceContext` | `Clear` | 47 | 1 (pointeur) |
| `ID2D1DeviceContext` | `BeginDraw` / `EndDraw` | 48 / 49 | 0 / 2 |
| `ID2D1DeviceContext` | `Flush` | 42 | 2 |
| `ID2D1DCRenderTarget` | `BindDC` | 57 | 2 |
| `IDWriteFactory` | `CreateTextFormat` | 15 | 9 |
| `IWICImagingFactory` | `CreateDecoderFromFilename` | 3 | 5 |
| `IWICImagingFactory` | `CreateFormatConverter` | 10 | 1 |
| `ID2D1DeviceContext` | `CreateBitmapFromWicBitmap` | 58 | 3 |
| `IWICBitmapDecoder` | `GetFrame` | 13 | 2 |
| `IWICFormatConverter` | `Initialize` | 8 | 6 |
| `IWICBitmapSource` | `CopyPixels` | 7 | 4 |
| `IDirectSound8` | `SetCooperativeLevel` | 6 | 2 |
| `IDirectSound8` | `CreateSoundBuffer` | 3 | 3 |
| `IDirectSoundBuffer` | `Lock` | 11 | 7 |
| `IDirectSoundBuffer` | `Unlock` | 19 | 4 |
| `IDirectSoundBuffer` | `Play` | 12 | 3 |
| `IDirectSoundBuffer` | `Stop` | 18 | 0 |
| `IDirectSoundBuffer` | `SetCurrentPosition` | 13 | 1 |
| `IDirectSoundBuffer` | `SetVolume` | 15 | 1 |
| `IDirectSoundBuffer` | `SetPan` | 16 | 1 |
| `IDirectSoundBuffer` | `SetFrequency` | 17 | 1 |

`IDirectSoundBuffer` est la seule interface du tableau dont l'ordre des méthodes
n'est pas « logique » : elle est triée alphabétiquement dans `dsound.h`
(`GetCurrentPosition` avant `GetFormat`, `SetVolume` en 15). Un slot deviné de
tête - « `SetVolume` suit `SetFormat`, donc 5 » - appelle `GetFormat` avec un
entier, et `GetFormat` échoue proprement : rien ne bruit. D'où la colonne
Paramètres, contrôlée appel par appel par `tools/nova_arity_check.py`.

Le slot 2 d'une fabrique WIC est `Release` : l'appeler en croyant obtenir
`CreateFormatConverter` libère la fabrique et tue le script plus loin. Toute
incertitude sur un slot se lève dans `src/NovaABI.au3`, jamais par essai.

## 8. Adresse ou valeur : seul le rendu arbitre

Les en-têtes et la documentation Microsoft se contredisent sur plusieurs signatures.
Ce qui suit est tranché par image, pas par lecture.

| Forme | Ce que dit l'en-tête | Ce que rend la cible | Preuve |
|---|---|---|---|
| `D2D1_ELLIPSE` (`FillEllipse` 21, `DrawEllipse` 20) | mingw : `const *` ; docs MS : « by value » | **par adresse** | les 4 flottants dévolus font planter le processus (code 139, aucune trace dans le journal Windows) ; par adresse, un disque de rayon 60 donne 11 380 pixels pour 11 310 attendus |
| `D2D1_RECT_F` (`FillRectangle`, `DrawRectangle`, `Clear`) | `const *` | **par adresse** | idem §2 |
| `D2D1_POINT_2F` de `DrawLine` (15) | par valeur | **par valeur** : 2 × 8 octets, donc `stack=7` | passer un pointeur à la place segfaulte |
| `D2D1_RECT_U` `sourceRectangle` de `DrawBitmap` (26) | `const D2D1_RECT_U *` | **lu en `D2D1_RECT_F`** | voir ci-dessous |

`DrawBitmap` est le piège le plus coûteux : la structure est bien passée par adresse,
mais son contenu est interprété comme quatre **flottants**. Matrice mesurée sur une
cible logicielle avec un sprite 8×8 rouge (fenêtre 200×120) :

| `sourceRectangle` passé | pixels peints |
|---|---|
| 4 `UINT` `0,0,8,8` | 0 — lus comme des dénormaux ≈ 0, la source est vide |
| 4 `float` `0.0,0.0,8.0,8.0` | 64, en (10,10)-(17,17) |
| 4 `float` `0.0,0.0,4.0,4.0` dans une dest 16×16 | 256, la sous-image est agrandie |
| `NULL` | 64 à l'origine (0,0) : `destRect = NULL` signifie « taille native à (0,0) », **pas** « remplir la cible » |

Le moteur stocke donc la source dans `$g_NG_tRectSrc` (`float;float;float;float`) et
n'utilise jamais de `D2D1_RECT_U` réel.

## 9. Retourner un sprite ne passe pas par `destRect`

L'astuce usuelle (donner à `destRect` une développement négative pour miroiter le
bitmap) **ne miroite rien** sur cette cible : la boîte se déplace, le contenu reste
identique (mesuré — avant correctif, un sprite retourné en (230,10) peignait ses
quadrants dans l'ordre normal en (231,11) et (236,11)).

`__Nova_DrawBmp` fait donc ainsi : `GetTransform` (slot 31) pour lire la matrice
courante, composition `Fl · C` avec `Fl` = symétrie autour du centre de la boîte
(`_11 = ±1`, `_22 = ±1`, `_31 = (1∓1)·cx`, `_32 = (1∓1)·cy`), `SetTransform`, dessin
avec une boîte normale, puis restauration de la matrice lue. La composition utilise la
convention ligne de Direct2D : `x' = x·_11 + y·_21 + _31`.

## 10. La cible de capture est à usage unique

`ID2D1DCRenderTarget` refuse un second `BindDC` après `BeginDraw`/`EndDraw`/`Flush` :
HRESULT `0x88990022`. Une capture fabrique donc sa cible, sa DIB et ses bitmaps
logiciels, puis tout libère. Les bitmaps créées pour le GPU ne sont pas valables sur
la cible logique : `__Nova_CapBitmap` en produit une version CPU à la demande, via
`CreateBitmapFromWicBitmap`.

Coût mesuré sur la machine de développement (960×540, 200 rectangles peints,
vsync coupé) : 21 à 33 ms par capture, pour 10 à 14 ms par trame de rendu
ordinaire. Une capture est donc un événement, pas un appel de la boucle.

## 11. Poignées de ressource : numérotées à partir de 1, et recyclées

`_Nova_LoadImage` renvoie 0 en cas d'échec. Un handle valide starting à 0 rend les
deux indiscernables. Toutes les poignées du moteur (images et consorts) commencent à
1.

`$g_NG_ImgN` n'est **pas** un compteur d'images : c'est la marque haute du tableau.
`_Nova_ImageCount()` décompte donc les cases réellement vivantes (celles dont le
pointeur COM est non nul), et `_Nova_LoadImage` reprend la première case libérée par
`_Nova_ImageFree`. Sans recyclage, un jeu qui charge et délibère ses feuilles de
tuiles à chaque niveau ferait grossir le pool alors qu'aucune image n'est en mémoire ;
sans décompte par lecture, le chiffre affiché serait le nombre de places louées et non
celui des objets.

Corollaire pour l'utilisateur : une poignée libérée peut être **redistribuée** à une
autre image. Un `TileCreate` qui référence une poignée doit la garder vivante, sinon
il dessine autre chose sous le même numéro.

## 12. `_Nova_ClearColor` peint tout de suite

La couleur par défaut est stockée **et** appliquée à la cible courante si un frame est
ouvert. Sans cela, `_Nova_Capture` (qui rejoue la scène sur la cible logicielle)
peignait le fond blanc par défaut au lieu du fond choisi par la scène.

## 13. Outillage : trois pièges d'atelier

- **Git Bash avale les arguments en `/flag`** : `AutoIt3.exe script.au3 /check` n'en
  voit pas `/check`, le script tourne en mode normal et sort 0 — un faux positif.
  Écrire `MSYS_NO_PATHCONV=1 AutoIt3.exe script.au3 /check` (ou `//check`).
- **Correctifs écrits par script Python** : les sources sont en CRLF. Ouvrir le
  fichier en `newline=""` (sinon `\r\n` déjà présent devient `\r\r\n` et Au3Check
  déclare « illegal character » sur tout le fichier).
- **`$a[0]["cle"]` sur une Map contenue dans un tableau tue le processus** en silence
  (vu sur `StringSplit(..., 2)`). Toujours copier la valeur dans une variable avant de
  la relire.

## 14. Le verrou d'image

`tools/nova_png_check.py` (stdlib uniquement : `zlib`, `struct`) décode le PNG rendu
par `_Nova_Capture` et exécute les assertions de `tests/01_reference.txt` (`size`,
`at`, `any`, `none`, `count`, `bbox`, tolérance par canal). La scène de référence ne
dépend ni du temps ni des entrées : deux exécutions produisent le PNG au bit près
(`md5` identique), ce qui transforme l'image en test unitaire.

État (relancé par `python tools/nova_suite.py`, 14 étapes vertes sur les deux
largeurs) : 69 assertions sur la scène de référence, 35 sur la capture du jeu de
plateforme, 23 sur celle du jeu de capture, `verrou d'arithmétique : 59 appels
conformes, 0 non conformes, 1 non verificables`, 213 vérifications unitaires dans
`tests/02_lifecycle.au3`, `examples/01_hello.au3` à 60-61 images par seconde avec
vsync.

Les nombres attendus des formes courbes sont calés sur le rendu réel, pas sur
l'aire théorique : un disque de rayon 20 couvre 1257 pixels sur papier, 1177 passés
la tolérance de couleur, la couronne étant antialiasée ; le contour d'ellipse de
3 pixels rend 316 pixels pleins pour 477 théoriques. La marge inscrite dans la spec
documente cette perte, elle ne masque pas un défaut.

## 15. Pas de `StringRegExp` à groupes pour du JSON

`_Nova_SaveRead` relit le JSON plat écrit par `_Nova_SaveWrite`. La première
implémentation demandait tout à une seule regex :

```autoit
StringRegExp($s, '"((?:[^"\]|\.)*)"[ \t]*:[ \t]*"((?:[^"\]|\.)*)"', 3)
```

Mesure sur le fichier pourtant écrit par le moteur : `@error = 2` (aucune
correspondance). Les variantes qui acceptent de matcher (`'(?s)"([^"]*)"\s*:\s*"([^"]*)"'`)
rendent un tableau **à une dimension** : `UBound($a, 2)` vaut 0. Le code qui
croyait à `$aK[$i][0]` faisait donc mourir le processus, sans message, au premier
sauvegarde relue. Deux leçons :

- un motif contenant des antislashs ne se comporte pas comme en Perl : dans une
  chaîne AutoIt, `"\."` arrive à l'API comme `\.` ;
- quand une regex est censée rendre deux colonnes, vérifier `UBound($a, 2)` avant
  d'écrire la boucle.

Le lecteur est maintenant un scanner explicite (`__NGm_JsonSkip`,
`__NGm_JsonString`, `__NGm_JsonValue`) : il avance caractère par caractère, décode
`\"`, `\`, `\n`, `\r`, `\t` **en une seule passe** (deux passes sur `\`
détruisent un chemin : `C:\dir` devient `C:dir`), accepte les valeurs non
entre guillemets, et ignore une clé isolée au lieu de décaler toutes les paires
suivantes.

## 16. Une manette absente doit se lire « au repos »

`joyGetPosEx` renvoie les axes sur 0..65535, le point mort étant 32768. Le chemin
d'erreur de `__NGm_PadRead` ne remettait à zéro que les boutons et le chapeau : un
`_Nova_PadPoll()` sur une machine sans périphérique écrivait 0 dans le cache des
axes, ce que `_Nova_PadAxis` convertissait en **-1,0**, un manche buté à gauche, et
le chapeau à `-1` se faisait recycler par le calcul du POV en **0**, c'est-à-dire
« haut ». Un jeu lisait une direction fantôme tant que personne n'avait branché de
manette.

Désormais l'échec écrit les valeurs du repos : boutons à 0, six axes à 32768, chapeau
à `0xFFFFFFFF`. Les deux chemins (cache périodique et relecture à la demande)
tombent d'accord, parce qu'ils partagent la même fonction de lecture.

## 17. La classe de fenêtre survit à `_Nova_Destroy`

`_Nova_CreateWindow` enregistre une classe dont `lpfnWndProc` est le pointeur d'un
`DllCallbackRegister` ; `_Nova_Destroy` appelle `DllCallbackFree`. Si la classe reste
inscrite, elle pointe un thunk déjà libéré : le moteur ne peut pas se rallumer
dans le même processus, et `CreateWindowExW` appellerait de la mémoire morte.

Deux corrections :

- `_Nova_Destroy` désinscrit la classe (`UnregisterClassW`) après avoir détruit la
  fenêtre et libéré le callback, et remet `$g_NG_W`/`$g_NG_H` à 0 pour qu'aucune
  dimension périmée ne survive ;
- `_Nova_CreateWindow`, quand `RegisterClassExW` échoue, relit la classe avec
  `GetClassInfoExW` **dans un vrai `WNDCLASSEXW`** et compare la `WndProc`
  enregistrée à la sienne. Passer `ptr, 0` en troisième paramètre ne veut pas dire
  « je ne veux pas la structure » : la fonction échoue avec Win32 998
  (`ERROR_INVALID_ADDRESS`), ce qui se traduisait par « le moteur refuse de
  redémarrer ». En cas de décalage, la classe est désinscrite puis reinscrite.

`tests/02_lifecycle.au3` éteint et rallume le moteur (`_Nova_Destroy` puis
`_Nova_Create` 320×240) parce que c'est le seul endroit où ce chemin est exercé.

## 18. Une rangée fantôme et un HUD qui casse le déterminisme

Deux bugs trouvés par le jeu de plateforme, tous les deux invisibles à l'œil sur une
capture isolée :

- `_Nova_TileCreate` découpait le niveau sur `@LF` après conversion de `@CRLF` : un
  fichier écrit à la main se termine par un retour à la ligne, qui devenait une
  **neuvième rangée vide**. Le `TileWorldH` en pâtissait (144 au lieu de 128) et la
  caméra, bornée sur cette hauteur, découvrait une bande de vide sous le niveau. Le
  texte est maintenant rogné de ses `@LF` de fin avant découpage ;
  `_Nova_TileRows()` vaut 8, ce que vérifie une assertion dédiée.
- le compteur d'images par seconde, peint dans le bandeau HUD, changeait chaque
  exécution : `md5` de la capture different à chaque lancement, donc le verrou
  d'image n'aurait jamais pu être stable. En mode `/check` le texte est retiré de la
  scène, et la capture du jeu devient reproductible octet pour octet.

## 19. Le runner : une commande, un code de sortie

`python tools/nova_suite.py` exécute les portes Au3Check, l'hygiène ASCII/CRLF des
`.au3`, le verrou d'arithmétique, la porte de gabarit (`nova_style.py --check` :
en-tête `#FUNCTION#` complet, `Author : Numeric1`, commentaires en anglais), les
cinq scripts AutoIt en mode `/check`, puis les deux verrous d'image — **onze
étapes**. Le code de retour est le **nombre d'étapes en échec** : un
`EXIT 0` dans une intégration continue veut dire que tout est vert, et `--rapport`
affiche aussi les étapes réussies.

Le runner ne réinvente aucune vérification : il ne fait qu'appeler les verrous écrits
ailleurs. Les fichiers de sonde `_probe*.au3` sont hors de l'arbre livré — un
verrou qui échoue à cause d'un brouillon n'est plus un verrou.

## 20. Un niveau « jouable » veut dire grimpable, et cela se prouve

La première version du plateau se terminait au clavier, mais deux plate-formes
suspendues étaient hors de portée : le joueur sautait, retombait, et le niveau
restait fini quand même. Rien dans la capture ni dans le code de retour ne le
disait — le bug était invisible pour tous les verrous existants.

Deux corrections, et un verrou nouveau :

- **la physique** : une intégration discrète à 60 IPS ne monte pas à `v² / (2g)`
  exact, mais à la somme des déplacements par image — `__Pl_Apogee()` calcule cette
  valeur-là, sinon le test mesure une formule et non le jeu. Avec `g = 1800` et le
  saut livré `v = -720`, l'apogée réelle est **138 px** (la formule continue en
  donnerait 144). La marche la plus haute du niveau demandait 96 px
  (`$PL_PAS_MAX`) : la version d'origine sautait à `-540`, soit **76 px** d'apogée,
  et deux plate-formes restaient hors de portée. La constante de saut a été relevée
  et le niveau raccourci, pour garder une marge confortable (138 contre 96, plus 24
  px exigés par la porte) sans rendre le saut irréel.
- **le verrou `/route`** : `examples/02_plateforme.au3` accepte un second mode qui
  ne dessine rien. Il rejoue la logique du jeu image par image, et pour chaque
  plate-forme cherche s'il existe une frame de saut menant à son dessus. Le bilan
  imprimera `apogee=138 pas_max=96 sauts=[7,7,1,1,1] temoin_negatif=ne_saute_pas`
  : une ligne par plate-forme visée, plus un **témoin négatif** — une marche
  volontairement injoignable qui doit rester injoignable. Sans ce témoin, un
  chercheur de route qui renverrait « tout est atteignable » passerait pour une
  correction réussie.

C'est la leçon générale : une prouesse de jeu (hauteur de saut, distance,
durée d'invincibilité) n'existe que si un test mesure le rapport entre la prouesse
et la géométrie du niveau. Sinon on livre un niveau que l'auteur du moteur a
traversé par chance.

## 21. Un écran que seul un humain atteint est un écran sans test

L'écran-titre du plateau affichait « appuyer sur une touche » et proposait `R :
recommencer`, mais `Up_titre` n'écoutait que `ESPACE` et `ENTRÉE` : la première
touche essayée par le joueur restait sans effet, et le jeu « ne démarrait pas ».
Le bug a passé tous les verrous — 11 étapes vertes, image conforme — parce que le
mode `/check` entre directement dans la scène `jeu` : **aucune exécution automatique
ne franchissait jamais cet écran**. Une promesse écrite dans l'interface n'est
pas une interface vérifiée.

Trois corrections, dans l'ordre :

- `__Pl_ToucheTitre()` balaie `0x20..0x5A` (espace, chiffres, lettres, flèches) et
  répond à n'importe quelle touche descendue ce pas-là ; ce balayage ne coûte aucun
  `DllCall`, `_Nova_KeyHit` ne lit que l'état déjà interrogé une fois par image.
- `ÉCHAP` quitte depuis l'écran-titre, comme ailleurs.
- Le `/check` pilote la transition **une fois**, hors des images mesurées : il pousse
  `titre`, injecte `R`, appelle `Up_titre`, et vérifie que la scène du dessus est
  bien `jeu` (`titre=1` dans le bilan, code d'échec `11` sinon). Le temps écoulé est
  rendu ensuite, car la flottement de la pièce d'or lit `$g_fTemps` et que le verrou
  d'image compte retrouver la frame d'origine.

La règle à retenir : chaque fois qu'un chemin d'exécution n'est emprunté que par une
souris ou un clavier humain, il faut lui fabriquer un déclencheur scripté — sinon la
suite prouve ce que le moteur dessine, pas ce que le joueur peut faire.

## 22. Une structure passée par valeur est un trou d'ABI, pas une nuance

`ID2D1DeviceContext::DrawLine` reçoit ses deux extrémités en `D2D1_POINT_2F` **par
valeur** : deux flottants, huit octets. C'est la seule méthode du moteur à faire
ainsi - partout ailleurs Direct2D passe des adresses (`FillRectangle`,
`DrawEllipse`, `SetTransform`, `DrawBitmap`), et ces appels rendent pareil en 32 et
en 64 bits.

Mesures sur cette machine, 3.3.16.1, avec `AutoIt3.exe` et `AutoIt3_x64.exe` extrait
de l'installateur :

| forme des arguments | 32 bits | 64 bits |
| --- | --- | --- |
| quatre `float` (x1 y1 x2 y2) | ligne peinte, processus propre | ligne peinte, puis `0xC0000409` à la sortie du processus, après le bilan complet |
| deux `double` (chaque paire de flottants recollée en un seul SSE) | plus de ligne du tout, et `0xC0000409` | plus de ligne du tout, sortie propre |
| `FillRectangle` pivotné | ligne peinte, 49/49 assertions | ligne peinte, 49/49 assertions, capture identique pixel pour pixel à la version 32 bits |

Le verrou d'image est ce qui a départagé les trois lignes : sans lui, les `double`
auraient été validés comme une correction (plus aucun code de retour anormal) alors
qu'ils ne dessinaient plus rien.

Le moteur retient donc la troisième forme : `_Nova_DrawLine` peint un rectangle de
`longueur × épaisseur`, centré sur le milieu du segment, pivoté de l'angle du
segment par `__Nova_SpriteTransformPush`. `ACos(-1)` sert de π et `ATan(dy/dx)`
suffit, parce qu'un rectangle tourné de 180 degrés est le même rectangle. Pour un
segment horizontal ou vertical, la boîte obtenue est exactement celle que peignait
`DrawLine` en rendu aliasé : le verrou `bbox #ff00ff 220,78,380,82` n'a pas bougé.

La règle à retenir : **sur une vtable COM, ne passer par valeur que ce que les deux
largeurs savent poser au même endroit.** Si une méthode n'existe qu'en passage par
valeur, on la remplace par une primitive par adresse et on refait le calcul à la
main - quitte à payer deux `SetTransform` par tracé.

## 23. Le son : `dsound.dll` pour les effets, MCI pour la musique

L'idée 6 du cahier demandait la hauteur (`_Nova_SoundPitch`) et la position
stéréo (`_Nova_SoundPan`) sans ajouter une seule dll au paquet. `dsound.dll` est
livrée par Windows : c'est un appel système, pas une dépendance.

Le moteur garde donc **deux backends triés à l'ouverture** :

| backend | ce qu'il sait faire | ce qu'il refuse |
| --- | --- | --- |
| DirectSound (poignées `ds1`..`ds64`) | PCM lu en RAM, volume, hauteur, panoramique | rien sur cette machine |
| MCI (poignées `nova1`..) | mp3, ogg, tout format décodé par le système | hauteur, panoramique, volume fin |

`_Nova_MusicPlay` est volontairement forcé sur MCI, même pour un `.wav` : une
musique de fond doit pouvoir peser 40 Mo sans passer par la RAM.

### Les plages ne sont pas devinées, elles sont mesurées

Tout ce qui suit a été relevé sur cette machine, en 32 bits, avec
`DSBCAPS_LOCSOFTWARE` demandé explicitement :

| méthode | accepte | refuse |
| --- | --- | --- |
| `SetVolume` | `-10000..0` millibels | `-11000` -> `0x80070057` |
| `SetPan` | `-10000..+10000` | `+-11000` |
| `SetFrequency` | `100..100000` Hz | `99` |

`SetFrequency` accepte aussi `100001` : la borne basse est stricte, la borne haute
tolérante, et c'est l'API publique qui écrase à 100000, pas la carte. Le plancher
de `SetVolume` n'est **pas** `-100000` (le silence théorique, -100 dB) mais
`-10000` : écrire `-100000` ferait échouer l'appel au lieu de couper le son.

La correspondance volume 0..1000 -> millibels est logarithmique, comme l'oreille :

```
mb = 20000 * log10(volume / 1000)      ; 500 -> -6020 mb, soit -6 dB
```

Deux pièges d'atelier, chacun mesuré :

- **`Log()` d'AutoIt est néperien.** Oublier `/Log(10)` divisait la pente par
  2,30 et le demi-volume sortait à -2,6 dB.
- **`FileOpen($f, 1)` n'est pas une lecture binaire**, c'est une ouverture en
  **ajout**. Le fichier était réécrit, `BinaryLen` valait 0, l'analyse WAV
  échouait en silence et le moteur retombait sur MCI : les tests voyaient
  `nova1` là où ils attendaient `ds1`. Mode 16 (`$FO_BINARY`) seulement.

### Deux formes figées par l'arithmétique d'appel

`WAVEFORMATEX` fait 18 octets et `nBlockAlign` y est un **`ushort`** : le décrire
en `dword` décale `nBitsPerSample` et `cbSize`, et le taux lu devient un nombre
au hasard - un `SetFrequency` calibré sur 44100 Hz aurait été appliqué à une
fréquence inventée.

`DSBUFFERDESC` est décrit avec **cinq champs**, `dwSize` calculé par
`DllStructGetSize` (20 octets en x86, 24 en x64 à cause du `ptr` qui aligne).
L'en-tête officiel en déclare davantage : le pilote ne lit que ce que `dwSize`
annonce.

Enfin, les trois réglages sont **trois fonctions écrites en toutes lettres**
(`__NGm_DSSetVol`, `__NGm_DSSetPan`, `__NGm_DSSetFreq`) plutôt qu'un helper
générique recevant le type et le numéro de slot en paramètre. Un tel helper rend
l'appel variable et le verrou d'arithmétique ne peut plus compter les arguments :
or `stdcall` dépile le nombre d'octets qu'on lui annonce (voir section 1).

### La politique de repli est le vrai contrat

`__NGm_DS_Init` et `__NGm_DS_Load` rendent -1 au premier échec - aucune carte,
niveau coopératif refusé, WAV inconnu, table pleine - et l'appelant ouvre alors le
fichier avec MCI. Le jeu ne perd jamais un son ; il perd seulement la hauteur et
le panoramique, qui répondent `0` avec `@error = $NOVA_ERR_UNSUPPORTED`. Handle
fermé, device absent, table pleine : trois cas, même réponse.

Le pointeur `IDirectSound8` n'est **pas** confié à `__Nova_Track` : il est libéré
une seule fois, dans `__NGm_CloseAllSounds`. Un pointeur libéré deux fois tue le
processus (`0xC0000409`) après le dernier bilan, donc la propriété doit rester
unique et expresse.

`SetCooperativeLevel($g_NG_hWnd, 3)` (`DCL_NORMAL`) est posé juste après la
création : sans lui `CreateSoundBuffer` réussit, `Lock` réussit, et `Play` refuse
- le son est chargé et muet, le pire des échecs parce qu'il ne logge rien.

Les 213 assertions de `tests/02_lifecycle.au3` passent sur les deux largeurs avec
une sortie propre, et verrouillent aussi bien les plages que le repli MCI.

## 24. « `0` pour le vol libre » : une promesse de doc vaut un contrat, pas une intention

`_Nova_BodyMove` et `_Nova_BodyStep` annoncent `$iMap - map id, or 0 for free flight`.
Jusqu'ici, `__NGm_MapOK` exigeait `$iMap >= 1` : avec 0, la fonction sortait par
`SetError($NOVA_ERR_PARAM)` **après** avoir intégré la gravité dans la vitesse, donc
le corps gagnait un `vy` correct et ne bougeait jamais d'un pixel. Silencieux côté
jeu - `@error` n'est pas relu - et invisible côté test : les sept appels
`_Nova_BodyStep(0, …)` de la section « dynamics » de `tests/02_lifecycle.au3`
n'assertissaient que `vx`, `vy`, `av` et `angle`, jamais `x` ni `y`. La doc était
fausse depuis la première livraison et rien ne le disait.

Le 2026-11-05, `_Nova_BodyMove` traite 0 comme un cas à part, sur le modèle de
`_Nova_CameraFollow` qui lui aussi accepte « pas de carte » : le déplacement est
appliqué en entier, `$NOVA_BODY_GROUND` à 0, masque de collision à `$NOVA_HIT_NONE`,
`@error` à 0. Un id au-delà de la dernière carte allouée reste une erreur de
paramètre - la frontière est verrouillée par le test existant `_Nova_BodyMove(999, …)`.
Les sous-étapes de 2 px ne servent qu'à ne pas traverser un mur ; sans mur, les
payer ne rendait rien.

Trois assertions ajoutées, et c'est tout l'intérêt : une sur la position atteinte
après 60 pas à 400 px/s (`y` de 100 à 500), une sur `ground`/`hit` à zéro, une sur
`_Nova_BodyMove(0, …)` qui accepte le déplacement. 210 → 213, vertes sur x86 et x64.

**Leçon à réappliquer** : un paramètre documenté « ou 0 » est une fonctionnalité.
Si le test qui l'entoure ne mesure pas l'effet promis, la promesse n'existe pas.

