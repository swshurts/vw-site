# GitHub Setup Guide for Steve's Air-Cooled VW Site

## Quick Start

1. **Create GitHub Repository**
   ```bash
   cd vw-site
   git init
   git add .
   git commit -m "Initial commit: Steve's Air-Cooled VW website"
   ```

2. **Push to GitHub**
   ```bash
   # Create repo on GitHub first, then:
   git remote add origin https://github.com/yourusername/your-repo-name.git
   git branch -M main
   git push -u origin main
   ```

## What's Included

- ✅ Complete React 18.3 + TypeScript + Vite application
- ✅ Modern responsive design with Tailwind CSS
- ✅ Supabase backend integration
- ✅ 5 published blog posts (16,000+ words)
- ✅ Patreon monetization integration
- ✅ Mobile-first responsive design
- ✅ SEO-optimized structure

## Development Workflow

### Local Development
```bash
# Clone your repo
git clone https://github.com/yourusername/your-repo-name.git
cd your-repo-name

# Install dependencies
pnpm install

# Start development server
pnpm dev
```

### Making Edits
1. Edit files in `src/` directory
2. Test changes locally with `pnpm dev`
3. Build and test production version: `pnpm build && pnpm preview`
4. Commit and push changes

### Key Files to Edit
- **Content**: `src/pages/`, `src/components/`
- **Styling**: `src/index.css`, `tailwind.config.js`
- **Configuration**: `package.json`, `vite.config.ts`

## Deployment Options

### 1. Netlify (Recommended)
1. Connect GitHub repo to Netlify
2. Build command: `pnpm build`
3. Publish directory: `dist`
4. Auto-deploys on every push

### 2. Vercel
1. Import GitHub repo to Vercel
2. Framework preset: Vite
3. Auto-deploys on every push

### 3. Traditional Hosting
1. Run `pnpm build` locally
2. Upload `dist/` folder to your web host
3. Configure for swshurts.com domain

## Supabase Integration

The site uses Supabase for:
- Blog post storage
- Newsletter subscribers
- VW model database
- User management (if needed)

### Environment Variables
Create `.env` file:
```env
VITE_SUPABASE_URL=your_supabase_url
VITE_SUPABASE_ANON_KEY=your_supabase_anon_key
```

## Content Management

### Adding Blog Posts
1. Add to Supabase `blog_posts` table
2. Or edit `src/data/blogPosts.ts` for static content

### Updating Site Branding
- Navigation: `src/components/Navigation.tsx`
- Footer: `src/components/Footer.tsx`
- SEO: `index.html` meta tags

## Monitoring & Analytics

### Recommended Setup
1. **Google Analytics 4** - Traffic tracking
2. **Google Search Console** - SEO monitoring
3. **Patreon Webhooks** - Member tracking
4. **Supabase Analytics** - Database usage

## Support

For technical issues:
- Check browser console for errors
- Verify Supabase connection
- Test build process: `pnpm build`
- Validate deployment settings

## Next Steps

1. ✅ Upload to GitHub
2. ✅ Set up deployment (Netlify/Vercel)
3. ✅ Configure custom domain (swshurts.com)
4. ✅ Set up monitoring
5. ✅ Begin content publishing workflow
