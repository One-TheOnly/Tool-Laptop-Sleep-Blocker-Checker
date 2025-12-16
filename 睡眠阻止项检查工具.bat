@echo off
title SleepBlockCheck (Laptop Sleep Blocker Checker)
chcp 65001 >nul 2>&1  :: UTF-8编码，同时兼容中英文显示

:: 自动请求管理员权限（Admin rights auto-request）
fltmc >nul 2>&1 || (
    echo ==============================================
    echo 正在请求管理员权限... / Requesting admin rights...
    echo ==============================================
    powershell -Command "Start-Process '%~f0' -Verb RunAs" >nul 2>&1
    exit /b
)

:CHECK_PAGE
cls
echo.
echo ==============================================
echo 笔记本睡眠阻止项检查工具 / Laptop Sleep Blocker Checker
echo ==============================================
echo 功能：查询阻止系统睡眠的程序/服务 / Function: Check programs/services blocking sleep
echo 常见干扰项：热点、下载工具、远程控制等 / Common blockers: Hotspot, downloaders, remote tools, etc.
echo ==============================================
echo.
echo 正在查询，请稍候... / Querying, please wait...
echo.
echo ----------------------------------------------
powercfg /requests
echo ----------------------------------------------
echo.
echo ?? 解读 / Interpretation:
echo - DISPLAY/SYSTEM/AWAYMODE 下有内容即为干扰项 / Items under these sections are sleep blockers
echo - 示例 / Example: "icssvc" = 移动热点服务 / Windows Hotspot Service
echo.

:: 操作选项 / Operation Options
set /p CHOICE= 1=重新检查 / Recheck  2=退出 / Exit  输入数字回车 / Enter number:
if "%CHOICE%"=="1" goto CHECK_PAGE
if "%CHOICE%"=="2" goto EXIT_TOOL

:: 输入错误处理 / Invalid input handling
echo.
echo ? 输入错误！请输入1或2 / Invalid input! Enter 1 or 2
pause >nul
goto CHECK_PAGE

:EXIT_TOOL
cls
echo.
echo ==============================================
echo 检查完成，感谢使用！ / Check completed, thank you!
echo ==============================================
echo.
pause >nul
exit /b