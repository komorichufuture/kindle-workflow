@echo off
setlocal enabledelayedexpansion

set "DRAFTS=F:\issue\drafts"
set "OUTPUT=F:\issue\output"
set "CONVERTER=F:\issue\Calibre Portable\Calibre\ebook-convert.exe"

set "COVER_OPT="
if exist "%DRAFTS%\images\cover.jpg" (
    set "COVER_OPT=--cover "%DRAFTS%\images\cover.jpg""
) else if exist "%DRAFTS%\images\cover.png" (
    set "COVER_OPT=--cover "%DRAFTS%\images\cover.png""
)

for %%F in ("%DRAFTS%\*.md") do (
    set "BASENAME=%%~nF"
    echo Converting: %%~nxF
    "!CONVERTER!" "%%F" "!OUTPUT!\!BASENAME!.epub" !COVER_OPT!
    if !errorlevel! neq 0 (
        echo FAILED: %%~nxF
    ) else (
        echo OK: !BASENAME!.epub
    )
)

echo Done.
endlocal
