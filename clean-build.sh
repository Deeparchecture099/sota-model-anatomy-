
#!/bin/bash

set -e  # stop if any command fails



echo "🧹 Cleaning old build..."

rm -rf _site .quarto _freeze

find . -type d -name "*_cache" -prune -exec rm -rf {} +



echo "⚙️ Rendering site..."

quarto render --cache



echo "🚀 Publishing to GitHub Pages..."

quarto publish gh-pages



echo "✅ Build and deployment complete!"

