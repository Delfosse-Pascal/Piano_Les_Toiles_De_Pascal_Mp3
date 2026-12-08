@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

set OUTPUT=index.html

rem === Création du fichier HTML complet ===
(
echo ^<!DOCTYPE html^>
echo ^<html lang="fr"^>
echo ^<head^>
echo ^<meta charset="UTF-8"^>
echo ^<meta name="viewport" content="width=device-width, initial-scale=1.0"^>
echo ^<title^>Structure du site – Tous les fichiers HTML^</title^>
echo ^<link rel="icon" href="https://filedn.eu/llN3kr5vmyEBPIWCwFj3O6h/Site_Web/favicondepascal.png" type="image/png"^>
echo ^<link rel="icon" href="https://filedn.eu/llN3kr5vmyEBPIWCwFj3O6h/Site_Web/favicondepascal.ico" type="image/x-icon"^>
echo ^<link rel="shortcut icon" href="https://filedn.eu/llN3kr5vmyEBPIWCwFj3O6h/Site_Web/favicondepascal.ico" type="image/x-icon"^>
echo ^<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"^>
echo ^<style^>
echo body{font-family:"Book Antiqua","Georgia",serif;background:radial-gradient^(circle at top left,#faf6ef,#e9decf^);color:#2c1e0f;margin:0;padding:40px;animation:fadeIn 2s ease-in;}
echo h1{text-align:center;color:#4b3621;font-size:2em;text-shadow:1px 1px 3px rgba^(0,0,0,0.3^);animation:float 5s ease-in-out infinite;}
echo ul{list-style:none;margin:2em auto;padding-left:0;max-width:900px;}
echo li{margin:.5em 0;background:linear-gradient^(90deg,#fffdf8,#f7e9cf^);padding:.6em 1em;border-radius:12px;box-shadow:0 2px 5px rgba^(0,0,0,0.1^);transition:all .4s ease;display:flex;align-items:center;}
echo li:hover{transform:translateX^(10px^) scale^(1.03^);background:linear-gradient^(90deg,#ffeec0,#fff6d6^);box-shadow:0 4px 12px rgba^(0,0,0,0.2^);}
echo li::before{content:"🌐";margin-right:.8em;font-size:1.3em;animation:glow 3s infinite;}
echo a{text-decoration:none;color:#3b2b14;font-weight:bold;flex:1;transition:color .3s ease;}
echo a:hover{color:#7b4f16;text-shadow:0 0 5px rgba^(255,215,0,0.6^);}
echo footer{text-align:center;margin-top:3em;color:#555;font-size:.9em;animation:fadeIn 3s ease-in;}
echo @keyframes fadeIn{from{opacity:0;}to{opacity:1;}}
echo @keyframes float{0%%%%{transform:translateY^(0^);}50%%%%{transform:translateY^(-10px^);}100%%%%{transform:translateY^(0^);}}
echo @keyframes glow{0%%%%{filter:drop-shadow^(0 0 0px rgba^(255,215,0,0^)^);}50%%%%{filter:drop-shadow^(0 0 6px rgba^(255,215,0,0.9^)^);}100%%%%{filter:drop-shadow^(0 0 0px rgba^(255,215,0,0^)^);}}
echo ^</style^>
echo ^</head^>
echo ^<body^>
echo ^<h1^>Tous les fichiers HTML du site^</h1^>
echo ^<ul^>
) > "%OUTPUT%"

rem === Recherche de tous les fichiers .html dans tous les tiroirs ===
for /r %%F in (*.html) do (
    rem On saute le fichier généré lui-même
    if /i not "%%~nxF"=="index.html" (
        set "relpath=%%F"
        rem On remplace le chemin absolu par un chemin relatif
        set "relpath=!relpath:%cd%\=!"
        rem On extrait le dossier parent (le tiroir)
        for %%A in ("%%~dpF.") do set "tiroir=%%~nxA"
        rem Nom du fichier
        set "fichier=%%~nxF"
        echo ^<li^>^<a href="!relpath!" target="_blank"^>!tiroir!/!fichier!^</a^>^</li^> >> "%OUTPUT%"
    )
)



rem === Pied de page ===
(
echo ^</ul^>
echo ^<footer^>Créé avec soin par ^<a href="https://filedn.eu/llN3kr5vmyEBPIWCwFj3O6h/index.html"^>^<b^>Pascal^</b^>^</a^>^</footer^>
echo ^</body^>
echo ^</html^>
) >> "%OUTPUT%"


echo.
echo ✅ Index HTML généré avec les noms de tiroirs et fichiers .html uniquement.
echo.

endlocal & goto :eof