#!/bin/bash

echo "🚀 Deploying Joseph Chima Okeoma Portfolio to GitHub Pages"

# Check if we're in the right directory
if [ ! -f "package.json" ]; then
    echo "❌ Error: package.json not found. Please run this script from project root."
    exit 1
fi

# Install dependencies if needed
if [ ! -d "node_modules" ]; then
    echo "📦 Installing dependencies..."
    npm install
fi

# Run type checking
echo "🔍 Running type check..."
npm run type-check

# Run linting
echo "🧹 Running linter..."
npm run lint

# Build for GitHub Pages
echo "🏗️ Building project for GitHub Pages..."
NODE_ENV=production npm run build

# Check if build was successful
if [ $? -eq 0 ]; then
    echo "✅ Build successful!"
    
    # Check for static files in .next directory
    STATIC_DIR=".next/standalone/.next/server/app"
    
    if [ -d "$STATIC_DIR" ]; then
        echo "📤 Found static files in: $STATIC_DIR"
        
        # Create a temporary directory for GitHub Pages
        TEMP_DIR="temp-github-pages"
        mkdir -p "$TEMP_DIR"
        
        # Copy all static files to temp directory
        cp -r "$STATIC_DIR"/* "$TEMP_DIR/"
        
        # Add a .nojekyll file to tell GitHub Pages not to use Jekyll
        touch "$TEMP_DIR/.nojekyll"
        
        echo "📁 Files prepared for GitHub Pages deployment"
        echo ""
        echo "📋 Next steps:"
        echo "1. Add all files to Git:"
        echo "   git add ."
        echo "   git commit -m 'Deploy portfolio to GitHub Pages'"
        echo "   git push origin main"
        echo ""
        echo "2. Enable GitHub Pages in repository settings:"
        echo "   - Go to Settings → Pages"
        echo "   - Source: Deploy from a branch"
        echo "   - Branch: main"
        echo "   - Folder: /root"
        echo ""
        echo "🌐 Your portfolio will be available at:"
        echo "   https://yourusername.github.io/joseph-chima-okeoma-portfolio"
        echo ""
        echo "⏱️ Please wait 2-5 minutes for GitHub Pages to update..."
        
        # List files in temp directory
        echo "📁 Files ready for deployment:"
        ls -la "$TEMP_DIR/"
        
        # Clean up temp directory
        # rm -rf "$TEMP_DIR"
        
    else
        echo "❌ Build failed - static directory not found"
        echo "Looking for output in..."
        find . -name "*.html" -o -name "out" -o -name "static" | head -5
        exit 1
    fi
else
    echo "❌ Build failed. Please fix the errors above."
    exit 1
fi