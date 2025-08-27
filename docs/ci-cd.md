# CI/CD Documentation

This document describes the Continuous Integration and Continuous Deployment (CI/CD) setup for the Albie project.

## Overview

The Albie project uses a comprehensive CI/CD pipeline that includes:

- **Pre-commit hooks** for local development quality checks
- **GitHub Actions workflows** for automated testing and deployment
- **Code quality tools**: Ruff (linting/formatting) and Ty (type checking)
- **Automated testing** with pytest
- **Security scanning** and dependency checks

## Pre-commit Hooks

Pre-commit hooks run automatically before each commit to ensure code quality.

### Setup

1. **Automatic setup** (recommended):
   ```bash
   ./setup-pre-commit.sh
   ```

2. **Manual setup**:
   ```bash
   uv sync --all-extras --dev
   uv run pre-commit install
   ```

### What runs on each commit:

1. **Basic file checks**:
   - Trim trailing whitespace
   - Fix end of files
   - Check YAML syntax
   - Check for large files
   - Validate TOML syntax

2. **Code quality**:
   - **Ruff lint**: Code linting with auto-fixes
   - **Ruff format**: Code formatting
   - **Ty check**: Type checking

### Manual execution:

```bash
# Run all hooks on all files
uv run pre-commit run --all-files

# Run specific hook
uv run pre-commit run ruff

# Skip hooks for emergency commit
git commit --no-verify
```

## GitHub Actions Workflows

### CI Workflow (`.github/workflows/ci.yml`)

**Triggers**: Pull requests and pushes to any branch

**Jobs**:

1. **lint-and-format**:
   - Runs ruff check and format verification
   - Performs type checking with ty
   - Must pass before tests run

2. **test**:
   - Runs full test suite with pytest
   - Attempts coverage reporting (if pytest-cov available)
   - Runs on Ubuntu latest

3. **build**:
   - Builds the package using uv
   - Uploads build artifacts
   - Only runs if lint and test jobs pass

### Main Branch Workflow (`.github/workflows/main.yml`)

**Triggers**:
- Pushes to `main` branch
- Published releases

**Jobs**:

1. **lint-and-format**: Same as CI workflow
2. **test**: Enhanced with coverage upload to Codecov
3. **build-and-release**:
   - Builds and publishes to PyPI on releases
   - Requires `PYPI_API_TOKEN` secret
4. **security-scan**:
   - Runs safety checks for vulnerable dependencies
   - Runs bandit for security issues

## Code Quality Tools

### Ruff Configuration

Location: `pyproject.toml` under `[tool.ruff]`

**Features**:
- Line length: 88 characters
- Target Python 3.13+
- Comprehensive rule set including:
  - Code style (E, W)
  - Import sorting (I)
  - Security checks (S)
  - Performance (B, C4)
  - Modern Python patterns (UP)

**Per-file ignores**:
- Tests can use `assert` statements
- `run_tests.py` can use print statements

### Ty Type Checking

Location: `pyproject.toml` under `[tool.ty]`

**Note**: Ty is pre-release software. Configuration is minimal to avoid compatibility issues.

### Pytest Configuration

Location: `pyproject.toml` under `[tool.pytest.ini_options]`

**Features**:
- Strict mode enabled
- Custom markers for slow and integration tests
- Automatic test discovery in `tests/` directory

## Branch Strategy

- **Main branch**: `main` (renamed from `master`)
- **Feature branches**: Create from `main`, merge via PR
- **Protection**: Main branch should be protected in GitHub

## Secrets and Environment Variables

### Required GitHub Secrets:

- `PYPI_API_TOKEN`: For publishing to PyPI (optional, only if you want automatic publishing)

### Environment Variables:

- `UV_PUBLISH_TOKEN`: Set from `PYPI_API_TOKEN` secret during release workflow

## Local Development Workflow

1. **Clone and setup**:
   ```bash
   git clone <repository-url>
   cd albie
   ./setup-pre-commit.sh
   ```

2. **Make changes**:
   ```bash
   # Edit code
   # Pre-commit hooks run automatically on commit
   git add .
   git commit -m "Your changes"
   ```

3. **Run tests manually**:
   ```bash
   uv run pytest
   # or use the test runner
   python run_tests.py all
   ```

4. **Push changes**:
   ```bash
   git push origin feature-branch-name
   # Create PR on GitHub
   ```

## Troubleshooting

### Pre-commit Hook Failures

1. **Ruff issues**: Usually auto-fixed, just commit again
2. **Type check failures**: Fix the type annotations
3. **Test failures**: Fix the failing tests

### CI Failures

1. **Check the specific job that failed**
2. **Common issues**:
   - Dependency conflicts: Check `uv.lock`
   - Test failures: Run tests locally first
   - Linting: Run pre-commit hooks locally

### Skipping Checks (Emergency Only)

```bash
# Skip pre-commit hooks
git commit --no-verify

# Skip CI (add to commit message)
git commit -m "urgent fix [skip ci]"
```

## Maintenance

### Updating Dependencies

```bash
# Update all dependencies
uv sync --upgrade

# Update pre-commit hooks
uv run pre-commit autoupgrade
```

### Adding New Tools

1. Add to `pyproject.toml` dev dependencies
2. Configure in `pyproject.toml` if needed
3. Add to `.pre-commit-config.yaml` if it should run on commit
4. Add to GitHub workflows if it should run in CI

## Performance

### CI Performance Tips

- **Caching**: UV cache is enabled in workflows
- **Parallel jobs**: Linting and testing run in parallel
- **Fail fast**: Jobs fail quickly on first error

### Local Performance

- **Pre-commit caching**: Hooks are cached after first run
- **UV caching**: Dependencies are cached
- **Selective running**: Use specific test commands for faster feedback

## Security

### What's Checked

- **Bandit**: Security linting for Python code
- **Safety**: Known vulnerabilities in dependencies
- **Ruff security rules**: Common security anti-patterns

### Best Practices

- Keep dependencies updated
- Review security warnings carefully
- Use `--no-verify` sparingly and only for emergencies
- Regularly update pre-commit hook versions

## Release Process

1. **Create a release** on GitHub
2. **Automatic workflow** will:
   - Run all quality checks
   - Build the package
   - Publish to PyPI (if configured)
   - Upload release artifacts

## Getting Help

- **Local issues**: Check this documentation and tool-specific docs
- **CI issues**: Check GitHub Actions logs
- **Tool-specific help**:
  - Ruff: https://docs.astral.sh/ruff/
  - Ty: https://github.com/pytorch/pytorch/tree/main/tools/ty
  - Pre-commit: https://pre-commit.com/
  - UV: https://docs.astral.sh/uv/
