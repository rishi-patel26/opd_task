# OPD Mini Module - Backend Requirements Installer
# This script helps download and install Java, Maven, and MySQL

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "OPD Backend Requirements Installer" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check if running as Administrator
$isAdmin = ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $isAdmin) {
    Write-Host "WARNING: Not running as Administrator" -ForegroundColor Yellow
    Write-Host "Some installations may require admin privileges" -ForegroundColor Yellow
    Write-Host ""
}

# Function to check if a command exists
function Test-Command($command) {
    try {
        if (Get-Command $command -ErrorAction Stop) {
            return $true
        }
    } catch {
        return $false
    }
}

# Check Java
Write-Host "Checking Java..." -ForegroundColor Yellow
if (Test-Command "java") {
    $javaVersion = java -version 2>&1 | Select-String "version" | Select-Object -First 1
    Write-Host "[OK] Java is installed: $javaVersion" -ForegroundColor Green
} else {
    Write-Host "[MISSING] Java is NOT installed" -ForegroundColor Red
    Write-Host ""
    Write-Host "To install Java:" -ForegroundColor Cyan
    Write-Host "1. Visit: https://adoptium.net/" -ForegroundColor White
    Write-Host "2. Download: Eclipse Temurin JDK 17 or higher" -ForegroundColor White
    Write-Host "3. Run the installer" -ForegroundColor White
    Write-Host "4. Restart this script" -ForegroundColor White
    Write-Host ""
    
    $openBrowser = Read-Host "Open download page in browser? (Y/N)"
    if ($openBrowser -eq "Y" -or $openBrowser -eq "y") {
        Start-Process "https://adoptium.net/"
    }
}

Write-Host ""

# Check Maven
Write-Host "Checking Maven..." -ForegroundColor Yellow
if (Test-Command "mvn") {
    $mavenVersion = mvn -version | Select-String "Apache Maven" | Select-Object -First 1
    Write-Host "[OK] Maven is installed: $mavenVersion" -ForegroundColor Green
} else {
    Write-Host "[MISSING] Maven is NOT installed" -ForegroundColor Red
    Write-Host ""
    Write-Host "To install Maven:" -ForegroundColor Cyan
    Write-Host "1. Visit: https://maven.apache.org/download.cgi" -ForegroundColor White
    Write-Host "2. Download: Binary zip archive" -ForegroundColor White
    Write-Host "3. Extract to: C:\Program Files\Apache\maven" -ForegroundColor White
    Write-Host "4. Add to PATH: C:\Program Files\Apache\maven\bin" -ForegroundColor White
    Write-Host "5. Restart this script" -ForegroundColor White
    Write-Host ""
    
    $openBrowser = Read-Host "Open download page in browser? (Y/N)"
    if ($openBrowser -eq "Y" -or $openBrowser -eq "y") {
        Start-Process "https://maven.apache.org/download.cgi"
    }
}

Write-Host ""

# Check MySQL
Write-Host "Checking MySQL..." -ForegroundColor Yellow
if (Test-Command "mysql") {
    $mysqlVersion = mysql --version
    Write-Host "[OK] MySQL is installed: $mysqlVersion" -ForegroundColor Green
} else {
    Write-Host "[MISSING] MySQL is NOT installed" -ForegroundColor Red
    Write-Host ""
    Write-Host "To install MySQL:" -ForegroundColor Cyan
    Write-Host "1. Visit: https://dev.mysql.com/downloads/mysql/" -ForegroundColor White
    Write-Host "2. Download: MySQL Community Server" -ForegroundColor White
    Write-Host "3. Run the installer" -ForegroundColor White
    Write-Host "4. Set root password as 'root'" -ForegroundColor White
    Write-Host "5. Restart this script" -ForegroundColor White
    Write-Host ""
    
    $openBrowser = Read-Host "Open download page in browser? (Y/N)"
    if ($openBrowser -eq "Y" -or $openBrowser -eq "y") {
        Start-Process "https://dev.mysql.com/downloads/mysql/"
    }
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan

# Check if all requirements are met
$javaInstalled = Test-Command "java"
$mavenInstalled = Test-Command "mvn"
$mysqlInstalled = Test-Command "mysql"

if ($javaInstalled -and $mavenInstalled -and $mysqlInstalled) {
    Write-Host "All requirements are installed!" -ForegroundColor Green
    Write-Host ""
    Write-Host "Ready to download backend dependencies..." -ForegroundColor Cyan
    Write-Host ""
    
    $downloadDeps = Read-Host "Download backend dependencies now? (Y/N)"
    if ($downloadDeps -eq "Y" -or $downloadDeps -eq "y") {
        Write-Host ""
        Write-Host "Downloading Spring Boot dependencies..." -ForegroundColor Yellow
        Write-Host "This may take 5-10 minutes..." -ForegroundColor Yellow
        Write-Host ""
        
        Set-Location -Path "backend"
        & mvn clean install
        
        if ($LASTEXITCODE -eq 0) {
            Write-Host ""
            Write-Host "========================================" -ForegroundColor Green
            Write-Host "SUCCESS! Backend is ready!" -ForegroundColor Green
            Write-Host "========================================" -ForegroundColor Green
            Write-Host ""
            Write-Host "You can now run:" -ForegroundColor Cyan
            Write-Host "  start-backend.bat" -ForegroundColor White
            Write-Host "  start-frontend.bat" -ForegroundColor White
        } else {
            Write-Host ""
            Write-Host "Build failed. Check the error messages above." -ForegroundColor Red
        }
        
        Set-Location -Path ".."
    }
} else {
    Write-Host "Some requirements are missing." -ForegroundColor Yellow
    Write-Host "Please install the missing tools and run this script again." -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Quick Links:" -ForegroundColor Cyan
    Write-Host "  Java:  https://adoptium.net/" -ForegroundColor White
    Write-Host "  Maven: https://maven.apache.org/download.cgi" -ForegroundColor White
    Write-Host "  MySQL: https://dev.mysql.com/downloads/mysql/" -ForegroundColor White
}

Write-Host ""
Write-Host "Press any key to exit..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
