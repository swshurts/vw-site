# 🎯 Quick Windows Edit Guide for Steve's VW Site

## 📁 What You Can Edit (Click to Open)

### 1. **Site Title & Description**
- **File**: `public/index.html`
- **Lines 6-8**: Change the site title and description
- **Example**: 
  ```html
  <title>Your Custom Title</title>
  <meta name="description" content="Your custom description">
  ```

### 2. **Navigation Menu**
- **File**: `src/components/Navigation.tsx`
- **Lines 19-25**: Change menu items
- **Example**:
  ```javascript
  { name: 'Home', path: '/' },
  { name: 'Blog', path: '/blog' },
  { name: 'Your New Page', path: '/your-page' },
  ```

### 3. **Homepage Content**
- **File**: `src/pages/HomePage.tsx`
- **Look for**: Hero section, featured content areas
- **Easy changes**: Text, buttons, sections

### 4. **About Page**
- **File**: `src/pages/AboutPage.tsx`
- **Change**: Steve's story, contact info, bio

### 5. **Styling & Colors**
- **File**: `tailwind.config.js`
- **Look for**: `colors:` section
- **Easy change**: Main brand color

## 🚀 How to Make Changes (Windows)

### Method 1: VS Code (Recommended)
1. **Install VS Code** from https://code.visualstudio.com
2. **Open folder**: File → Open Folder → Select `vw-site` folder
3. **Edit files**: Click files in left panel to edit
4. **Save changes**: Ctrl+S
5. **Preview**: Open terminal (Ctrl+`) and run `npm run dev`

### Method 2: Notepad++
1. **Install Notepad++** from https://notepad-plus-plus.org
2. **Open files**: File → Open → Navigate to files
3. **Edit and save**: Ctrl+S
4. **Test changes**: Use browser to refresh your dev site

### Method 3: Regular Notepad
1. **Open Notepad**
2. **Open files**: File → Open → Change "Text Documents" to "All Files"
3. **Edit and save**: Ctrl+S
4. **Test changes**: Refresh your dev site

## 🛠️ Development Workflow

### Daily Editing Process
```powershell
# 1. Start your day
cd C:\Users\YourName\Documents\vw-site
npm run dev

# 2. Edit files in VS Code while server runs
# 3. Save files (auto-refreshes in browser)
# 4. Test on http://localhost:5173

# 5. When done for day
# Press Ctrl+C in terminal to stop server
```

### Add New Blog Post
**Option A: Supabase Dashboard**
1. Go to https://supabase.com
2. Click your project
3. Go to "Table Editor" → "blog_posts"
4. Click "Insert" → "Insert row"
5. Fill in the form:
   - **title**: "Your Post Title"
   - **content**: "Your post content..."
   - **category**: "maintenance" (or "restoration", "history", etc.)
   - **published**: ✅ Check this box

**Option B: Direct Database**
```sql
-- Run this in Supabase SQL Editor
INSERT INTO blog_posts (title, content, category, published, created_at)
VALUES ('My New Post', 'Post content here...', 'maintenance', true, NOW());
```

### Common Quick Fixes

**Change Site Logo/Name:**
- File: `src/components/Navigation.tsx`
- Line ~30: Find "Steve's Everything Air-Cooled VW"
- Change to your preferred name

**Update Contact Email:**
- File: `src/pages/AboutPage.tsx`
- Find "steve@stevesaircooledvw.com"
- Replace with your email

**Modify Colors:**
- File: `tailwind.config.js`
- Look for the `colors` section
- Change primary color values

**Add New Page:**
1. Create file in `src/pages/YourPage.tsx`
2. Add route in `src/App.tsx`
3. Add navigation link in `Navigation.tsx`

## 🌐 Deploy Changes (Windows)

### After Making Edits
```powershell
# 1. Build for production
npm run build

# 2. If using GitHub:
git add .
git commit -m "Updated homepage content"
git push

# 3. Your site auto-deploys (if using Netlify/Vercel)
```

### Manual Upload
```powershell
# 1. Build project
npm run build

# 2. Upload contents of 'dist' folder to your web host
# Use FileZilla, WinSCP, or your host's file manager
```

## 📱 Test Your Changes

### Local Testing
- Development server: http://localhost:5173
- Auto-refreshes when you save files
- Test on mobile: Use your computer's IP address

### Mobile Testing
```powershell
# Find your IP address
ipconfig
# Look for IPv4 Address
# Visit: http://YOUR-IP-ADDRESS:5173 on your phone
```

## 🆘 Common Windows Issues & Solutions

### "npm is not recognized"
**Solution**: Restart your terminal/command prompt after installing Node.js

### Port 5173 is in use
**Solution**: Use different port
```powershell
npm run dev -- --port 3000
```

### File won't save
**Solution**: Close file in other programs, run as administrator

### Changes not showing
**Solution**: 
1. Stop dev server (Ctrl+C)
2. Clear browser cache
3. Restart dev server (`npm run dev`)

## 🎨 Easy Visual Changes

### Change Background Color
- File: `src/index.css`
- Find `body {`
- Change `background-color: #yourcolor;`

### Modify Button Style
- File: `src/components/` (look for button files)
- Find button classes like `bg-blue-600`
- Change to `bg-red-600` for red buttons

### Adjust Font Size
- File: `tailwind.config.js`
- Look for `fontSize:` section
- Modify values

## 📋 Pro Tips for Windows Users

1. **Use File Explorer**: Keep a window open to your project folder
2. **VS Code Terminal**: Use integrated terminal (Ctrl+`) for easy command running
3. **GitHub Desktop**: Easiest way to version control your changes
4. **Browser Developer Tools**: F12 to inspect and modify styles live
5. **Windows Terminal**: Download from Microsoft Store for better PowerShell experience

Your site is ready to edit! Start with simple text changes and work your way up to more complex modifications.
