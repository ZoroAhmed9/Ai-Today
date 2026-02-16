# 🗺️ Project Map - Visual Structure

## Directory Structure

```
AI-today/
│
├── 📁 app/                         # Next.js App Router
│   ├── 🎨 globals.css              # Global styles + loader animation
│   ├── 📄 layout.tsx               # Root layout with metadata
│   ├── 🏠 page.tsx                 # Home page (imports SplineSceneBasic)
│   └── 🖼️ favicon.ico              # Favicon placeholder
│
├── 📁 components/
│   └── 📁 ui/                      # UI Components (shadcn structure)
│       ├── 🎴 card.tsx             # Card component (shadcn)
│       ├── 🎬 demo.tsx             # Complete demo implementation ⭐
│       ├── 🎯 splite.tsx           # Spline scene loader ⭐
│       ├── 💡 spotlight.tsx        # Static spotlight (Aceternity)
│       └── ✨ spotlight-interactive.tsx  # Interactive spotlight (ibelick)
│
├── 📁 lib/
│   └── 🛠️ utils.ts                 # Utility functions (cn helper)
│
├── 📁 public/                      # Static assets
│   └── .gitkeep
│
├── ⚙️ components.json              # shadcn/ui configuration
├── ⚙️ tailwind.config.ts           # Tailwind + custom animations
├── ⚙️ tsconfig.json                # TypeScript configuration
├── ⚙️ next.config.ts               # Next.js configuration
├── ⚙️ postcss.config.mjs           # PostCSS configuration
├── ⚙️ .eslintrc.json               # ESLint configuration
├── ⚙️ .gitignore                   # Git ignore rules
│
├── 📦 package.json                 # Dependencies + scripts
│
├── 🚀 install.bat                  # Windows install script
├── 📖 README.md                    # Project overview
├── 📚 SETUP_INSTRUCTIONS.md        # Detailed setup guide
├── 🏃 QUICK_START.md               # Quick reference
├── ✅ INTEGRATION_COMPLETE.md      # Integration summary
└── 🗺️ PROJECT_MAP.md               # This file!
```

## Component Flow Diagram

```
┌─────────────────────────────────────────────────────────────┐
│                       app/page.tsx                          │
│                     (Home Page Entry)                       │
└──────────────────────────┬──────────────────────────────────┘
                           │ imports
                           ▼
┌─────────────────────────────────────────────────────────────┐
│              components/ui/demo.tsx                         │
│              (SplineSceneBasic Component)                   │
│  ┌──────────────────────────────────────────────────────┐  │
│  │                                                       │  │
│  │  ┌─────────────┐  ┌─────────────────────────────┐  │  │
│  │  │  Spotlight  │  │      Card Container         │  │  │
│  │  │   (SVG)     │  │                             │  │  │
│  │  └─────────────┘  │  ┌──────────┬───────────┐  │  │  │
│  │                    │  │  Left    │  Right    │  │  │  │
│  │                    │  │  Panel   │  Panel    │  │  │  │
│  │                    │  │          │           │  │  │  │
│  │                    │  │ Heading  │  Spline   │  │  │  │
│  │                    │  │   Text   │  Scene    │  │  │  │
│  │                    │  │          │           │  │  │  │
│  │                    │  └──────────┴───────────┘  │  │  │
│  │                    └─────────────────────────────┘  │  │
│  └──────────────────────────────────────────────────────┘  │
└─────────────┬───────────────────────────┬───────────────────┘
              │ imports                   │ imports
              ▼                           ▼
    ┌──────────────────┐      ┌──────────────────────┐
    │  components/ui/  │      │   components/ui/     │
    │   card.tsx       │      │    splite.tsx        │
    │  (shadcn Card)   │      │  (Spline Loader)     │
    └──────────────────┘      └──────────┬───────────┘
                                         │ lazy loads
                                         ▼
                              ┌──────────────────────┐
                              │ @splinetool/         │
                              │ react-spline         │
                              │ (3D Scene Runtime)   │
                              └──────────────────────┘
```

## Data Flow

```
1. User navigates to http://localhost:3000
   │
   ├─▶ Next.js loads app/layout.tsx
   │   └─▶ Imports globals.css (styles + animations)
   │
   └─▶ Next.js renders app/page.tsx
       └─▶ Imports SplineSceneBasic from demo.tsx
           │
           ├─▶ Renders Card component
           │   └─▶ Uses cn() from lib/utils.ts
           │
           ├─▶ Renders Spotlight (SVG)
           │   └─▶ Animated entrance effect
           │
           ├─▶ Renders Left Panel
           │   ├─▶ Gradient text heading
           │   └─▶ Description text
           │
           └─▶ Renders Right Panel
               └─▶ SplineScene component
                   ├─▶ Shows loader (Suspense fallback)
                   ├─▶ Lazy loads Spline library
                   ├─▶ Fetches 3D scene from Spline CDN
                   └─▶ Renders interactive 3D object
```

## Import Dependencies

```
SplineSceneBasic (demo.tsx)
├── React ('use client')
├── SplineScene from "./splite"
├── Card from "./card"
└── Spotlight from "./spotlight"

SplineScene (splite.tsx)
├── React (Suspense, lazy)
└── @splinetool/react-spline (lazy loaded)

Card (card.tsx)
├── React
└── cn from "@/lib/utils"

Spotlight (spotlight.tsx)
├── React
└── cn from "@/lib/utils"

SpotlightInteractive (spotlight-interactive.tsx)
├── React (useRef, useState, useCallback, useEffect)
├── framer-motion (motion, useSpring, useTransform)
└── cn from "@/lib/utils"
```

## NPM Dependencies Tree

```
package.json
├── dependencies
│   ├── @splinetool/react-spline ^4.0.0
│   ├── @splinetool/runtime ^1.9.34
│   ├── clsx ^2.1.1
│   ├── framer-motion ^11.11.17
│   ├── lucide-react ^0.460.0
│   ├── next 15.1.0
│   ├── react ^19.0.0
│   ├── react-dom ^19.0.0
│   ├── tailwind-merge ^2.6.0
│   └── tailwindcss-animate ^1.0.7
└── devDependencies
    ├── @types/node ^22
    ├── @types/react ^19
    ├── @types/react-dom ^19
    ├── eslint ^9
    ├── eslint-config-next 15.1.0
    ├── postcss ^8
    ├── tailwindcss ^3.4.1
    └── typescript ^5
```

## Configuration Files Chain

```
tsconfig.json
├── Defines "@/*" path alias
├── Enables JSX for React
└── Sets up Next.js TypeScript

tailwind.config.ts
├── Imports from tsconfig
├── Defines content paths (app/**, components/**)
├── Extends theme with colors
├── Adds spotlight animation
└── Includes tailwindcss-animate plugin

components.json (shadcn)
├── References tailwind.config.ts
├── Sets component paths (@/components/ui)
└── Configures utils path (@/lib/utils)

next.config.ts
└── Next.js app configuration

postcss.config.mjs
├── tailwindcss plugin
└── autoprefixer plugin
```

## Build & Runtime Flow

```
Development (npm run dev):
1. Next.js starts dev server
2. Loads tsconfig.json for TypeScript
3. Processes tailwind.config.ts for styles
4. Hot Module Replacement (HMR) enabled
5. Fast Refresh for React components

Production (npm run build):
1. Next.js compiles TypeScript
2. Tailwind purges unused CSS
3. Optimizes images and assets
4. Generates static pages (where possible)
5. Creates server-side rendering bundles
6. Outputs to .next/ folder

Production (npm start):
1. Serves optimized build
2. Server-side renders on demand
3. Streams React components
4. Delivers static assets from .next/
```

## File Size Estimates

```
Component Files:
├── splite.tsx          ~0.5 KB   (core component)
├── demo.tsx            ~1.0 KB   (demo implementation)
├── card.tsx            ~1.5 KB   (shadcn component)
├── spotlight.tsx       ~1.5 KB   (SVG component)
└── spotlight-interactive.tsx ~2.5 KB (interactive)

Styles:
└── globals.css         ~3 KB     (with CSS variables)

Config:
├── tailwind.config.ts  ~2 KB
├── tsconfig.json       ~0.5 KB
└── components.json     ~0.4 KB

Total Project (before node_modules): ~15 KB
Total after npm install: ~500 MB (all dependencies)
Total production build: ~200-300 KB (JS + CSS)
```

## Key Integration Points

### 1. Type Safety Chain
```
tsconfig.json → @/* alias → Import paths → TypeScript checking
```

### 2. Styling Chain
```
tailwind.config.ts → globals.css → component classes → Rendered styles
```

### 3. Component Chain
```
page.tsx → demo.tsx → splite.tsx → @splinetool/react-spline
```

### 4. Build Chain
```
Source files → TypeScript compile → Tailwind process → Next.js bundle → Production build
```

## API & External Dependencies

```
External Services:
├── Spline CDN
│   └── https://prod.spline.design/[SCENE_ID]/scene.splinecode
│       ├── Hosts 3D scene files
│       ├── Serves .splinecode binary
│       └── Provides runtime assets

NPM Registry:
└── https://registry.npmjs.org/
    └── Provides all npm packages during install
```

## Environment & Requirements

```
Required:
├── Node.js >= 18.17.0
├── npm >= 9.0.0 (or yarn/pnpm)
└── Modern browser with WebGL support

Optional:
├── Git (for version control)
├── VS Code (recommended editor)
└── Chrome DevTools (for debugging)

Not Required:
├── No database
├── No backend API
├── No authentication
└── No environment variables
```

## Performance Characteristics

```
Initial Load:
├── HTML: ~5 KB
├── CSS: ~50 KB (Tailwind purged)
├── JavaScript (First Load): ~150 KB
└── Spline Scene: 1-5 MB (lazy loaded)

Runtime:
├── React hydration: ~100-200ms
├── Spline load: 1-3 seconds
└── Time to Interactive: ~500ms

Optimization:
├── ✅ Code splitting (React.lazy)
├── ✅ Suspense boundaries
├── ✅ Tailwind purging
├── ✅ Next.js optimization
└── ✅ Tree shaking
```

## Testing Strategy

```
Component Testing:
├── Visual testing: Run dev server
├── Responsive testing: Resize browser
├── Performance: Check Network tab
└── Console: Check for errors

Browser Compatibility:
├── ✅ Chrome 90+
├── ✅ Firefox 88+
├── ✅ Safari 14+
├── ✅ Edge 90+
└── ⚠️ IE 11 not supported
```

## Deployment Options

```
Recommended:
└── Vercel
    ├── Zero configuration
    ├── Automatic SSL
    ├── Global CDN
    └── Free tier available

Alternatives:
├── Netlify
├── AWS Amplify
├── Railway
├── Render
└── Self-hosted (Docker)
```

---

## Quick Reference

| What | Where | Why |
|------|-------|-----|
| Main component | `components/ui/splite.tsx` | Loads Spline scenes |
| Demo | `components/ui/demo.tsx` | Example implementation |
| Homepage | `app/page.tsx` | Entry point |
| Styles | `app/globals.css` | Global CSS + animations |
| Config | `tailwind.config.ts` | Theme + animations |
| Types | `tsconfig.json` | TypeScript settings |
| Dependencies | `package.json` | All packages |

---

**Legend:**
- ⭐ = Core component
- 📁 = Directory
- 📄 = Source file
- ⚙️ = Configuration
- 🛠️ = Utility
- 📦 = Package

