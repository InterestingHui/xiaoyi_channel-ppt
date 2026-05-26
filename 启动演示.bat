@echo off
title XY Channel 小艺频道插件 - 团队赋能演示
echo.
echo  ============================================
echo   XY Channel 小艺频道插件 - 团队赋能演示
echo  ============================================
echo.
echo  正在启动演示...
echo.

:: Use mshta to start default browser with local file
start "" "%~dp0xy-channel-presentation-standalone.html"

echo  已在浏览器中打开。关闭此窗口不影响演示。
timeout /t 5 /nobreak >nul
