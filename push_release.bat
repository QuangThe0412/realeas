@echo off
setlocal enabledelayedexpansion
chcp 65001 >nul

cd /d "%~dp0"

echo ╔══════════════════════════════════════╗
echo ║           BOI RELEASE PUSH           ║
echo ╚══════════════════════════════════════╝
echo.

:: ─── Nhập version / commit message ─────
set /p VERSION="Nhap version (vd: 0.1.2): "
if "%VERSION%"=="" (
  echo [ERROR] Khong duoc de trong!
  pause & exit /b
)

:: Tự thêm "v" nếu chưa có
if /i not "%VERSION:~0,1%"=="v" (
  set TAG=v%VERSION%
) else (
  set TAG=%VERSION%
)

echo.
echo [INFO] Commit message : Release %TAG%
echo [INFO] Tag            : %TAG%
echo.

:: ─── Git add ────────────────────────────
echo [1/4] Git add...
git add -A

:: ─── Git commit ─────────────────────────
echo [2/4] Git commit...
git commit -m "Release %TAG%"
if %ERRORLEVEL% neq 0 (
  echo [WARN] Khong co gi de commit hoac da commit roi.
)

:: ─── Git push ───────────────────────────
echo [3/4] Git push...
git push
if %ERRORLEVEL% neq 0 (
  echo [ERROR] Git push that bai!
  pause & exit /b
)

:: ─── Tạo GitHub Release ─────────────────
echo [4/4] Tao GitHub Release %TAG%...
where gh >nul 2>&1
if %ERRORLEVEL% neq 0 (
  echo [ERROR] Chua cai GitHub CLI! Tai tai: https://cli.github.com
  pause & exit /b
)

gh release create %TAG% --title "Release %TAG%" --notes "Release %TAG%"
if %ERRORLEVEL% neq 0 (
  echo [ERROR] Tao release that bai! Co the tag da ton tai.
  pause & exit /b
)

echo.
echo [SUCCESS] Release %TAG% da duoc tao thanh cong!
echo Link: 
gh release view %TAG% --json url -q .url

pause