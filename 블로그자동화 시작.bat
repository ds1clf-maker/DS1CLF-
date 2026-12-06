@echo off
chcp 65001 >nul
title naver-blog-automation server
cd /d C:\Users\user\Projects\naver-blog-automation

echo [1/3] 이전에 켜져 있던 서버(4123 포트)를 정리합니다...
for /f "tokens=5" %%p in ('netstat -ano ^| findstr ":4123" ^| findstr "LISTENING"') do taskkill /PID %%p /F >nul 2>&1

echo [2/3] Claude 로그인 상태를 확인합니다...
call claude -p "OK" >nul 2>&1
if errorlevel 1 (
  echo.
  echo  [경고] Claude 로그인에 문제가 있습니다. 글감 생성이 실패할 수 있습니다.
  echo         실행방법.txt 의 [3] 장기 토큰 다시 만들기를 확인하세요.
  echo.
)

echo [3/3] 서버를 켭니다. 이 창을 닫으면 서버도 꺼집니다.
start "" cmd /c "timeout /t 4 >nul & start http://localhost:4123"
node server/index.js

echo.
echo 서버가 종료되었습니다.
pause
