@echo off
setlocal enabledelayedexpansion

set "PHOTOS=F:\issue\drafts\photos"
set "OUTPUT=F:\issue\output"
set "CONVERTER=F:\issue\Calibre Portable\Calibre\ebook-convert.exe"
set "HTMLFILE=%PHOTOS%\photobook.html"

set "COVER_OPT="
if exist "F:\issue\drafts\images\cover.jpg" (
    set "COVER_OPT=--cover "F:\issue\drafts\images\cover.jpg""
) else if exist "F:\issue\drafts\images\cover.png" (
    set "COVER_OPT=--cover "F:\issue\drafts\images\cover.png""
)

(
    echo ^<!DOCTYPE html^>
    echo ^<html^>^<head^>^<meta charset="utf-8"^>^<title^>Photo Book^</title^>^</head^>
    echo ^<body^>
) > "%HTMLFILE%"

set "COUNT=0"
for %%F in ("%PHOTOS%\*.jpg" "%PHOTOS%\*.jpeg" "%PHOTOS%\*.png") do (
    set /a COUNT+=1
    echo ^<div^>^<img src="%%~nxF" alt="%%~nxF"^>^</div^> >> "%HTMLFILE%"
)

echo ^</body^>^</html^> >> "%HTMLFILE%"

if "%COUNT%"=="0" (
    echo No images found in %PHOTOS%
    del "%HTMLFILE%"
    exit /b 1
)

echo Found %COUNT% image(s). Building photobook.epub...

if not exist "%OUTPUT%" mkdir "%OUTPUT%"

"%CONVERTER%" "%HTMLFILE%" "%OUTPUT%\photobook.epub" ^
    --jpeg-compression-level 85 ^
    --reduce-image-to 1600 1600 ^
    %COVER_OPT%

if %errorlevel% neq 0 (
    echo FAILED to build photobook.epub
) else (
    echo OK: photobook.epub
)

del "%HTMLFILE%"
echo Done.
endlocal
