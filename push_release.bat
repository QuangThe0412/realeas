@echo off
setlocal enabledelayedexpansion
chcp 65001 >nul

cd /d "%~dp0"

echo ╔══════════════════════════════════════╗
echo ║           BOI RELEASE PUSH           ║
echo ╚══════════════════════════════════════╝
echo.

set /p VERSION="Nhap version (vd: 0.1.2): "
if "%VERSION%"=="" (
  echo [ERROR] Khong duoc de trong!
  pause & exit /b
)

if /i not "%VERSION:~0,1%"=="v" (
  set TAG=v%VERSION%
) else (
  set TAG=%VERSION%
)

echo.
echo [INFO] Tag : %TAG%
echo.

:: ─── Tìm file MSI trong thư mục hiện tại ───
set MSI_FILE=
for %%f in (*.msi) do set MSI_FILE=%%f

if "%MSI_FILE%"=="" (
  echo [ERROR] Khong tim thay file .msi trong thu muc nay!
  pause & exit /b
)

echo [INFO] File se upload: %MSI_FILE%
echo.

:: ─── Git add / commit / push ────────────────
echo [1/4] Git add...
git add -A

echo [2/4] Git commit...
git commit -m "Release %TAG%"
if %ERRORLEVEL% neq 0 echo [WARN] Khong co gi moi de commit.

echo [3/4] Git push...
git push
if %ERRORLEVEL% neq 0 (
  echo [ERROR] Git push that bai!
  pause & exit /b
)

:: ─── Tạo GitHub Release + upload file ───────
echo [4/4] Tao GitHub Release va upload %MSI_FILE%...
gh release create %TAG% "%MSI_FILE%" --title "Release %TAG%" --notes "Release %TAG%"
if %ERRORLEVEL% neq 0 (
  echo [ERROR] Tao release that bai!
  pause & exit /b
)

echo.
echo [SUCCESS] Release %TAG% thanh cong!
gh release view %TAG% --json url -q .url
echo.
echo [DOWNLOAD LINK]
echo https://github.com/QuangThe0412/realeas/releases/download/%TAG%/%MSI_FILE%
echo.
pause

pause