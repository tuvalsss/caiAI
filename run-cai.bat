@echo off
chcp 65001 >nul
title CAI - Cybersecurity AI

echo.
echo  ╔══════════════════════════════════════════════════════╗
echo  ║            Cybersecurity AI  (CAI)                   ║
echo  ║                                                      ║
echo  ║  בחר מודל להפעלה:                                    ║
echo  ║                                                      ║
echo  ║  [1]  claude-opus-4-7        (Anthropic - חזק)       ║
echo  ║  [2]  claude-sonnet-4-6      (Anthropic - מהיר)      ║
echo  ║  [3]  qwen2.5:7b-instruct    (Ollama - מקומי, חינם)  ║
echo  ║  [4]  phi3:mini              (Ollama - מקומי, קל)    ║
echo  ║                                                      ║
echo  ╚══════════════════════════════════════════════════════╝
echo.
set /p CHOICE="  > "

if "%CHOICE%"=="1" (
    set CAI_MODEL=claude-opus-4-7
    set SELECTED=claude-opus-4-7  [Anthropic]
)
if "%CHOICE%"=="2" (
    set CAI_MODEL=claude-sonnet-4-6
    set SELECTED=claude-sonnet-4-6  [Anthropic]
)
if "%CHOICE%"=="3" (
    set CAI_MODEL=ollama/qwen2.5:7b-instruct
    set SELECTED=qwen2.5:7b-instruct  [Ollama מקומי]
)
if "%CHOICE%"=="4" (
    set CAI_MODEL=ollama/phi3:mini
    set SELECTED=phi3:mini  [Ollama מקומי]
)
if "%CHOICE%"=="" (
    set CAI_MODEL=claude-opus-4-7
    set SELECTED=claude-opus-4-7  [ברירת מחדל]
)

echo.
echo  מפעיל CAI עם: %SELECTED%
echo  ───────────────────────────────────────────────────────
echo  טיפים מהירים:
echo    /agent list          - רשימת כל הסוכנים
echo    /agent redteam_agent - סוכן ריד-טים
echo    /model ^<שם^>          - החלף מודל תוך כדי
echo    /cost                - כמה עלה עד כה
echo    /save session.json   - שמור שיחה
echo    Ctrl+C               - עצור פעולה
echo    Ctrl+D               - יציאה
echo  ───────────────────────────────────────────────────────
echo.

cd /d "%~dp0"
cai
pause
