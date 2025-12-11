# Steve's Air-Cooled VW Site - Windows PowerShell Setup
# Run this script in PowerShell

Write-Host "===============================================" -ForegroundColor Cyan
Write-Host "Steve's Air-Cooled VW Site - Windows Setup" -ForegroundColor Cyan
Write-Host "===============================================" -ForegroundColor Cyan
Write-Host ""

# Check if Node.js is installed
try {
    $nodeVersion = node --version
    Write-Host "✅ Node.js found! Version: $nodeVersion" -ForegroundColor Green
} catch {
    Write-Host "❌ Node.js is not installed!" -ForegroundColor Red
    Write-Host "Please download and install Node.js from: https://nodejs.org" -ForegroundColor Yellow
    Write-Host "Choose the LTS version (18.x or later)." -ForegroundColor Yellow
    Read-Host "Press Enter to exit"
    exit 1
}

# Check if npm is installed
try {
    $npmVersion = npm --version
    Write-Host "✅ npm found! Version: $npmVersion" -ForegroundColor Green
} catch {
    Write-Host "❌ npm is not installed!" -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host ""

# Install dependencies
Write-Host "Installing project dependencies..." -ForegroundColor Yellow
try {
    npm install
    Write-Host "✅ Dependencies installed successfully!" -ForegroundColor Green
} catch {
    Write-Host "❌ Failed to install dependencies!" -ForegroundColor Red
    Write-Host "Please check your internet connection and try again." -ForegroundColor Yellow
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host ""

# Build the project
Write-Host "Building project for production..." -ForegroundColor Yellow
try {
    npm run build
    Write-Host "✅ Build completed successfully!" -ForegroundColor Green
} catch {
    Write-Host "❌ Build failed!" -ForegroundColor Red
    Write-Host "Please check for errors above." -ForegroundColor Yellow
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host ""

# Ask if user wants to start dev server
$startDev = Read-Host "Would you like to start the development server? (y/n)"
if ($startDev -eq "y" -or $startDev -eq "Y") {
    Write-Host ""
    Write-Host "Starting development server..." -ForegroundColor Yellow
    Write-Host "Your site will be available at: http://localhost:5173" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "Press Ctrl+C to stop the server when done." -ForegroundColor Gray
    Write-Host ""
    npm run dev
} else {
    Write-Host ""
    Write-Host "Setup complete! You can now:" -ForegroundColor Green
    Write-Host ""
    Write-Host "1. Start development server: npm run dev" -ForegroundColor White
    Write-Host "2. Build for production: npm run build" -ForegroundColor White
    Write-Host "3. Preview production build: npm run preview" -ForegroundColor White
    Write-Host ""
    Write-Host "Next steps:" -ForegroundColor Cyan
    Write-Host "1. Edit files in the 'src' folder" -ForegroundColor White
    Write-Host "2. Set up GitHub repository" -ForegroundColor White
    Write-Host "3. Deploy to Netlify or Vercel" -ForegroundColor White
    Write-Host ""
    Write-Host "Read WINDOWS_SETUP.md for detailed instructions." -ForegroundColor Gray
    Read-Host "Press Enter to exit"
}
