#!/bin/bash
set -e

echo "🚀 Publishing react-shadcn-ui to npm..."

# Check if logged in to npm
if ! npm whoami > /dev/null 2>&1; then
  echo "❌ Not logged in to npm. Please run: npm login"
  exit 1
fi

echo "✓ Logged in as: $(npm whoami)"

# Clean and build
echo "🔨 Building project..."
rm -rf dist/
pnpm build

# Check if dist exists
if [ ! -d "dist" ]; then
  echo "❌ Build failed - dist directory not found"
  exit 1
fi

echo "✓ Build completed"

# Run type check
echo "🔍 Type checking..."
pnpm type-check

echo "✓ Type check passed"

# Format check
echo "🎨 Checking formatting..."
pnpm format:check

echo "✓ Formatting check passed"

# Show package info
PACKAGE_NAME=$(node -p "require('./package.json').name")
PACKAGE_VERSION=$(node -p "require('./package.json').version")

echo ""
echo "📦 Package: $PACKAGE_NAME"
echo "📝 Version: $PACKAGE_VERSION"
echo ""

# Dry run
echo "🧪 Running dry-run..."
npm publish --dry-run

echo ""
read -p "Continue with publish? (y/N) " -n 1 -r
echo ""

if [[ $REPLY =~ ^[Yy]$ ]]; then
  echo "📤 Publishing to npm..."
  npm publish --access public

  echo ""
  echo "✅ Successfully published $PACKAGE_NAME@$PACKAGE_VERSION!"
  echo ""
  echo "🔗 View at: https://www.npmjs.com/package/$PACKAGE_NAME"
  echo ""
else
  echo "❌ Publish cancelled"
  exit 0
fi
