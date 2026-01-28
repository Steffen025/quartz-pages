#!/bin/bash
# Build script for multi-project Quartz setup
# Usage: ./build.sh <project-name>
# Example: ./build.sh koerting-analyse

set -e

PROJECT=$1

if [ -z "$PROJECT" ]; then
    echo "Usage: ./build.sh <project-name>"
    echo "Available projects:"
    ls -1 projects/
    exit 1
fi

PROJECT_DIR="projects/$PROJECT"

if [ ! -d "$PROJECT_DIR" ]; then
    echo "Error: Project '$PROJECT' not found in projects/"
    exit 1
fi

echo "🔨 Building project: $PROJECT"

# Clear content folder
rm -rf content/*

# Copy project content
if [ -d "$PROJECT_DIR/content" ]; then
    cp -r "$PROJECT_DIR/content/"* content/
fi

# Copy index if exists
if [ -f "$PROJECT_DIR/index.md" ]; then
    cp "$PROJECT_DIR/index.md" content/
fi

# Copy custom config if exists
if [ -f "$PROJECT_DIR/quartz.config.ts" ]; then
    cp "$PROJECT_DIR/quartz.config.ts" quartz.config.ts
fi

echo "📦 Content copied, running Quartz build..."

# Build
npx quartz build

echo "✅ Build complete! Output in public/"
