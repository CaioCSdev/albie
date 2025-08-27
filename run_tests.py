#!/usr/bin/env python3
"""
Test runner script for Albie using uv.

This script provides a convenient way to run tests with different options.
"""

import subprocess
import sys
from pathlib import Path


def run_command(cmd: list[str]) -> int:
    """Run a command and return the exit code."""
    print(f"Running: {' '.join(cmd)}")
    result = subprocess.run(cmd, cwd=Path(__file__).parent, check=False)  # noqa: S603
    return result.returncode


def main():
    """Main test runner function."""
    if len(sys.argv) < 2:
        print("Usage: python run_tests.py [command]")
        print("\nAvailable commands:")
        print("  all       - Run all tests")
        print("  verbose   - Run all tests with verbose output")
        print("  main      - Run only main.py tests")
        print("  execution - Run only execution tests")
        print("  quick     - Run tests with minimal output")
        print("  watch     - Run tests and watch for changes")
        print("  coverage  - Run tests with coverage (if available)")
        sys.exit(1)

    command = sys.argv[1].lower()

    if command == "all":
        exit_code = run_command(["uv", "run", "pytest", "-v"])

    elif command == "verbose":
        exit_code = run_command(["uv", "run", "pytest", "-v", "--tb=short"])

    elif command == "main":
        exit_code = run_command(["uv", "run", "pytest", "tests/test_main.py", "-v"])

    elif command == "execution":
        exit_code = run_command(
            ["uv", "run", "pytest", "tests/test_main_execution.py", "-v"]
        )

    elif command == "quick":
        exit_code = run_command(["uv", "run", "pytest", "--tb=line", "-q"])

    elif command == "watch":
        exit_code = run_command(["uv", "run", "pytest", "--lf", "-x"])

    elif command == "coverage":
        # Try to run with coverage, fall back to regular tests if not available
        try:
            exit_code = run_command(
                ["uv", "run", "pytest", "--cov=.", "--cov-report=term-missing"]
            )
        except FileNotFoundError:
            print("Coverage not available, running regular tests...")
            exit_code = run_command(["uv", "run", "pytest", "-v"])

    else:
        print(f"Unknown command: {command}")
        sys.exit(1)

    sys.exit(exit_code)


if __name__ == "__main__":
    main()
