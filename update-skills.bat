@echo off
setlocal EnableExtensions
title Update Skills from MySkills

:: ============================================
:: One-click update for local skill repos (path is based on %USERPROFILE%):
::   - %USERPROFILE%\.config\opencode\skills <- branch master
::   - %USERPROFILE%\.claude\skills          <- branch master
::   - %USERPROFILE%\.codex\skills           <- branch master
::   - %USERPROFILE%\.gemini\config\skills   <- branch master (Antigravity global skills)
:: Any target whose directory does not exist on this computer is skipped.
:: Source: https://github.com/AAshiro88/MySkills
:: Uses fast-forward only; local changes are never overwritten.
:: ============================================

set "REPO_URL=https://github.com/AAshiro88/MySkills.git"
set "FAILED=0"
set "SKIPPED=0"
set "GIT_TERMINAL_PROMPT=0"

where git >nul 2>&1
if errorlevel 1 (
    echo [ERROR] git was not found in PATH.
    set "FAILED=1"
    goto :finish
)

call :update_repo "opencode" "%USERPROFILE%\.config\opencode\skills" "master"
call :update_repo "claude" "%USERPROFILE%\.claude\skills" "master"
call :update_repo "codex" "%USERPROFILE%\.codex\skills" "master"
call :update_repo "antigravity" "%USERPROFILE%\.gemini\config\skills" "master"

:finish
echo.
if "%FAILED%"=="0" (
    echo ============================================
    if "%SKIPPED%"=="1" (
        echo   All detected repositories are up to date.
        echo   Some targets were skipped because they were not found.
    ) else (
        echo   All repositories are up to date.
    )
    echo ============================================
) else (
    echo ============================================
    echo   Some repositories failed to update.
    echo   Check the messages above.
    echo ============================================
)
if /i not "%~1"=="--no-pause" pause
exit /b %FAILED%

:update_repo
set "LABEL=%~1"
set "REPO=%~2"
set "BRANCH=%~3"

echo.
echo ============================================
echo [%LABEL%] %REPO%
echo   branch: %BRANCH%
echo ============================================

if not exist "%REPO%" (
    echo [SKIP] Directory not found on this computer. Skipping.
    set "SKIPPED=1"
    exit /b 0
)

if not exist "%REPO%\.git" (
    echo [ERROR] Not a git repository: %REPO%
    set "FAILED=1"
    exit /b 1
)

git -C "%REPO%" remote get-url origin >nul 2>&1
if errorlevel 1 (
    git -C "%REPO%" remote add origin "%REPO_URL%"
) else (
    git -C "%REPO%" remote set-url origin "%REPO_URL%"
)
if errorlevel 1 (
    echo [ERROR] Failed to set origin to %REPO_URL%
    set "FAILED=1"
    exit /b 1
)

git -C "%REPO%" fetch origin
if errorlevel 1 (
    echo [ERROR] Failed to fetch from %REPO_URL%
    set "FAILED=1"
    exit /b 1
)

set "CURRENT="
for /f "delims=" %%B in ('git -C "%REPO%" rev-parse --abbrev-ref HEAD 2^>nul') do set "CURRENT=%%B"
if /i not "%CURRENT%"=="%BRANCH%" (
    git -C "%REPO%" checkout "%BRANCH%"
    if errorlevel 1 (
        echo [ERROR] Failed to checkout branch %BRANCH%. Local changes may conflict.
        set "FAILED=1"
        exit /b 1
    )
)

set "BEFORE="
for /f "delims=" %%H in ('git -C "%REPO%" rev-parse --short HEAD 2^>nul') do set "BEFORE=%%H"

git -C "%REPO%" merge --ff-only "origin/%BRANCH%"
if errorlevel 1 (
    echo [ERROR] Cannot fast-forward %BRANCH%. Local commits or changes may conflict.
    echo         Resolve them manually, then run this script again.
    set "FAILED=1"
    exit /b 1
)

git -C "%REPO%" branch --set-upstream-to="origin/%BRANCH%" "%BRANCH%" >nul 2>&1

set "AFTER="
for /f "delims=" %%H in ('git -C "%REPO%" rev-parse --short HEAD 2^>nul') do set "AFTER=%%H"

if "%BEFORE%"=="%AFTER%" (
    echo [OK] Already up to date ^(%AFTER%^)
) else (
    echo [OK] Updated %BEFORE% -^> %AFTER%
)
exit /b 0
