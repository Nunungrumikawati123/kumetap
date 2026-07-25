@echo off
setlocal enabledelayedexpansion

REM Pindah ke folder tempat file .bat berada
cd /d "%~dp0"

echo ==========================================
echo  File Organizer - Merapikan File Otomatis
echo ==========================================
echo.

REM Membuat folder kategori jika belum ada
for %%D in (Images Videos Documents Applications Archives Audio Others) do (
    if not exist "%%D" (
        mkdir "%%D"
        echo Folder dibuat: %%D
    )
)

echo.
echo Mulai merapikan file...
echo.

REM Loop semua file di folder ini
for %%F in (*.*) do (
    REM Jangan pindahkan file batch yang sedang berjalan
    if /I not "%%~nxF"=="%~nx0" (
        
        set "ext=%%~xF"
        set "target=Others"

        REM Images
        if /I "!ext!"==".jpg" set "target=Images"
        if /I "!ext!"==".jpeg" set "target=Images"
        if /I "!ext!"==".png" set "target=Images"
        if /I "!ext!"==".gif" set "target=Images"
        if /I "!ext!"==".bmp" set "target=Images"
        if /I "!ext!"==".webp" set "target=Images"

        REM Videos
        if /I "!ext!"==".mp4" set "target=Videos"
        if /I "!ext!"==".avi" set "target=Videos"
        if /I "!ext!"==".mkv" set "target=Videos"
        if /I "!ext!"==".mov" set "target=Videos"
        if /I "!ext!"==".wmv" set "target=Videos"

        REM Documents
        if /I "!ext!"==".pdf" set "target=Documents"
        if /I "!ext!"==".doc" set "target=Documents"
        if /I "!ext!"==".docx" set "target=Documents"
        if /I "!ext!"==".xls" set "target=Documents"
        if /I "!ext!"==".xlsx" set "target=Documents"
        if /I "!ext!"==".ppt" set "target=Documents"
        if /I "!ext!"==".pptx" set "target=Documents"
        if /I "!ext!"==".txt" set "target=Documents"

        REM Applications
        if /I "!ext!"==".exe" set "target=Applications"
        if /I "!ext!"==".msi" set "target=Applications"

        REM Archives
        if /I "!ext!"==".zip" set "target=Archives"
        if /I "!ext!"==".rar" set "target=Archives"
        if /I "!ext!"==".7z" set "target=Archives"

        REM Audio
        if /I "!ext!"==".mp3" set "target=Audio"
        if /I "!ext!"==".wav" set "target=Audio"
        if /I "!ext!"==".aac" set "target=Audio"
        if /I "!ext!"==".flac" set "target=Audio"

        REM Cek agar tidak overwrite file dengan nama sama
        if exist "!target!\%%~nxF" (
            echo SKIP: %%~nxF sudah ada di folder !target!
        ) else (
            move "%%F" "!target!\" >nul
            echo PINDAH: %%~nxF ke folder !target!
        )
    )
)

echo.
echo ==========================================
echo Selesai merapikan file.
echo ==========================================
pause