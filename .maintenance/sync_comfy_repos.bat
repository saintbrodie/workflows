@echo off
setlocal EnableExtensions DisableDelayedExpansion

rem COMFYUI MULTIVERSE SYNC
rem Save this BAT in ComfyUI\user\default, or pass that folder as argument 1.
rem Example: sync_comfy_repos.bat "G:\AI\StabilityMatrix\Packages\ComfyUI\user\default"
rem No admin privileges, junctions, or extra files required. Git must be on PATH.
rem Save as UTF-8 WITHOUT BOM so the artwork renders with code page 65001.
chcp 65001 >nul

rem Blue artwork + technicolor console. COLOR uses native CMD colors (no ANSI needed).
title LOGAN NODES ^| COMFYUI MULTIVERSE SYNC
color 09
echo(
echo(▄▄▌         ▄▄ •  ▄▄▄·  ▐ ▄  
echo(██•  ▪     ▐█ ▀ ▪▐█ ▀█ •█▌▐█ 
echo(██▪   ▄█▀▄ ▄█ ▀█▄▄█▀▀█ ▐█▐▐▌ 
echo(▐█▌▐▌▐█▌.▐▌▐█▄▪▐█▐█ ▪▐▌██▐█▌ 
echo(.▀▀▀  ▀█▄▀▪·▀▀▀▀  ▀  ▀ ▀▀ █▪ 
echo( ▐ ▄       ·▄▄▄▄  ▄▄▄ ..▄▄ · 
echo(•█▌▐█▪     ██▪ ██ ▀▄.▀·▐█ ▀. 
echo(▐█▐▐▌ ▄█▀▄ ▐█· ▐█▌▐▀▀▪▄▄▀▀▀█▄
echo(██▐█▌▐█▌.▐▌██. ██ ▐█▄▄▌▐█▄▪▐█
echo(▀▀ █▪ ▀█▄▀▪▀▀▀▀▀•  ▀▀▀  ▀▀▀▀ 
echo(
color 0D
echo(   ========================================================
echo(            C O M F Y U I   M U L T I V E R S E
color 0B
echo(                 THE NODES MUST FLOW
color 0E
echo(             TWO REPOS. ZERO PORTAL JUNCTIONS.
color 0D
echo(   ========================================================
color 07
echo(

set "TARGET=%~dp0"
if not "%~1"=="" set "TARGET=%~1"

if not exist "%TARGET%\" (
    color 0C
    echo(  [ERROR] That ComfyUI universe does not exist:
    echo(          "%TARGET%"
    goto :Fatal
)

where git >nul 2>&1
if errorlevel 1 (
    color 0C
    echo(  [ERROR] Git isn't on PATH. Install Git for Windows first.
    goto :Fatal
)

pushd "%TARGET%" >nul 2>&1
if errorlevel 1 (
    color 0C
    echo(  [ERROR] Could not access the target folder:
    echo(          "%TARGET%"
    goto :Fatal
)

color 0B
echo(  [BASE CAMP] "%CD%"
color 07
echo(  Scanning the multiverse for master nodes...
echo(

set "FAILED=0"
set "WF_STATUS=OK"
set "SG_STATUS=OK"

call :SyncRepo "workflows" "https://github.com/saintbrodie/workflows.git"
if errorlevel 1 (
    set "FAILED=1"
    set "WF_STATUS=FAILED"
)

call :SyncRepo "subgraphs" "https://github.com/saintbrodie/subgraphs.git"
if errorlevel 1 (
    set "FAILED=1"
    set "SG_STATUS=FAILED"
)

popd

echo(
color 0D
echo(  ========================================================
color 0F
echo(                        SYNC REPORT
color 0D
echo(  ========================================================
color 0B
echo(  Workflows: %WF_STATUS%
echo(  Subgraphs: %SG_STATUS%
color 07
echo(  Settings and other folders left untouched.

if "%FAILED%"=="0" (
    color 0A
    echo(
    echo(  [ALL CLEAR] All nodes are aligned across the multiverse.
    echo(  [READY] Queue something beautiful.
) else (
    color 0E
    echo(
    echo(  [CAUTION] At least one realm could not be synchronized.
    echo(  [SAFE] Existing files and local changes were protected.
    echo(  Review the errors above before trying again.
)

goto :HoldOpen

:Fatal
set "FAILED=1"
echo(
color 0E
echo(  No folders were changed by this run.
goto :HoldOpen

:HoldOpen
echo(
color 0D
echo(  ========================================================
color 0B
echo(  PORTAL STABLE. Window stays open until you press a key.
color 0D
echo(  ========================================================
color 07
echo(
<nul set /p "=  Press any key to close the portal . . . "
pause >nul
color 07
exit /b %FAILED%

:SyncRepo
set "REPO_NAME=%~1"
set "REPO_URL=%~2"
set "BACKUP="
set "DIRTY="
color 0D
echo(
echo(  --------------------------------------------------------
color 0F
echo(  [MODULE] %REPO_NAME%
color 07

rem A Git working directory has a .git directory or .git file.
if exist "%REPO_NAME%\.git" goto :UpdateRepo

rem Never overwrite an ordinary file with the destination directory name.
if exist "%REPO_NAME%" if not exist "%REPO_NAME%\" (
    color 0C
    echo(  [BLOCKED] "%REPO_NAME%" is a file, not a directory.
    echo(  Leaving it untouched.
    exit /b 1
)
goto :InstallRepo

:UpdateRepo
set "ORIGIN="
for /f "delims=" %%A in ('git -C "%REPO_NAME%" remote get-url origin 2^>nul') do set "ORIGIN=%%A"

rem Pull only from the expected repository, not an arbitrary existing Git clone.
if /I "%ORIGIN%"=="%REPO_URL%" goto :CheckRepoBranch
if /I "%ORIGIN%"=="https://github.com/saintbrodie/%REPO_NAME%" goto :CheckRepoBranch
if /I "%ORIGIN%"=="git@github.com:saintbrodie/%REPO_NAME%.git" goto :CheckRepoBranch

color 0C
echo(  [BLOCKED] This Git checkout has an unexpected origin.
echo(  Found: "%ORIGIN%"
echo(  Resolve it manually. Your files are untouched.
exit /b 1

:CheckRepoBranch
set "CURRENT_BRANCH="
for /f "delims=" %%B in ('git -C "%REPO_NAME%" branch --show-current 2^>nul') do set "CURRENT_BRANCH=%%B"
if /I not "%CURRENT_BRANCH%"=="main" (
    color 0C
    echo(  [BLOCKED] "%REPO_NAME%" is not on branch main.
    echo(  Leaving your checkout untouched.
    exit /b 1
)

git -C "%REPO_NAME%" status --porcelain >nul 2>&1
if errorlevel 1 (
    color 0C
    echo(  [ERROR] Could not check Git status in "%REPO_NAME%".
    exit /b 1
)
set "DIRTY="
for /f "delims=" %%S in ('git -C "%REPO_NAME%" status --porcelain 2^>nul') do set "DIRTY=1"
if defined DIRTY (
    color 0E
    echo(  [DIRTY TREE] New or edited files detected in "%REPO_NAME%".
    echo(  The Git goblins are NOT allowed to eat your local changes.
    echo(  Commit, stash, or resolve them before syncing.
    exit /b 1
)

color 0B
echo(  [HYPERSYNC] Existing checkout found. Pulling latest from main...
color 07
git -C "%REPO_NAME%" pull --ff-only origin main
if errorlevel 1 (
    color 0C
    echo(  [ERROR] Fast-forward pull failed for "%REPO_NAME%".
    echo(  No local edits were deliberately overwritten.
    exit /b 1
)
color 0A
echo(  [UP TO DATE] "%REPO_NAME%" synced. Sweet, sweet JSON.
exit /b 0

:InstallRepo
rem Clone into a staging folder FIRST; a failed download never moves local files.
:ChooseStaging
set "STAGING=.%REPO_NAME%_installing_%RANDOM%_%RANDOM%"
if exist "%STAGING%" goto :ChooseStaging

color 0B
echo(  [SUMMON] Downloading master "%REPO_NAME%" from GitHub...
color 07
git clone --branch main --single-branch "%REPO_URL%" "%STAGING%"
if errorlevel 1 (
    color 0C
    echo(  [ERROR] Git clone failed. Existing folder is untouched.
    if exist "%STAGING%\" rmdir /s /q "%STAGING%"
    exit /b 1
)

if not exist "%REPO_NAME%\" goto :ActivateRepo

rem Back up every existing non-Git directory without replacing prior backups.
set /a BACKUP_NO=1
:ChooseBackup
set "BACKUP=%REPO_NAME%_backup_%BACKUP_NO%"
if exist "%BACKUP%" (
    set /a BACKUP_NO+=1
    goto :ChooseBackup
)
color 0E
echo(  [TIME CAPSULE] Backing up local folder to "%BACKUP%"...
ren "%REPO_NAME%" "%BACKUP%"
if errorlevel 1 (
    color 0C
    echo(  [ERROR] Backup rename failed. Original folder left in place.
    rmdir /s /q "%STAGING%"
    exit /b 1
)

:ActivateRepo
ren "%STAGING%" "%REPO_NAME%"
if errorlevel 1 (
    color 0C
    echo(  [ERROR] Could not activate the freshly downloaded repo.
    if defined BACKUP if not exist "%REPO_NAME%\" ren "%BACKUP%" "%REPO_NAME%"
    echo(  Staged downloads may remain in "%STAGING%".
    exit /b 1
)
color 0A
echo(  [INSTALLED] "%REPO_NAME%" is now online. The nodes rejoice!
if defined BACKUP (
    color 0E
    echo(  [BACKUP SAVED] Original files preserved in "%BACKUP%".
)
exit /b 0
