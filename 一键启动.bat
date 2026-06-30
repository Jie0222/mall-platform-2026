@echo off
chcp 936 >nul
setlocal enabledelayedexpansion

title CRMEB �̳�ϵͳ - һ������

cd /d "%~dp0"

echo.
echo ============================================
echo   CRMEB �̳�ϵͳ - �������з���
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
    echo [����] Docker ��������ʧ�ܣ���������...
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
echo [����] MySQL ������ʱ����������״̬...

:mysql_ready

:: ==================== 3. ������˷��� ====================
echo.
echo [3/5] ������˷��� (�˿� 8080)...

if not exist "crmeb\crmeb-admin\target\CrmebAdmin.jar" (
    echo [��ʾ] δ�ҵ� CrmebAdmin.jar, ��ʼ�Զ�����...
    pushd "%~dp0crmeb"
    start "��˹���" cmd /k "mvnw.cmd package -DskipTests"
    popd
    echo [��ʾ] ��˹��������������ڹ�����ɺ��������д˽ű���
    pause
    exit /b 0
)

pushd "%~dp0crmeb"
start "CRMEB ��� (8080)" java -jar crmeb-admin\target\CrmebAdmin.jar
popd

echo �ȴ������������ (��� 60 ��)...
set /a count=0
:wait_backend
timeout /t 2 /nobreak >nul
curl -s -o nul -w "%%{http_code}" http://localhost:8080/api/admin/getLoginPic 2>nul | findstr "200" >nul
if %errorlevel% equ 0 (
    echo [OK] ��˷����Ѿ���
    goto :backend_ready
)
set /a count+=2
if %count% lss 60 goto :wait_backend
echo [����] ���������ʱ��������־...

:backend_ready

:: ==================== 4. ����������̨ǰ�� ====================
echo.
echo [4/5] ����������̨ǰ�� (�˿� 9527)...
pushd "%~dp0crmeb-admin-frontend"
start "������̨ǰ�� (9527)" npm.cmd run dev
popd

:: ==================== 5. �����̳�ǰ�� ====================
echo.
echo [5/5] �����̳�ǰ�� (�˿� 3000)...
pushd "%~dp0crmeb-mall-frontend"
start "�̳�ǰ�� (3000)" npm.cmd run dev
popd

:: ==================== ��� ====================
echo.
echo ============================================
echo   ���з����ѳɹ�����!
echo.
echo   ������̨:  http://localhost:9527
echo   �̳�ǰ��:  http://localhost:3000
echo   ��� API:  http://localhost:8080
echo   RAG �ĵ�:  http://localhost:5000/docs
echo.
echo   ����Ա�˺�: admin / 123456
echo   �����û�:   user  / 123456
echo ============================================
echo.
echo ע��: �״�������Ҫ����������ǰ�˿�����Ҫ�����Ӳ��ܷ��ʡ�
echo.
pause
