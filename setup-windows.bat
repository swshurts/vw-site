@echo off
echo ===============================================
echo Steve's Air-Cooled VW Site - Windows Setup
echo ===============================================
echo.

REM Check if Node.js is installed
node --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Node.js is not installed!
    echo Please download and install Node.js from: https://nodejs.org
    echo Choose the LTS version.
    pause
    exit /b 1
)

echo ✅ Node.js found!
for /f "tokens=*" %%i in ('node --version') do echo Version: %%i
echo.

REM Check if npm is installed
npm --version >nul 2>&1
if errorlevel 1 (
    echo ❌ npm is not installed!
    pause
    exit /b 1
)

echo ✅ npm found!
for /f "tokens=*" %%i in ('npm --version') do echo Version: %%i
echo.

REM Install dependencies
echo Installing project dependencies...
npm install

if errorlevel 1 (
    echo.
    echo ❌ Failed to install dependencies!
    echo Please check your internet connection and try again.
    pause
    exit /b 1
)

echo.
echo ✅ Dependencies installed successfully!
echo.

REM Build the project
echo Building project for production...
npm run build

if errorlevel 1 (
    echo.
    echo ❌ Build failed!
    echo Please check for errors above.
    pause
    exit /b 1
)

echo.
echo ✅ Build completed successfully!
echo.

REM Ask if user wants to start dev server
echo Would you like to start the development server? (y/n)
set /p start_dev=

if /i "%start_dev%"=="y" (
    echo.
    echo Starting development server...
    echo Your site will be available at: http://localhost:5173
    echo.
    echo Press Ctrl+C to stop the server when done.
    echo.
    npm run dev
) else (
    echo.
    echo Setup complete! You can now:
    echo.
    echo 1. Start development server: npm run dev
    echo 2. Build for production: npm run build
    echo 3. Preview production build: npm run preview
    echo.
    echo Next steps:
    echo 1. Edit files in the 'src' folder
    echo 2. Set up GitHub repository
    echo 3. Deploy to Netlify or Vercel
    echo.
    echo Read WINDOWS_SETUP.md for detailed instructions.
    pause
)
