# Windows Setup Guide for Steve's Air-Cooled VW Site

## 🪟 Windows Development Environment

### 1. Install Required Software

**Node.js (Required)**
1. Download from https://nodejs.org
2. Choose "LTS" version (18.x or later)
3. Run installer, follow prompts
4. Verify installation: `node --version`

**Git (Required)**
1. Download from https://git-scm.com/download/windows
2. Run installer (use default settings)
3. Verify installation: `git --version`

**VS Code (Recommended Editor)**
1. Download from https://code.visualstudio.com
2. Install with default settings
3. Add helpful extensions:
   - ES7+ React/Redux/React-Native snippets
   - TypeScript Importer
   - Auto Rename Tag
   - Prettier - Code formatter
   - GitLens

### 2. Initialize Project

**Open PowerShell (Windows Terminal)**
```powershell
# Navigate to where you want the project
cd C:\Users\YourUsername\Documents

# Clone or extract the project
# If you have the vw-site folder, copy it here

# Navigate to project
cd vw-site

# Install dependencies
npm install
# or if you prefer pnpm: npm install -g pnpm && pnpm install
```

### 3. Development Commands (Windows)

```powershell
# Start development server
npm run dev
# Opens at http://localhost:5173

# Build for production
npm run build

# Preview production build
npm run preview

# Run linter
npm run lint
```

## 🐙 GitHub Setup (Windows)

### Option 1: GitHub Desktop (Easiest)

1. **Download GitHub Desktop**
   - Go to https://desktop.github.com
   - Download and install
   - Sign in with GitHub account

2. **Create Repository**
   - Click "Create a New Repository on your Hard Drive"
   - Name: "steves-aircooled-vw-site"
   - Local Path: C:\Users\YourUsername\Documents\vw-site
   - ✅ Check "Initialize this repository"
   - Click "Create Repository"

3. **Upload Existing Code**
   - Copy all files from vw-site to the new repo folder
   - GitHub Desktop will detect changes
   - Add commit message: "Initial commit: Steve's Air-Cooled VW website"
   - Click "Commit to main"
   - Click "Publish repository" to upload to GitHub

### Option 2: Command Line

```powershell
# Initialize repository
git init

# Add all files
git add .

# Create initial commit
git commit -m "Initial commit: Steve's Air-Cooled VW website"

# Create repository on GitHub first (via web), then:
git remote add origin https://github.com/yourusername/steves-aircooled-vw-site.git

# Set main branch and push
git branch -M main
git push -u origin main
```

## 🚀 Deployment Options (Windows)

### 1. Netlify (Recommended)

**Method A: GitHub Integration**
1. Push code to GitHub
2. Go to https://netlify.com
3. Click "New site from Git"
4. Choose GitHub, select your repo
5. Build settings:
   - Build command: `npm run build`
   - Publish directory: `dist`
6. Click "Deploy site"

**Method B: Drag & Drop**
1. Build project: `npm run build`
2. Go to https://app.netlify.com/drop
3. Drag `dist` folder to browser
4. Site deploys automatically

### 2. Vercel

1. Push code to GitHub
2. Go to https://vercel.com
3. Click "New Project"
4. Import from GitHub
5. Framework preset: Vite
6. Click "Deploy"

### 3. Traditional Windows Web Hosting

```powershell
# Build the project
npm run build

# Upload the dist/ folder to your web host
# Use FileZilla, WinSCP, or host's file manager
```

## ✏️ Easy Editing Workflow

### 1. Edit Content

**Quick Text Changes:**
1. Open VS Code
2. Open `vw-site` folder
3. Edit files in `src/pages/` or `src/components/`
4. Save files
5. Test locally: `npm run dev`

**Common Edits:**
- **Site Title**: Edit `index.html` line 6
- **Navigation**: Edit `src/components/Navigation.tsx`
- **Homepage**: Edit `src/pages/HomePage.tsx`
- **About Page**: Edit `src/pages/AboutPage.tsx`

### 2. Add New Blog Posts

**Option A: Supabase Dashboard**
1. Go to https://supabase.com
2. Navigate to your project
3. Go to "Table Editor" → "blog_posts"
4. Click "Insert" → "Insert row"
5. Fill in post details

**Option B: Direct Database**
```sql
INSERT INTO blog_posts (title, content, category, published, created_at)
VALUES ('Your Post Title', 'Your content...', 'maintenance', true, NOW());
```

### 3. Styling Changes

**Colors/Fonts:**
- Edit `tailwind.config.js`
- Edit `src/index.css`

**Layout:**
- Edit component files in `src/components/`
- Use VS Code IntelliSense for Tailwind classes

## 🛠️ Windows-Specific Tools

### File Management
- **File Explorer**: Navigate to C:\Users\YourUsername\Documents\vw-site
- **VS Code**: Open folder for best experience
- **GitHub Desktop**: Visual Git management

### Command Line Options
```powershell
# PowerShell (Recommended)
# Shows colored output, better for development

# Command Prompt
# Basic Windows shell

# Git Bash (if installed with Git)
# Unix-like commands on Windows
```

### Text Editors
- **VS Code** (Recommended): Best for React/TypeScript
- **Notepad++**: Lightweight option
- **Sublime Text**: Fast and simple
- **Atom**: GitHub's editor

## 🔧 Troubleshooting (Windows)

### Node.js Issues
```powershell
# Clear npm cache
npm cache clean --force

# Reinstall dependencies
rm -Recurse -Force node_modules
npm install

# Use specific Node version
nvm use 18
```

### Git Issues
```powershell
# Fix line endings (Windows/Unix)
git config --global core.autocrlf true

# Clear Git credentials (if needed)
git config --global --unset credential.helper
```

### Port Issues
```powershell
# Check if port 5173 is in use
netstat -ano | findstr :5173

# Kill process using port
taskkill /PID [PID_NUMBER] /F
```

## 📁 Project Structure (Windows)

```
C:\Users\YourUsername\Documents\vw-site\
├── src/
│   ├── pages/          # Edit these for content
│   ├── components/     # Edit these for UI
│   ├── App.tsx         # Main app
│   └── main.tsx        # Entry point
├── public/             # Static files
├── dist/              # Built files (after npm run build)
├── package.json       # Dependencies
└── README.md          # Project info
```

## 🎯 Quick Start Checklist

- [ ] Install Node.js from nodejs.org
- [ ] Install Git from git-scm.com
- [ ] Install VS Code from code.visualstudio.com
- [ ] Copy vw-site folder to Documents
- [ ] Run `npm install` in project folder
- [ ] Test with `npm run dev`
- [ ] Set up GitHub repository
- [ ] Push code to GitHub
- [ ] Deploy to Netlify/Vercel
- [ ] Configure custom domain (swshurts.com)

## 🆘 Need Help?

### Common Windows Issues
- **"npm not found"**: Restart terminal after Node.js install
- **"Permission denied"**: Run PowerShell as Administrator
- **"Git not found"**: Restart computer after Git install
- **Port in use**: Use different port `npm run dev -- --port 3000`

### Resources
- VS Code React Tutorial: https://code.visualstudio.com/docs/nodejs/reactjs-tutorial
- GitHub Desktop Guide: https://docs.github.com/en/desktop
- Netlify Windows Guide: https://docs.netlify.com/site-deploys/create-deploys/

Your site will work perfectly on Windows! The React/TypeScript/Vite stack is cross-platform and runs great on Windows 10/11.
