# 🚀 Quick Start Guide

This guide will help you get started with `react-shadcn-ui` in 5 minutes.

## Installation

```bash
npm install react-shadcn-ui
```

## Setup Tailwind CSS v4

### 1. Install Tailwind CSS

```bash
npm install -D tailwindcss@^4 @tailwindcss/postcss autoprefixer
```

### 2. Create postcss.config.js

```javascript
module.exports = {
  plugins: {
    '@tailwindcss/postcss': {},
    autoprefixer: {},
  },
}
```

### 3. Import Styles

In your `app/globals.css` or `src/index.css`:

```css
@import 'tailwindcss';
@import 'react-shadcn-ui/styles';
```

## Basic Usage

### Add ThemeProvider

Wrap your app with `ThemeProvider`:

```tsx
// app/layout.tsx or main.tsx
import { ThemeProvider } from 'react-shadcn-ui'
import './globals.css'

export default function RootLayout({ children }) {
  return (
    <html lang="en">
      <body>
        <ThemeProvider>
          {children}
        </ThemeProvider>
      </body>
    </html>
  )
}
```

### Use Components

```tsx
import { Button, Card, Input, ThemeToggle } from 'react-shadcn-ui'

export default function MyPage() {
  return (
    <div className="p-8">
      <ThemeToggle />

      <Card className="p-6 mt-4">
        <h2 className="text-2xl font-bold mb-4">Welcome</h2>
        <Input placeholder="Enter your name" className="mb-4" />
        <Button>Get Started</Button>
      </Card>
    </div>
  )
}
```

## Example Form

```tsx
import {
  Button,
  Input,
  Label,
  Checkbox,
  Select,
  SelectTrigger,
  SelectValue,
  SelectContent,
  SelectItem
} from 'react-shadcn-ui'

export default function ContactForm() {
  return (
    <form className="space-y-4 max-w-md">
      <div>
        <Label htmlFor="name">Name</Label>
        <Input id="name" placeholder="John Doe" />
      </div>

      <div>
        <Label htmlFor="email">Email</Label>
        <Input id="email" type="email" placeholder="john@example.com" />
      </div>

      <div>
        <Label>Country</Label>
        <Select>
          <SelectTrigger>
            <SelectValue placeholder="Select country" />
          </SelectTrigger>
          <SelectContent>
            <SelectItem value="us">United States</SelectItem>
            <SelectItem value="uk">United Kingdom</SelectItem>
            <SelectItem value="ca">Canada</SelectItem>
          </SelectContent>
        </Select>
      </div>

      <div className="flex items-center space-x-2">
        <Checkbox id="terms" />
        <Label htmlFor="terms">Accept terms</Label>
      </div>

      <Button type="submit">Submit</Button>
    </form>
  )
}
```

## Next.js App Router

```tsx
// app/layout.tsx
import { ThemeProvider } from 'react-shadcn-ui'
import 'react-shadcn-ui/styles'
import './globals.css'

export default function RootLayout({
  children,
}: {
  children: React.ReactNode
}) {
  return (
    <html lang="en" suppressHydrationWarning>
      <body>
        <ThemeProvider>
          {children}
        </ThemeProvider>
      </body>
    </html>
  )
}
```

## Vite + React

```tsx
// main.tsx
import React from 'react'
import ReactDOM from 'react-dom/client'
import { ThemeProvider } from 'react-shadcn-ui'
import 'react-shadcn-ui/styles'
import './index.css'
import App from './App'

ReactDOM.createRoot(document.getElementById('root')!).render(
  <React.StrictMode>
    <ThemeProvider>
      <App />
    </ThemeProvider>
  </React.StrictMode>,
)
```

## Available Components

- `Alert` - Alert messages
- `Avatar` - User avatars
- `Badge` - Status badges
- `Button` - Action buttons
- `Card` - Content containers
- `Checkbox` - Checkboxes
- `Dialog` - Modal dialogs
- `Input` - Text inputs
- `Label` - Form labels
- `Select` - Dropdown selects
- `Separator` - Visual dividers
- `Switch` - Toggle switches
- `Textarea` - Multi-line inputs
- `ThemeToggle` - Dark mode toggle
- `ThemeProvider` - Theme context

## That's it! 🎉

You're ready to build beautiful UIs with react-shadcn-ui!

For more examples, check out the [full documentation](https://github.com/yourusername/react-shadcn-ui).
