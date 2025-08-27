#!/bin/bash

# Setup script for pre-commit hooks in Albie project
# This script installs and configures pre-commit hooks for the project

set -e  # Exit on any error

echo "🚀 Setting up pre-commit hooks for Albie..."

# Check if we're in a git repository
if [ ! -d ".git" ]; then
    echo "❌ Error: Not in a git repository. Please run this script from the project root."
    exit 1
fi

# Check if uv is installed
if ! command -v uv &> /dev/null; then
    echo "❌ Error: uv is not installed. Please install uv first."
    echo "   Visit: https://docs.astral.sh/uv/getting-started/installation/"
    exit 1
fi

# Install dev dependencies (including pre-commit)
echo "📦 Installing dev dependencies..."
uv sync --all-extras --dev

# Install pre-commit hooks
echo "🔧 Installing pre-commit hooks..."
uv run pre-commit install

# Run pre-commit on all files to test the setup
echo "🧪 Testing pre-commit hooks on all files..."
uv run pre-commit run --all-files

echo ""
echo "✅ Pre-commit hooks have been successfully installed!"
echo ""
echo "📝 What happens now:"
echo "   • Hooks will run automatically on every commit"
echo "   • Ruff will check and format your code"
echo "   • Type checking will run with ty"
echo "   • Basic file checks will be performed"
echo ""
echo "🔧 Useful commands:"
echo "   • Run hooks manually: uv run pre-commit run --all-files"
echo "   • Update hooks: uv run pre-commit autoupdate"
echo "   • Skip hooks for a commit: git commit --no-verify"
echo ""
echo "🎉 Happy coding!"
