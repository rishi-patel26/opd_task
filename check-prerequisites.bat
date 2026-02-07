@echo off
echo ========================================
echo OPD Mini Module - Prerequisites Check
echo ========================================
echo.

echo Checking Java...
java -version 2>nul
if %errorlevel% equ 0 (
    echo [OK] Java is installed
) else (
    echo [MISSING] Java is NOT installed
    echo Download from: https://adoptium.net/
)
echo.

echo Checking Maven...
mvn -version 2>nul
if %errorlevel% equ 0 (
    echo [OK] Maven is installed
) else (
    echo [MISSING] Maven is NOT installed
    echo Download from: https://maven.apache.org/download.cgi
)
echo.

echo Checking MySQL...
mysql --version 2>nul
if %errorlevel% equ 0 (
    echo [OK] MySQL is installed
) else (
    echo [MISSING] MySQL is NOT installed
    echo Download from: https://dev.mysql.com/downloads/mysql/
)
echo.

echo Checking Node.js...
node --version 2>nul
if %errorlevel% equ 0 (
    echo [OK] Node.js is installed
) else (
    echo [MISSING] Node.js is NOT installed
)
echo.

echo Checking npm...
npm --version 2>nul
if %errorlevel% equ 0 (
    echo [OK] npm is installed
) else (
    echo [MISSING] npm is NOT installed
)
echo.

echo Checking Angular CLI...
ng version 2>nul
if %errorlevel% equ 0 (
    echo [OK] Angular CLI is installed
) else (
    echo [MISSING] Angular CLI is NOT installed
    echo Install with: npm install -g @angular/cli
)
echo.

echo Checking Frontend Dependencies...
if exist "frontend\node_modules" (
    echo [OK] Frontend dependencies are installed
) else (
    echo [MISSING] Frontend dependencies NOT installed
    echo Run: cd frontend ^&^& npm install
)
echo.

echo Checking Backend Dependencies...
if exist "backend\target" (
    echo [OK] Backend is built
) else (
    echo [MISSING] Backend NOT built yet
    echo Run: cd backend ^&^& mvn clean install
)
echo.

echo ========================================
echo Check complete!
echo See INSTALLATION-GUIDE.md for help
echo ========================================
pause
