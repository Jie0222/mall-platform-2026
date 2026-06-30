@echo off
chcp 65001 >nul
echo ========================================
echo   CRMEB ��˿������� (��������)
echo ========================================
echo.

cd /d "%~dp0"

if not exist "crmeb-admin\target\CrmebAdmin.jar" (
    echo [����] δ�ҵ� CrmebAdmin.jar���������� start-backend.bat ����
    pause
    exit /b 1
)

echo ������� (�˿� 8080)...
java -jar "crmeb-admin\target\CrmebAdmin.jar"
pause