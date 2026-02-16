# 🚀 Quick Start Guide

Your project is now set up with all the necessary files! Follow these steps to get it running:

## Installation

Run this command to install all dependencies:

```bash
npm install
```

This will install:
- ✅ Next.js 15
- ✅ React 19
- ✅ TypeScript
- ✅ Tailwind CSS
- ✅ @splinetool/react-spline
- ✅ @splinetool/runtime
- ✅ framer-motion
- ✅ shadcn/ui utilities

## Running the Project

Start the development server:

```bash
npm run dev
```

Then open [http://localhost:3000](http://localhost:3000) in your browser.

You should see a beautiful 3D Spline scene with:
- 🎨 Dark background with gradient text
- ✨ Animated spotlight effect
- 🎯 Interactive 3D scene on the right
- 📱 Responsive layout

## Project Structure

```
AI-today/
├── app/
│   ├── globals.css          # Global styles + loader animation
│   ├── layout.tsx           # Root layout
│   └── page.tsx             # Home page (uses SplineSceneBasic)
├── components/
│   └── ui/
│       ├── card.tsx         # Card component (shadcn)
│       ├── spotlight.tsx    # Static SVG spotlight (Aceternity)
│       ├── spotlight-interactive.tsx # Interactive spotlight (ibelick)
│       ├── splite.tsx       # Spline scene loader
│       └── demo.tsx         # Demo implementation
├── lib/
│   └── utils.ts             # cn() utility function
├── components.json          # shadcn configuration
├── tailwind.config.ts       # Tailwind + animations
├── tsconfig.json            # TypeScript config
└── package.json             # Dependencies
```

## Component Usage

### Basic Usage (Default)

The `app/page.tsx` already imports and uses the component:

```tsx
import { SplineSceneBasic } from "@/components/ui/demo"

export default function Home() {
  return (
    <main className="min-h-screen p-8 bg-neutral-950">
      <SplineSceneBasic />
    </main>
  )
}
```

### Custom Usage

You can create your own implementation:

```tsx
import { SplineScene } from "@/components/ui/splite"
import { Card } from "@/components/ui/card"
import { Spotlight } from "@/components/ui/spotlight"

export function MyCustomScene() {
  return (
    <Card className="w-full h-[600px] bg-black relative">
      <Spotlight className="-top-40 left-0" fill="blue" />
      
      <SplineScene 
        scene="YOUR_SPLINE_URL_HERE"
        className="w-full h-full"
      />
    </Card>
  )
}
```

## Customization Options

### 1. Change the 3D Scene

Replace the Spline URL in `components/ui/demo.tsx`:

```tsx
<SplineScene 
  scene="https://prod.spline.design/YOUR-SCENE-ID/scene.splinecode"
  className="w-full h-full"
/>
```

To get your own Spline scene:
1. Visit [spline.design](https://spline.design/)
2. Create or choose a 3D scene
3. Click Export → Get link
4. Copy the `.splinecode` URL

### 2. Change Colors

Edit the spotlight fill color:

```tsx
<Spotlight fill="blue" />  // or "red", "green", "#ff0000", etc.
```

Edit text gradient:

```tsx
<h1 className="bg-gradient-to-b from-blue-50 to-blue-400">
  Your Title
</h1>
```

### 3. Switch to Interactive Spotlight

Replace the static spotlight with an interactive one:

```tsx
// Change this import:
import { Spotlight } from "@/components/ui/spotlight"
// To this:
import { SpotlightInteractive } from "@/components/ui/spotlight-interactive"

// Then use:
<SpotlightInteractive size={300} />
```

### 4. Adjust Layout

The demo uses a 50/50 split. Modify `components/ui/demo.tsx`:

```tsx
{/* Make left side bigger */}
<div className="flex-[2] p-8 ...">  {/* 2/3 width */}
<div className="flex-1 ...">        {/* 1/3 width */}

{/* Stack vertically on mobile */}
<div className="flex flex-col md:flex-row h-full">
```

### 5. Change Card Size

In your page:

```tsx
<Card className="w-full h-[800px] ...">  {/* Taller */}
<Card className="w-1/2 h-[400px] ...">   {/* Half width */}
```

## Troubleshooting

### Spline scene not loading?
- Check your internet connection
- Verify the Spline URL is correct
- Open browser DevTools console for errors

### Styles not working?
- Make sure you ran `npm install`
- Check that `globals.css` is imported in `app/layout.tsx`
- Clear your browser cache

### TypeScript errors?
- Run `npm install` to ensure all types are installed
- Check that `@types/react` and `@types/node` are in `package.json`

### Module not found errors?
- Verify the import path uses `@/` prefix
- Check that `tsconfig.json` has the correct path mapping

## Performance Tips

1. **Lazy Loading**: The Spline component already uses React.lazy() and Suspense
2. **Loading State**: Customize the loader in `components/ui/splite.tsx`
3. **Scene Optimization**: Keep Spline scenes under 5MB for best performance

## What's Next?

- [ ] Customize the text content
- [ ] Add your own Spline scene
- [ ] Adjust colors and styling
- [ ] Add more pages
- [ ] Deploy to Vercel: `npm run build && npx vercel`

## Resources

- [Next.js Docs](https://nextjs.org/docs)
- [Spline Docs](https://docs.spline.design/)
- [shadcn/ui](https://ui.shadcn.com/)
- [Tailwind CSS](https://tailwindcss.com/)
- [Framer Motion](https://www.framer.com/motion/)

Happy coding! 🎉

