@echo off
chcp 936 >nul
title CRMEB �̳�ϵͳ - һ��ֹͣ

echo.
echo ============================================
echo   CRMEB �̳�ϵͳ - ֹͣ���з���
echo ============================================
echo.

:: ֹͣ Docker ����
echo [1/3] ֹͣ Docker ����...
docker-compose stop 2>nul
if %errorlevel% equ 0 (echo [OK] Docker ������ֹͣ) else (echo [����] �� Docker ������ Docker δ����)

:: ֹͣ��� (�˿� 8080)
echo [2/3] ֹͣ��˷���...
for /f "tokens=5" %%a in ('netstat -ano ^| findstr ":8080" ^| findstr "LISTENING"') do (
    taskkill /pid %%a /f >nul 2>&1
    echo [OK] ��˽��� (PID %%a) ��ֹͣ
)

:: ֹͣǰ�� (�˿� 9527, 3000)
echo [3/3] ֹͣǰ�˷���...
for /f "tokens=5" %%a in ('netstat -ano ^| findstr ":9527" ^| findstr "LISTENING"') do (
    taskkill /pid %%a /f >nul 2>&1
    echo [OK] ������̨ǰ�� (PID %%a) ��ֹͣ
)
for /f "tokens=5" %%a in ('netstat -ano ^| findstr ":3000" ^| findstr "LISTENING"') do (
    taskkill /pid %%a /f >nul 2>&1
    echo [OK] �̳�ǰ�� (PID %%a) ��ֹͣ
)

echo.
echo ���з�����ֹͣ.
echo.
pause