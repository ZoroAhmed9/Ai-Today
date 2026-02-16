# Spline 3D Component Integration Setup

## Prerequisites

This component requires:
- ✅ React with TypeScript
- ✅ Tailwind CSS
- ✅ shadcn/ui component library
- ✅ Next.js (recommended) or Vite

## Step-by-Step Setup

### 1. Initialize Project (Choose ONE option)

#### Option A: Next.js (Recommended)
```bash
npx create-next-app@latest . --typescript --tailwind --eslint --app --src-dir --import-alias "@/*"
```

#### Option B: Vite
```bash
npm create vite@latest . -- --template react-ts
npm install
npm install -D tailwindcss postcss autoprefixer
npx tailwindcss init -p
```

### 2. Initialize shadcn/ui

```bash
npx shadcn@latest init
```

Configuration options:
- Style: **Default**
- Base color: **Slate**
- CSS variables: **Yes**

### 3. Install Required NPM Packages

```bash
npm install @splinetool/runtime @splinetool/react-spline framer-motion
```

### 4. Add shadcn Card Component

```bash
npx shadcn@latest add card
```

### 5. Verify components/ui Directory

The shadcn init should create a `components/ui` directory. This is important because:
- ✅ shadcn components are installed here by default
- ✅ Consistent import paths across the project
- ✅ Easy to manage and update UI components
- ✅ Clear separation between UI primitives and business logic components

If using **src/** directory structure:
- Components go in: `src/components/ui/`
- Utils go in: `src/lib/utils.ts`

If **NOT** using src/ directory:
- Components go in: `components/ui/`
- Utils go in: `lib/utils.ts`

### 6. Add Tailwind Animation

Add this to your `tailwind.config.ts` or `tailwind.config.js`:

```ts
module.exports = {
  theme: {
    extend: {
      animation: {
        spotlight: "spotlight 2s ease .75s 1 forwards",
      },
      keyframes: {
        spotlight: {
          "0%": {
            opacity: 0,
            transform: "translate(-72%, -62%) scale(0.5)",
          },
          "100%": {
            opacity: 1,
            transform: "translate(-50%,-40%) scale(1)",
          },
        },
      },
    },
  },
}
```

## Component Structure

After setup, your project should have:

```
your-project/
├── components/
│   └── ui/
│       ├── card.tsx          (shadcn component)
│       ├── spotlight.tsx     (Aceternity spotlight - static)
│       ├── splite.tsx        (Spline scene loader)
│       └── demo.tsx          (Demo implementation)
├── lib/
│   └── utils.ts              (cn helper function)
└── app/ (or src/app/)
    └── page.tsx              (Use the component here)
```

## Usage Example

Once setup is complete, use the component in your page:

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

## Component Props

### SplineScene Component
```tsx
<SplineScene 
  scene="https://prod.spline.design/YOUR-SCENE-ID/scene.splinecode"
  className="w-full h-full"
/>
```

- `scene`: URL to your Spline scene
- `className`: Optional Tailwind classes

### Spotlight Component (Aceternity - Static)
```tsx
<Spotlight
  className="-top-40 left-0 md:left-60 md:-top-20"
  fill="white"
/>
```

- `className`: Position and styling
- `fill`: SVG fill color

## Troubleshooting

### Issue: "Cannot find module '@/lib/utils'"
**Solution**: Make sure `lib/utils.ts` exists with the `cn` function:

```ts
import { clsx, type ClassValue } from "clsx"
import { twMerge } from "tailwind-merge"

export function cn(...inputs: ClassValue[]) {
  return twMerge(clsx(inputs))
}
```

Install dependencies:
```bash
npm install clsx tailwind-merge
```

### Issue: Spline scene not loading
**Solution**: 
1. Check your internet connection
2. Verify the Spline scene URL is correct
3. Check browser console for CORS errors
4. Ensure @splinetool packages are installed

### Issue: Styles not applying
**Solution**: Verify Tailwind is properly configured in `tailwind.config.ts`:

```ts
content: [
  "./app/**/*.{js,ts,jsx,tsx,mdx}",
  "./components/**/*.{js,ts,jsx,tsx,mdx}",
]
```

## Next Steps

1. Run the setup commands above
2. Test the component works
3. Replace the demo Spline scene URL with your own
4. Customize the text and styling
5. Add the component to your pages

## Creating Your Own Spline Scene

1. Visit https://spline.design/
2. Create or edit a 3D scene
3. Export → Get link → Copy the `.splinecode` URL
4. Replace the scene prop in the component

Happy coding! 🚀

