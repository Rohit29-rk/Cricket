@echo off
REM Quick deployment script for Vercel
echo.
echo ========================================
echo  Cricket App - Deploy to Vercel
echo ========================================
echo.

REM Check if vercel CLI is installed
vercel --version >nul 2>&1
if errorlevel 1 (
    echo Installing Vercel CLI...
    npm install -g vercel
)

echo.
echo Building the project...
call npm run build

if errorlevel 1 (
    echo Build failed! Please fix errors and try again.
    pause
    exit /b 1
)

echo.
echo ✅ Build successful!
echo.
echo Starting deployment to Vercel...
echo.
call vercel --prod

echo.
echo ========================================
echo ✅ Deployment complete!
echo ========================================
echo.
pause
