import { defineConfig } from 'tsup'

export default defineConfig({
  entry: ['src/index.tsx'],
  format: ['cjs', 'esm'],
  dts: true,
  splitting: false,
  sourcemap: true,
  clean: true,
  external: [
    'react',
    'react-dom',
    'tailwindcss'
  ],
  treeshake: true,
  minify: false,
  banner: {
    js: `/**
 * react-shadcn-ui
 * A collection of beautifully designed React components
 * @license MIT
 */`
  }
})
