@echo off
setlocal EnableExtensions EnableDelayedExpansion

REM ────────────────────────────────────────────────
REM  Script .bat : génère une page HTML par dossier
REM  + une page d'index principale
REM ────────────────────────────────────────────────

REM — Extensions à reconnaître
set "EXT_IMG=jpg jpeg png gif webp bmp jfif svg"
set "EXT_SONG=mp3 wav flac m4a ogg oga opus aac aiff amr wma mid midi ra au mka pcm alac dsd"
set "EXT_VIDEO=mp4 avi mov mkv webm m4v mpg mpeg wmv flv 3gp 3g2 mts m2ts ts vob ogv ogm rm rmvb asf"
set "EXT_ARCH=zip rar 7z tar gz bz2 tgz tbz iso cab arj lzh z"
set "EXT_FONT=ttf otf woff woff2 eot"

REM — Créer index.html vide en UTF-8 
set "INDEX=index.html"
powershell -NoProfile -Command "Set-Content -Path '%INDEX%' -Value '' -Encoding UTF8" >nul 2>&1

REM — En-tête index.html
>>"%INDEX%" echo ^<^^!DOCTYPE html^>
>>"%INDEX%" echo ^<html lang="fr"^>
>>"%INDEX%" echo ^<head^>
>>"%INDEX%" echo   ^<title^>Le site de Pascal Delfosse - Inventaire des tiroirs^</title^>
>>"%INDEX%" echo   ^<meta http-equiv="Content-Type" content="text/html; charset=utf-8"^>
>>"%INDEX%" echo   ^<meta name="viewport" content="width=device-width, initial-scale=1.0"^>
>>"%INDEX%" echo   ^<link rel="icon" href="https://filedn.eu/llN3kr5vmyEBPIWCwFj3O6h/Site_Web/favicondepascal.png" type="image/png"^>
>>"%INDEX%" echo   ^<link rel="icon" href="https://filedn.eu/llN3kr5vmyEBPIWCwFj3O6h/Site_Web/favicondepascal.ico" type="image/x-icon"^>
>>"%INDEX%" echo   ^<link rel="shortcut icon" href="https://filedn.eu/llN3kr5vmyEBPIWCwFj3O6h/Site_Web/favicondepascal.ico" type="image/x-icon"^>
>>"%INDEX%" echo   ^<link rel="stylesheet" type="text/css" href="https://filedn.eu/llN3kr5vmyEBPIWCwFj3O6h/Site_Web/style.css"^>
>>"%INDEX%" echo   ^<script src="https://filedn.eu/llN3kr5vmyEBPIWCwFj3O6h/Site_Web/script.js"^>^</script^>
>>"%INDEX%" echo   ^<script src="https://filedn.eu/llN3kr5vmyEBPIWCwFj3O6h/Site_Web/menu.js" defer^>^</script^>
>>"%INDEX%" echo   ^<link rel="stylesheet" href="https://filedn.eu/llN3kr5vmyEBPIWCwFj3O6h/Site_Web/basedusite.css"^>
>>"%INDEX%" echo ^</head^>
>>"%INDEX%" echo ^<body^>
>>"%INDEX%" echo   ^<nav class="social-menu"^>
>>"%INDEX%" echo     ^<ul^>
>>"%INDEX%" echo       ^<li^>^<a href="https://fr.pinterest.com/pascal509/mes-tableaux-tous-genre/" target="_blank"^>Pinterest^</a^>^</li^>
>>"%INDEX%" echo       ^<li^>^<a href="https://www.flickr.com/photos/delfossepascal" target="_blank"^>Flickr^</a^>^</li^>
>>"%INDEX%" echo       ^<li^>^<a href="https://www.tumblr.com/lestoilesdepascal" target="_blank"^>Tumblr^</a^>^</li^>
>>"%INDEX%" echo       ^<li^>^<a href="https://x.com/PascalDelfossee" target="_blank"^>X^</a^>^</li^>
>>"%INDEX%" echo       ^<li^>^<a href="https://www.tiktok.com/@delfossepascal" target="_blank"^>TikTok^</a^>^</li^>
>>"%INDEX%" echo       ^<li^>^<a href="https://www.youtube.com/c/DelfossePascal" target="_blank"^>YouTube^</a^>^</li^>
>>"%INDEX%" echo     ^</ul^>
>>"%INDEX%" echo   ^</nav^>
>>"%INDEX%" echo   ^<header^>^</header^>
>>"%INDEX%" echo   ^<style^>
>>"%INDEX%" echo     body { font-family: Arial, sans-serif; background:#fefefe; text-align:center; }
>>"%INDEX%" echo     h1 { color:#333; }
>>"%INDEX%" echo     ul { list-style:none; padding:0; }
>>"%INDEX%" echo     li { margin:6px 0; }
>>"%INDEX%" echo     a { text-decoration:none; color:#0066cc; font-weight:bold; }
>>"%INDEX%" echo     a:hover { color:#004499; }
>>"%INDEX%" echo   ^</style^>
>>"%INDEX%" echo   ^<script src="https://filedn.eu/llN3kr5vmyEBPIWCwFj3O6h/Site_Web/couleurs.js"^>^</script^>
>>"%INDEX%" echo ^</head^>
>>"%INDEX%" echo   ^<main^>
>>"%INDEX%" echo   ^<h1^>Inventaire principal des tiroirs^</h1^>
>>"%INDEX%" echo   ^<ul^>

REM — Parcours de tous les dossiers de la racine
for /D %%D in (*) do (
  call :CreatePage "%%~nxD"
  >>"%INDEX%" echo     ^<li^>^<a href="%%~nxD.html"^>%%~nxD^</a^>^</li^>
)

>>"%INDEX%" echo   ^</ul^>
>>"%INDEX%" echo   ^</main^>
>>"%INDEX%" echo ^</body^>
>>"%INDEX%" echo ^</html^>

echo.
echo ───────────────────────────────────────────
echo  Fini ! Pages HTML créées + index.html
echo ───────────────────────────────────────────
echo.
goto :eof


REM ───────────────────────────────────────────
REM  Sous-routine : CreatePage
REM ───────────────────────────────────────────
:CreatePage
set "DN=%~1"
set "OUTFILE=%DN%.html"

REM Créer fichier HTML vide en UTF-8
powershell -NoProfile -Command "Set-Content -Path '%OUTFILE%' -Value '' -Encoding UTF8" >nul 2>&1

REM En-tête HTML personnalisé pour chaque page
>>"%OUTFILE%" echo ^<^^!DOCTYPE html^>
>>"%OUTFILE%" echo ^<html lang="fr"^>
>>"%OUTFILE%" echo ^<head^>
>>"%OUTFILE%" echo ^<title^>Le site de Pascal Delfosse - Inventaire des tiroirs^</title^>
>>"%OUTFILE%" echo ^<meta http-equiv="Content-Type" content="text/html; charset=utf-8"^>
>>"%OUTFILE%" echo ^<meta name="viewport" content="width=device-width, initial-scale=1.0"^>
>>"%OUTFILE%" echo ^<link rel="icon" href="https://filedn.eu/llN3kr5vmyEBPIWCwFj3O6h/Site_Web/favicondepascal.png" type="image/png"^>
>>"%OUTFILE%" echo ^<link rel="icon" href="https://filedn.eu/llN3kr5vmyEBPIWCwFj3O6h/Site_Web/favicondepascal.ico" type="image/x-icon"^>
>>"%OUTFILE%" echo ^<link rel="shortcut icon" href="https://filedn.eu/llN3kr5vmyEBPIWCwFj3O6h/Site_Web/favicondepascal.ico" type="image/x-icon"^>
>>"%OUTFILE%" echo ^<link rel="stylesheet" type="text/css" href="https://filedn.eu/llN3kr5vmyEBPIWCwFj3O6h/Site_Web/style.css"^>
>>"%OUTFILE%" echo ^<script src="https://filedn.eu/llN3kr5vmyEBPIWCwFj3O6h/Site_Web/script.js"^>^</script^>
>>"%OUTFILE%" echo ^<script src="https://filedn.eu/llN3kr5vmyEBPIWCwFj3O6h/Site_Web/menu.js" defer^>^</script^>
>>"%OUTFILE%" echo ^<link rel="stylesheet" href="https://filedn.eu/llN3kr5vmyEBPIWCwFj3O6h/Site_Web/basedusite.css"^>
>>"%OUTFILE%" echo ^</head^>
>>"%OUTFILE%" echo ^<body^>
>>"%OUTFILE%" echo ^<nav class="social-menu"^>
>>"%OUTFILE%" echo ^<ul^>
>>"%OUTFILE%" echo ^<li^>^<a href="https://fr.pinterest.com/pascal509/mes-tableaux-tous-genre/" target="_blank"^>Pinterest^</a^>^</li^>
>>"%OUTFILE%" echo ^<li^>^<a href="https://www.flickr.com/photos/delfossepascal" target="_blank"^>Flickr^</a^>^</li^>
>>"%OUTFILE%" echo ^<li^>^<a href="https://www.tumblr.com/lestoilesdepascal" target="_blank"^>Tumblr^</a^>^</li^>
>>"%OUTFILE%" echo ^<li^>^<a href="https://x.com/PascalDelfossee" target="_blank"^>X^</a^>^</li^>
>>"%OUTFILE%" echo ^<li^>^<a href="https://www.tiktok.com/@delfossepascal" target="_blank"^>TikTok^</a^>^</li^>
>>"%OUTFILE%" echo ^<li^>^<a href="https://www.youtube.com/c/DelfossePascal" target="_blank"^>YouTube^</a^>^</li^>
>>"%OUTFILE%" echo ^</ul^>
>>"%OUTFILE%" echo ^</nav^>
>>"%OUTFILE%" echo   ^<header^>^</header^>
>>"%OUTFILE%" echo   ^<style^>
>>"%OUTFILE%" echo     body { font-family: Arial, sans-serif; background:#fefefe; text-align:center; }
>>"%OUTFILE%" echo     h1 { color:#444; }
>>"%OUTFILE%" echo     .gallery { display:flex; flex-wrap:wrap; gap:12px; justify-content:center; }
>>"%OUTFILE%" echo     .gallery img {
>>"%OUTFILE%" echo       max-width:200px;
>>"%OUTFILE%" echo       max-height:200px;
>>"%OUTFILE%" echo       border-radius:12px;
>>"%OUTFILE%" echo       box-shadow:0 2px 6px rgba(0,0,0,0.15);
>>"%OUTFILE%" echo       transition: transform 0.3s ease, box-shadow 0.3s ease;
>>"%OUTFILE%" echo     }
>>"%OUTFILE%" echo     .gallery img:hover {
>>"%OUTFILE%" echo       transform: scale(1.08);
>>"%OUTFILE%" echo       box-shadow:0 6px 18px rgba(0,0,0,0.3);
>>"%OUTFILE%" echo     }
>>"%OUTFILE%" echo     .font-list {
>>"%OUTFILE%" echo       display: flex;
>>"%OUTFILE%" echo       flex-direction: column;
>>"%OUTFILE%" echo       gap: 30px;
>>"%OUTFILE%" echo       max-width: 800px;
>>"%OUTFILE%" echo       margin: 20px auto;
>>"%OUTFILE%" echo       align-items: center;
>>"%OUTFILE%" echo     }
>>"%OUTFILE%" echo     .font-item {
>>"%OUTFILE%" echo       width: 100%%;
>>"%OUTFILE%" echo       padding: 20px;
>>"%OUTFILE%" echo       background: #f9f9f9;
>>"%OUTFILE%" echo       border-radius: 12px;
>>"%OUTFILE%" echo       box-shadow: 0 2px 6px rgba(0,0,0,0.1);
>>"%OUTFILE%" echo       transition: box-shadow 0.3s ease;
>>"%OUTFILE%" echo     }
>>"%OUTFILE%" echo     .font-item:hover {
>>"%OUTFILE%" echo       box-shadow: 0 4px 12px rgba(0,0,0,0.2);
>>"%OUTFILE%" echo     }
>>"%OUTFILE%" echo     .font-name {
>>"%OUTFILE%" echo       font-weight: bold;
>>"%OUTFILE%" echo       color: #0066cc;
>>"%OUTFILE%" echo       margin-bottom: 15px;
>>"%OUTFILE%" echo       font-size: 1.1em;
>>"%OUTFILE%" echo     }
>>"%OUTFILE%" echo     .font-preview {
>>"%OUTFILE%" echo       font-size: 28px;
>>"%OUTFILE%" echo       padding: 15px;
>>"%OUTFILE%" echo       background: white;
>>"%OUTFILE%" echo       border-radius: 8px;
>>"%OUTFILE%" echo       margin-top: 10px;
>>"%OUTFILE%" echo       min-height: 60px;
>>"%OUTFILE%" echo       display: flex;
>>"%OUTFILE%" echo       align-items: center;
>>"%OUTFILE%" echo       justify-content: center;
>>"%OUTFILE%" echo     }
>>"%OUTFILE%" echo     .back-btn {
>>"%OUTFILE%" echo       display:inline-block;
>>"%OUTFILE%" echo       margin:15px auto;
>>"%OUTFILE%" echo       padding:10px 20px;
>>"%OUTFILE%" echo       background:#0066cc;
>>"%OUTFILE%" echo       color:#fff;
>>"%OUTFILE%" echo       border-radius:25px;
>>"%OUTFILE%" echo       text-decoration:none;
>>"%OUTFILE%" echo       font-weight:bold;
>>"%OUTFILE%" echo       box-shadow:0 3px 6px rgba(0,0,0,0.2);
>>"%OUTFILE%" echo       transition: background 0.3s ease, transform 0.2s ease;
>>"%OUTFILE%" echo     }
>>"%OUTFILE%" echo     .back-btn:hover {
>>"%OUTFILE%" echo       background:#004499;
>>"%OUTFILE%" echo       transform:scale(1.05);
>>"%OUTFILE%" echo     }
>>"%OUTFILE%" echo   ^</style^>
>>"%OUTFILE%" echo ^</head^>
>>"%OUTFILE%" echo ^<body^>
>>"%OUTFILE%" echo   ^<main^>
>>"%OUTFILE%" echo   ^<h1^>Inventaire du dossier « %DN% »^</h1^>
>>"%OUTFILE%" echo   ^<p^>^<a href="index.html" class="back-btn"^>⬅ Retour à l'index^</a^>^</p^>

call :WriteCategory "Images"   "%DN%" "%EXT_IMG%"   "%OUTFILE%"
call :WriteCategory "Chansons" "%DN%" "%EXT_SONG%"  "%OUTFILE%"
call :WriteCategory "Vidéos"   "%DN%" "%EXT_VIDEO%" "%OUTFILE%"
call :WriteCategory "Archives" "%DN%" "%EXT_ARCH%"  "%OUTFILE%"
call :WriteCategory "Polices"  "%DN%" "%EXT_FONT%"  "%OUTFILE%"

>>"%OUTFILE%" echo   ^<p^>^<a href="index.html" class="back-btn"^>⬅ Retour à l'index^</a^>^</p^>
>>"%OUTFILE%" echo   ^</main^>
>>"%OUTFILE%" echo ^<script^>
>>"%OUTFILE%" echo   const fontElements = document.querySelectorAll('.font-item');
>>"%OUTFILE%" echo   const previewText = "The quick brown fox jumps over the lazy dog";
>>"%OUTFILE%" echo   fontElements.forEach((item, index) =^> {
>>"%OUTFILE%" echo     const link = item.querySelector('a');
>>"%OUTFILE%" echo     const preview = item.querySelector('.font-preview');
>>"%OUTFILE%" echo     if (link ^&^& preview) {
>>"%OUTFILE%" echo       const fontUrl = link.getAttribute('href');
>>"%OUTFILE%" echo       const fontName = 'CustomFont' + index;
>>"%OUTFILE%" echo       const fontFace = new FontFace(fontName, `url('${fontUrl}')`);
>>"%OUTFILE%" echo       fontFace.load().then(loadedFont =^> {
>>"%OUTFILE%" echo         document.fonts.add(loadedFont);
>>"%OUTFILE%" echo         preview.style.fontFamily = fontName;
>>"%OUTFILE%" echo         preview.textContent = previewText;
>>"%OUTFILE%" echo       }).catch(err =^> {
>>"%OUTFILE%" echo         preview.textContent = "Erreur de chargement";
>>"%OUTFILE%" echo         preview.style.fontSize = "14px";
>>"%OUTFILE%" echo       });
>>"%OUTFILE%" echo     }
>>"%OUTFILE%" echo   });
>>"%OUTFILE%" echo ^</script^>
>>"%OUTFILE%" echo ^<script src="https://filedn.eu/llN3kr5vmyEBPIWCwFj3O6h/Site_Web/couleurs.js"^>^</script^>
>>"%OUTFILE%" echo ^</body^>
>>"%OUTFILE%" echo ^</html^>

echo Page générée : %OUTFILE%
goto :eof


REM ───────────────────────────────────────────
REM  Sous-routine : WriteCategory
REM ───────────────────────────────────────────
:WriteCategory
setlocal EnableDelayedExpansion
set "CAT=%~1"
set "DIR=%~2"
set "EXT=%~3"
set "OUT=%~4"
set "FOUND=0"


REM Vérifie s'il existe au moins un fichier correspondant
for %%E in (%EXT%) do (
  for /R "%DIR%" %%F in (*.%%E) do (
    if exist "%%~fF" set "FOUND=1"
  )
)

if "!FOUND!"=="0" (
  endlocal & goto :eof
)

>>"%OUT%" echo   ^<h3^>%CAT%^</h3^>

if /I "%CAT%"=="Images" (
  >>"%OUT%" echo   ^<div class="gallery"^>
) else if /I "%CAT%"=="Polices" (
  >>"%OUT%" echo   ^<div class="font-list"^>
) else (
  >>"%OUT%" echo   ^<ul^>
)

REM Boucle récursive pour lister fichiers
for %%E in (%EXT%) do (
  for /R "%DIR%" %%F in (*.%%E) do (
    if exist "%%~fF" (
      set "REL=%%~fF"
      set "REL=!REL:%cd%\=!"
      set "REL=!REL:\=/%!"
      if "!REL:~0,1!"=="/" set "REL=!REL:~1!"
      
      if /I "%CAT%"=="Images" (
        >>"%OUT%" echo     ^<img src="!REL!" alt="%%~nxF"^>
      ) else if /I "%CAT%"=="Polices" (
        >>"%OUT%" echo     ^<div class="font-item"^>
        >>"%OUT%" echo       ^<div class="font-name"^>
        >>"%OUT%" echo         ^<a href="!REL!" target="_blank"^>%%~nxF^</a^>
        >>"%OUT%" echo       ^</div^>
        >>"%OUT%" echo       ^<div class="font-preview"^>Chargement...^</div^>
        >>"%OUT%" echo     ^</div^>
      ) else (
        >>"%OUT%" echo     ^<li^>^<a href="!REL!" target="_blank"^>%%~nxF^</a^>^</li^>
      )
    )
  )
)

if /I "%CAT%"=="Images" (
  >>"%OUT%" echo   ^</div^>
) else if /I "%CAT%"=="Polices" (
  >>"%OUT%" echo   ^</div^>
) else (
  >>"%OUT%" echo   ^</ul^>
)

endlocal & goto :eof