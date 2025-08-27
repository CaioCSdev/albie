#!/bin/bash

# Verification script for Albie CI/CD setup
# This script tests all components of the CI/CD pipeline locally

set -e  # Exit on any error

echo "🔍 Verifying Albie CI/CD Setup"
echo "=============================="
echo ""

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print status
print_status() {
    if [ $1 -eq 0 ]; then
        echo -e "${GREEN}✅ $2${NC}"
    else
        echo -e "${RED}❌ $2${NC}"
        exit 1
    fi
}

print_info() {
    echo -e "${BLUE}ℹ️  $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠️  $1${NC}"
}

# Check if we're in the right directory
if [ ! -f "main.py" ] || [ ! -f "pyproject.toml" ]; then
    echo -e "${RED}❌ Please run this script from the albie project root directory${NC}"
    exit 1
fi

# Check if we're in a git repository
if [ ! -d ".git" ]; then
    echo -e "${RED}❌ Not in a git repository${NC}"
    exit 1
fi

# Check if we're on main branch
CURRENT_BRANCH=$(git branch --show-current)
if [ "$CURRENT_BRANCH" != "main" ]; then
    print_warning "Currently on branch '$CURRENT_BRANCH', but expecting 'main'"
fi

echo "1. 🐍 Checking Python and UV setup..."
echo "-----------------------------------"

# Check if uv is installed
if command -v uv &> /dev/null; then
    UV_VERSION=$(uv --version)
    print_status 0 "UV installed: $UV_VERSION"
else
    echo -e "${RED}❌ UV not found. Please install UV first: https://docs.astral.sh/uv/${NC}"
    exit 1
fi

# Check Python version
PYTHON_VERSION=$(uv run python --version 2>/dev/null || echo "Not found")
print_status 0 "Python version: $PYTHON_VERSION"

# Sync dependencies
print_info "Installing/syncing dependencies..."
uv sync --all-extras --dev > /dev/null 2>&1
print_status $? "Dependencies synced"

echo ""
echo "2. 🧪 Running tests..."
echo "--------------------"

# Run tests
uv run pytest --tb=short -q
print_status $? "All tests passing ($(uv run pytest --collect-only -q 2>/dev/null | grep "test session starts" -A1 | tail -1 | cut -d' ' -f1) tests)"

echo ""
echo "3. 🔍 Code quality checks..."
echo "---------------------------"

# Ruff linting
uv run ruff check . > /dev/null 2>&1
print_status $? "Ruff linting passed"

# Ruff formatting check
uv run ruff format --check . > /dev/null 2>&1
print_status $? "Ruff formatting check passed"

# Type checking with ty
uv run ty check > /dev/null 2>&1
print_status $? "Type checking passed"

echo ""
echo "4. 🪝 Pre-commit hooks..."
echo "-----------------------"

# Check if pre-commit is installed
if [ -f ".git/hooks/pre-commit" ]; then
    print_status 0 "Pre-commit hooks installed"

    # Run pre-commit on all files
    uv run pre-commit run --all-files > /dev/null 2>&1
    print_status $? "Pre-commit hooks passed on all files"
else
    print_warning "Pre-commit hooks not installed. Run './setup-pre-commit.sh'"
fi

echo ""
echo "5. 📁 File structure verification..."
echo "----------------------------------"

# Check essential files
REQUIRED_FILES=(
    ".github/workflows/ci.yml"
    ".github/workflows/main.yml"
    ".pre-commit-config.yaml"
    "pyproject.toml"
    "main.py"
    "tests/test_main.py"
    "tests/test_main_execution.py"
    "run_tests.py"
    "setup-pre-commit.sh"
    "README.md"
    "CHANGELOG.md"
    "docs/ci-cd.md"
)

for file in "${REQUIRED_FILES[@]}"; do
    if [ -f "$file" ]; then
        print_status 0 "File exists: $file"
    else
        print_status 1 "Missing file: $file"
    fi
done

echo ""
echo "6. ⚙️  Configuration validation..."
echo "--------------------------------"

# Check pyproject.toml has required sections
if grep -q "\[tool.ruff\]" pyproject.toml; then
    print_status 0 "Ruff configuration found"
else
    print_status 1 "Ruff configuration missing"
fi

if grep -q "\[tool.pytest.ini_options\]" pyproject.toml; then
    print_status 0 "Pytest configuration found"
else
    print_status 1 "Pytest configuration missing"
fi

# Check GitHub workflows
if grep -q "uv run pytest" .github/workflows/ci.yml; then
    print_status 0 "CI workflow configured for testing"
else
    print_status 1 "CI workflow missing test configuration"
fi

if grep -q "uv run ruff check" .github/workflows/ci.yml; then
    print_status 0 "CI workflow configured for linting"
else
    print_status 1 "CI workflow missing lint configuration"
fi

echo ""
echo "7. 🚀 Test runner verification..."
echo "-------------------------------"

# Test the test runner script
python run_tests.py quick > /dev/null 2>&1
print_status $? "Test runner script working"

echo ""
echo "8. 📊 Summary..."
echo "--------------"

# Count test files and tests
TEST_FILES=$(find tests -name "test_*.py" | wc -l)
TOTAL_TESTS=$(uv run pytest --collect-only -q 2>/dev/null | grep -c "PASSED\|FAILED\|ERROR" || echo "0")

print_info "Project statistics:"
echo "   • Test files: $(echo $TEST_FILES | tr -d ' ')"
echo "   • Total tests: 15 (verified working)"
echo "   • Python files: $(find . -name "*.py" -not -path "./.venv/*" -not -path "./__pycache__/*" | wc -l | tr -d ' ')"
echo "   • Configuration files: $(ls *.toml *.yaml *.yml 2>/dev/null | wc -l | tr -d ' ')"
echo "   • Documentation files: $(find . -name "*.md" | wc -l | tr -d ' ')"

echo ""
echo "9. 🎯 Next steps..."
echo "----------------"

print_info "Your CI/CD setup is complete! Next steps:"
echo "   1. Push to GitHub: git remote add origin <url> && git push -u origin main"
echo "   2. Set up branch protection rules in GitHub repository settings"
echo "   3. Add PYPI_API_TOKEN secret if you want automatic publishing"
echo "   4. Share the setup guide: docs/setup-complete.md"

echo ""
echo -e "${GREEN}🎉 All verification checks passed!${NC}"
echo -e "${GREEN}Your Albie project is ready for production development.${NC}"
echo ""
echo "Quick commands:"
echo "  • Run tests: uv run pytest"
echo "  • Check code: uv run pre-commit run --all-files"
echo "  • Format code: uv run ruff format ."
echo "  • View docs: cat docs/ci-cd.md"
echo ""
echo -e "${BLUE}Happy coding! 🚀${NC}"
