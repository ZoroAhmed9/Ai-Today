# AI Today - Spline 3D Scene Integration

A modern Next.js project featuring interactive 3D scenes powered by Spline, built with TypeScript, Tailwind CSS, and shadcn/ui.

## ✨ Features

- 🎨 **Spline 3D Integration** - Beautiful, interactive 3D scenes
- ⚡ **Next.js 15** - Latest React framework with App Router
- 🎯 **TypeScript** - Full type safety
- 💅 **Tailwind CSS** - Utility-first styling
- 🧩 **shadcn/ui** - High-quality, customizable components
- 🎭 **Framer Motion** - Smooth animations
- 📱 **Responsive** - Works on all devices

## 🚀 Quick Start

### Installation

```bash
npm install
```

### Development

```bash
npm run dev
```

Open [http://localhost:3000](http://localhost:3000) to see the result.

### Build

```bash
npm run build
npm start
```

## 📦 Components

### SplineScene

Lazy-loaded Spline scene component with loading state.

```tsx
import { SplineScene } from "@/components/ui/splite"

<SplineScene 
  scene="https://prod.spline.design/YOUR-ID/scene.splinecode"
  className="w-full h-full"
/>
```

### Spotlight

Static SVG spotlight effect (Aceternity).

```tsx
import { Spotlight } from "@/components/ui/spotlight"

<Spotlight 
  className="-top-40 left-0"
  fill="white"
/>
```

### SpotlightInteractive

Interactive spotlight that follows mouse movement (ibelick).

```tsx
import { SpotlightInteractive } from "@/components/ui/spotlight-interactive"

<SpotlightInteractive size={200} />
```

### Card

shadcn Card component with variants.

```tsx
import { Card, CardHeader, CardTitle, CardContent } from "@/components/ui/card"

<Card>
  <CardHeader>
    <CardTitle>Title</CardTitle>
  </CardHeader>
  <CardContent>Content</CardContent>
</Card>
```

## 🎨 Customization

See [QUICK_START.md](./QUICK_START.md) for detailed customization options.

## 📁 Project Structure

```
├── app/                    # Next.js app directory
│   ├── globals.css        # Global styles
│   ├── layout.tsx         # Root layout
│   └── page.tsx           # Home page
├── components/
│   └── ui/                # UI components
│       ├── card.tsx
│       ├── spotlight.tsx
│       ├── spotlight-interactive.tsx
│       ├── splite.tsx
│       └── demo.tsx
├── lib/
│   └── utils.ts           # Utility functions
└── public/                # Static assets
```

## 🔧 Tech Stack

- **Framework**: Next.js 15
- **Language**: TypeScript
- **Styling**: Tailwind CSS
- **UI Components**: shadcn/ui
- **3D Engine**: Spline
- **Animation**: Framer Motion
- **Icons**: Lucide React

## 📚 Documentation

- [Setup Instructions](./SETUP_INSTRUCTIONS.md)
- [Quick Start Guide](./QUICK_START.md)

## 🤝 Contributing

Feel free to contribute to this project!

## 📄 License

MIT

## 🙏 Credits

- [Spline](https://spline.design/) - 3D design tool
- [shadcn/ui](https://ui.shadcn.com/) - UI components
- [Aceternity UI](https://ui.aceternity.com/) - Spotlight component
- [ibelick](https://github.com/ibelick) - Interactive spotlight

---

Made with ❤️ using Next.js and Spline

