# Albie

A Textual TUI application to help axons thrive.

[![CI](https://github.com/your-username/albie/actions/workflows/ci.yml/badge.svg)](https://github.com/your-username/albie/actions/workflows/ci.yml)
[![Main Branch](https://github.com/your-username/albie/actions/workflows/main.yml/badge.svg)](https://github.com/your-username/albie/actions/workflows/main.yml)
[![Python 3.13+](https://img.shields.io/badge/python-3.13+-blue.svg)](https://www.python.org/downloads/)
[![Code style: Ruff](https://img.shields.io/endpoint?url=https://raw.githubusercontent.com/astral-sh/ruff/main/assets/badge/v2.json)](https://github.com/astral-sh/ruff)

## Features

- **Terminal User Interface**: Built with [Textual](https://textual.textualize.io/) for a rich TUI experience
- **Dark/Light Mode**: Toggle between themes with `d` key
- **Modern Python**: Uses Python 3.13+ with type hints and modern patterns
- **Comprehensive Testing**: Full test suite with pytest
- **Quality Assurance**: Automated linting, formatting, and type checking

## Quick Start

### Prerequisites

- Python 3.13+
- [uv](https://docs.astral.sh/uv/) (recommended) or pip

### Installation

```bash
# Clone the repository
git clone https://github.com/your-username/albie.git
cd albie

# Install with uv (recommended)
uv sync --all-extras

# Or install with pip
pip install -e .
```

### Running the Application

```bash
# With uv
uv run python main.py

# Or directly
python main.py
```

### Key Bindings

- `d` - Toggle between dark and light themes
- `q` - Quit the application

## Development

### Setup Development Environment

```bash
# Install development dependencies and pre-commit hooks
./setup-pre-commit.sh
```

This will:
- Install all dependencies including dev tools
- Set up pre-commit hooks for code quality
- Run initial quality checks

### Running Tests

```bash
# Run all tests
uv run pytest

# Run with verbose output
uv run pytest -v

# Use the test runner script
python run_tests.py all
```

Available test runner commands:
- `all` - Run all tests
- `verbose` - Run with verbose output
- `main` - Run only main.py tests
- `execution` - Run only execution tests
- `quick` - Run with minimal output
- `coverage` - Run with coverage (if available)

### Code Quality

This project uses several tools to maintain code quality:

#### Ruff (Linting & Formatting)
```bash
# Check code
uv run ruff check .

# Format code
uv run ruff format .

# Fix issues automatically
uv run ruff check --fix .
```

#### Type Checking with Ty
```bash
# Run type checks
uv run ty check
```

#### Pre-commit Hooks
Pre-commit hooks run automatically on each commit and include:
- Code formatting with Ruff
- Linting with Ruff
- Type checking with Ty
- Basic file checks (trailing whitespace, YAML syntax, etc.)

```bash
# Run hooks manually
uv run pre-commit run --all-files

# Update hooks
uv run pre-commit autoupgrade
```

## CI/CD

The project includes a comprehensive CI/CD pipeline using GitHub Actions:

### Continuous Integration
- **Linting & Formatting**: Ruff checks and formatting verification
- **Type Checking**: Ty type checking
- **Testing**: Full pytest test suite
- **Building**: Package building and artifact upload

### Main Branch Pipeline
- All CI checks plus:
- **Security Scanning**: Dependency vulnerability checks
- **Coverage Reporting**: Test coverage analysis
- **Release Publishing**: Automatic PyPI publishing on releases

### Branch Strategy
- **Main branch**: `main` (protected)
- **Feature branches**: Create from `main`, merge via pull request
- **All commits**: Run through CI checks

See [CI/CD Documentation](docs/ci-cd.md) for detailed information.

## Project Structure

```
albie/
├── .github/workflows/          # GitHub Actions workflows
│   ├── ci.yml                 # CI pipeline
│   └── main.yml               # Main branch pipeline
├── docs/                      # Documentation
│   └── ci-cd.md              # CI/CD documentation
├── tests/                     # Test suite
│   ├── test_main.py          # Main application tests
│   └── test_main_execution.py # Execution tests
├── .pre-commit-config.yaml   # Pre-commit configuration
├── main.py                   # Main application
├── pyproject.toml            # Project configuration
├── run_tests.py              # Test runner script
├── setup-pre-commit.sh       # Pre-commit setup script
└── uv.lock                   # Dependency lock file
```

## Configuration

### Project Configuration (`pyproject.toml`)

The project configuration includes:
- **Dependencies**: Core and development dependencies
- **Ruff**: Linting and formatting rules
- **Pytest**: Test configuration and markers
- **Ty**: Type checking configuration

### Ruff Configuration

- Line length: 88 characters
- Target Python 3.13+
- Comprehensive rule set for code quality and security
- Per-file ignores for tests and scripts

## Contributing

1. **Fork the repository** on GitHub
2. **Create a feature branch** from `main`
3. **Make your changes** with appropriate tests
4. **Run quality checks** locally:
   ```bash
   uv run pre-commit run --all-files
   uv run pytest
   ```
5. **Commit your changes** (pre-commit hooks will run)
6. **Push to your fork** and create a pull request

### Contribution Guidelines

- Follow the existing code style (enforced by Ruff)
- Add tests for new functionality
- Update documentation as needed
- Ensure all CI checks pass
- Write clear commit messages

## Dependencies

### Runtime Dependencies
- **textual**: TUI framework
- **textual-dev**: Development tools for Textual
- **pydantic**: Data validation and settings

### Development Dependencies
- **pytest**: Testing framework
- **ruff**: Linting and formatting
- **ty**: Type checking
- **pre-commit**: Git hooks management

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Changelog

See [CHANGELOG.md](CHANGELOG.md) for version history and changes.

## Support

- **Issues**: Report bugs or request features via [GitHub Issues](https://github.com/your-username/albie/issues)
- **Discussions**: Ask questions via [GitHub Discussions](https://github.com/your-username/albie/discussions)
- **CI/CD Help**: See [CI/CD Documentation](docs/ci-cd.md)

## Acknowledgments

- Built with [Textual](https://textual.textualize.io/) by Textualize
- Package management with [uv](https://docs.astral.sh/uv/) by Astral
- Code quality with [Ruff](https://docs.astral.sh/ruff/) by Astral
- Type checking with [Ty](https://github.com/pytorch/pytorch/tree/main/tools/ty) by PyTorch team
