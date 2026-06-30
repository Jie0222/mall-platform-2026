@echo off
chcp 65001 >nul
echo ========================================
echo   CRMEB ������� (Spring Boot)
echo ========================================
echo.

cd /d "%~dp0"

echo [1/2] ������Ŀ...
call .\mvnw.cmd package -DskipTests -q
if %errorlevel% neq 0 (
    echo ����ʧ�ܣ����������Ϣ
    pause
    exit /b 1
)
echo ������ɣ�

echo [2/2] ������� (�˿� 8080)...
java -jar "crmeb-admin\target\CrmebAdmin.jar"
pause