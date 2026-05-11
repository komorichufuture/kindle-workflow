@echo off
setlocal enabledelayedexpansion

set "MANGA=F:\issue\drafts\manga"
set "OUTPUT=F:\issue\output"
set "CONVERTER=F:\issue\Calibre Portable\Calibre\ebook-convert.exe"
set "HTMLFILE=%MANGA%\manga.html"

set "COVER_OPT="
if exist "F:\issue\drafts\images\cover.jpg" (
    set "COVER_OPT=--cover "F:\issue\drafts\images\cover.jpg""
) else if exist "F:\issue\drafts\images\cover.png" (
    set "COVER_OPT=--cover "F:\issue\drafts\images\cover.png""
)

(
    echo ^<!DOCTYPE html^>
    echo ^<html^>^<head^>^<meta charset="utf-8"^>^<title^>Manga^</title^>^</head^>
    echo ^<body^>
) > "%HTMLFILE%"

set "COUNT=0"
for /f "delims=" %%F in ('dir /b /on "%MANGA%\*.jpg" "%MANGA%\*.jpeg" "%MANGA%\*.png" 2^>nul') do (
    set /a COUNT+=1
    echo ^<div^>^<img src="%%F" alt="%%F"^>^</div^> >> "%HTMLFILE%"
)

echo ^</body^>^</html^> >> "%HTMLFILE%"

if "%COUNT%"=="0" (
    echo No images found in %MANGA%
    del "%HTMLFILE%"
    exit /b 1
)

echo Found %COUNT% image(s). Building manga.epub...

if not exist "%OUTPUT%" mkdir "%OUTPUT%"

"%CONVERTER%" "%HTMLFILE%" "%OUTPUT%\manga.epub" ^
    --manga-input ^
    --right-to-left ^
    --no-process-images ^
    %COVER_OPT%

if %errorlevel% neq 0 (
    echo FAILED to build manga.epub
) else (
    echo OK: manga.epub
)

del "%HTMLFILE%"
echo Done.
endlocal
