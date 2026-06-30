@echo off
chcp 936 >nul
title CRMEB �̳�ϵͳ - һ��ֹͣ
echo.
echo ============================================
echo   CRMEB �̳�ϵͳ - ֹͣ���з���
echo ============================================
echo.
echo [1/3] ֹͣ��˷��� (�˿� 8080)...
for /f "tokens=5" %%a in ('netstat -ano ^| findstr ":8080" ^| findstr "LISTENING"') do taskkill /pid %%a /f >nul 2>&1
echo [2/3] ֹͣ������̨ǰ�� (�˿� 9527)...
for /f "tokens=5" %%a in ('netstat -ano ^| findstr ":9527" ^| findstr "LISTENING"') do taskkill /pid %%a /f >nul 2>&1
echo [3/3] ֹͣ�̳�ǰ�� (�˿� 3000)...
for /f "tokens=5" %%a in ('netstat -ano ^| findstr ":3000" ^| findstr "LISTENING"') do taskkill /pid %%a /f >nul 2>&1
echo.
echo ���з�����ֹͣ.
echo.
pause