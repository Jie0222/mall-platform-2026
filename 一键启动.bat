@echo off
chcp 936 >nul
setlocal enabledelayedexpansion

title CRMEB �̳�ϵͳ - һ������

cd /d "%~dp0"

echo.
echo ============================================
echo   CRMEB �̳�ϵͳ - һ������
echo   ����˳��: Docker - ��� - ǰ��
echo ============================================
echo.

:: ==================== 1. ��� Docker Desktop ====================
echo [1/5] ��� Docker Desktop �Ƿ�����...
docker info >nul 2>&1
if %errorlevel% neq 0 (
    echo [����] Docker Desktop δ����! �������� Docker Desktop.
    echo.
    pause
    exit /b 1
)
echo [OK] Docker Desktop ������

:: ==================== 2. ���� Docker ���� ====================
echo.
echo [2/5] ���� Docker ���� (MySQL, Redis, RAG)...
docker-compose up -d 2>&1
if %errorlevel% neq 0 (
    echo [����] Docker ���������������쳣, ��������...
)

echo �ȴ� MySQL ���� (��� 60 ��)...
set /a count=0
:wait_mysql
timeout /t 3 /nobreak >nul
docker inspect crmeb-mysql --format="{{.State.Health.Status}}" 2>nul | findstr "healthy" >nul
if %errorlevel% equ 0 (
    echo [OK] MySQL �Ѿ���
    goto :mysql_ready
)
set /a count+=3
if %count% lss 60 goto :wait_mysql
echo [����] MySQL ������ʱ, �����������...

:mysql_ready

:: ==================== 3. ������� ====================
echo.
echo [3/5] ������˷��� (�˿� 8080)...

if not exist "crmeb\crmeb-admin\target\CrmebAdmin.jar" (
    echo [��Ϣ] δ�ҵ� CrmebAdmin.jar, ���ڱ�����...
    cd /d "%~dp0crmeb"
    start "������" cmd /c "mvnw.cmd package -DskipTests && echo �������, ����������һ�������ű� && pause"
    cd /d "%~dp0"
    echo [��Ϣ] �������ں�̨����, ��ɺ����������д˽ű�.
    pause
    exit /b 0
)

start "CRMEB ��� (8080)" cmd /c "cd /d %~dp0crmeb && java -jar crmeb-admin\target\CrmebAdmin.jar"

echo �ȴ�������� (��� 60 ��)...
set /a count=0
:wait_backend
timeout /t 2 /nobreak >nul
curl -s -o nul -w "%%{http_code}" http://localhost:8080/api/admin/getLoginPic 2>nul | findstr "200" >nul
if %errorlevel% equ 0 (
    echo [OK] ����Ѿ���
    goto :backend_ready
)
set /a count+=2
if %count% lss 60 goto :wait_backend
echo [����] ���������ʱ, ��������ǰ��...

:backend_ready

:: ==================== 4. ����������̨ǰ�� ====================
echo.
echo [4/5] ����������̨ǰ�� (�˿� 9527)...
start "������̨ǰ�� (9527)" cmd /c "cd /d %~dp0crmeb-admin-frontend && npm.cmd run dev"

:: ==================== 5. �����̳�ǰ�� ====================
echo.
echo [5/5] �����̳�ǰ�� (�˿� 3000)...
start "�̳�ǰ�� (3000)" cmd /c "cd /d %~dp0crmeb-mall-frontend && npm.cmd run dev"

:: ==================== ��� ====================
echo.
echo ============================================
echo   ȫ������������!
echo.
echo   ������̨:  http://localhost:9527
echo   �̳�ǰ��:  http://localhost:3000
echo   ��� API:  http://localhost:8080
echo   RAG �ͷ�:  http://localhost:5000/docs
echo.
echo   ������̨�˺�: admin / 123456
echo   �̳��û��˺�: user  / 123456
echo ============================================
echo.
echo ��ʾ: �������ڶ�������������, �رմ��ڼ���ֹͣ��Ӧ����.
echo.
pause