# SwsHurts.com - Air-Cooled Volkswagen Website

## Project Overview

A production-ready air-cooled Volkswagen informational website featuring blog functionality, model guides, community resources, and monetization integration. Built with Modern Minimalism Premium (Editorial/Magazine Style) design aesthetic.

**Live URL**: https://vfv4hziq02ne.space.minimax.io

## Technology Stack

### Frontend
- **React 18.3** + **TypeScript** for type-safe component development
- **Vite** for fast development and optimized builds
- **React Router** for multi-page navigation
- **Tailwind CSS** for Editorial design system implementation
- **Lucide React** for SVG icons

### Backend
- **Supabase** for database, authentication, and storage
- **PostgreSQL** database with Row Level Security (RLS)
- **Storage Bucket** for blog images (10MB limit)

### Design System
- **Style**: Editorial (Magazine Style) - typography-first publishing design
- **Fonts**: Playfair Display (headlines), Georgia (body), Inter (UI)
- **Colors**: VW Blue (#1A3A52), Warm White (#FEFEFE), Print-inspired restraint
- **Spacing**: Generous 8pt grid system (64-96px sections, 24-32px paragraphs)
- **Reading**: Optimal 650-750px column width, 18px body text

## Website Structure

### Pages (Multi-Page Application)
1. **Home** (`/`) - Hero, featured articles, model spotlight, newsletter signup
2. **Blog** (`/blog`) - Category filters, article grid with dynamic content
3. **Models** (`/models`) - Type 1-4, Karmann Ghia specs and restoration tips
4. **Community** (`/community`) - Forums, events, member builds
5. **Support** (`/support`) - Patreon tiers, benefits, FAQ
6. **About** (`/about`) - Shop owner story, expertise, contact

## Content Management

### Adding Blog Posts

Use Supabase SQL Editor to insert posts:

```sql
INSERT INTO blog_posts (
  title, slug, excerpt, content, category, tags, read_time, published, featured
) VALUES (
  'Your Article Title',
  'your-article-slug',
  'Brief excerpt for article cards...',
  'Full article content...',
  'Restoration',
  ARRAY['tag1', 'tag2'],
  12,
  true,
  false
);
```

### Blog Image Upload

1. Navigate to Supabase Storage: `blog-images` bucket
2. Upload images (max 10MB each)
3. Copy public URL
4. Update `featured_image_url` field in blog post

## Development

### Prerequisites
- Node.js 18+
- pnpm package manager

### Setup
```bash
cd vw-site
pnpm install
```

### Development Server
```bash
pnpm run dev
```

### Build for Production
```bash
pnpm run build
```

### Environment Variables
Create `.env` file:
```
VITE_SUPABASE_URL=your_supabase_url
VITE_SUPABASE_ANON_KEY=your_anon_key
```

## Supabase Configuration

### Connection Details
- **URL**: https://mtbtmbmlhiqhxklluhgu.supabase.co
- **Storage**: `blog-images` bucket (public access enabled)

### RLS Policies
- Blog posts: Public READ for published posts
- Categories: Public READ
- VW Models: Public READ
- Newsletter: Public INSERT

## Features

### Implemented
- Multi-page navigation with React Router
- Blog system with category filtering
- VW model database with specs and tips
- Newsletter signup functionality
- Patreon integration ready
- Responsive mobile-first design
- Editorial typography (drop caps, pull quotes)
- SEO-optimized structure

### Monetization Features
- 3 Patreon tiers (Supporter $5, Enthusiast $10, Insider $25)
- Newsletter collection for email marketing
- Affiliate link integration ready

## Design Tokens

All design tokens configured in `tailwind.config.js`:

### Colors
- `text-primary` (#1A1A1A) - Body text
- `accent-primary` (#1A3A52) - VW Blue CTAs
- `bg-primary` (#FEFEFE) - Page background

### Typography
- `font-headline` - Playfair Display
- `font-body` - Georgia
- `font-ui` - Inter

## Browser Support

- Chrome/Edge 90+
- Firefox 88+
- Safari 14+
- Mobile Safari iOS 14+
- Chrome Android 90+

## License & Credits

- **Author**: MiniMax Agent
- **Client**: swshurts.com
- **Design Style**: Editorial (Magazine Style)
- **Launch Date**: 2025
