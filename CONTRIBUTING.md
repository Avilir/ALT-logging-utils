# Contributing to ALT-logging-utils

Thank you for your interest in contributing to ALT-logging-utils! This document provides guidelines and instructions for contributing.

## Code of Conduct

By participating in this project, you agree to abide by our code of conduct: be respectful, inclusive, and constructive in all interactions.

## How to Contribute

### Reporting Issues

1. Check existing issues to avoid duplicates
2. Use issue templates when available
3. Provide clear, detailed information:
   - Python version
   - ALT-logging-utils version
   - Minimal reproducible example
   - Expected vs actual behavior
   - Error messages/tracebacks

### Submitting Changes

1. **Fork the Repository**
   ```bash
   git clone https://github.com/Avilir/ALT-logging-utils.git
   cd ALT-logging-utils
   ```

2. **Create a Feature Branch**
   ```bash
   git checkout -b feature/your-feature-name
   # or
   git checkout -b fix/issue-description
   ```

3. **Set Up Development Environment**
   ```bash
   make setup
   # or
   ./scripts/setup_dev.sh
   ```

4. **Make Your Changes**
   - Follow existing code style
   - Add/update tests as needed
   - Update documentation if applicable
   - Keep commits focused and atomic
   - Ensure no external dependencies are added (this is a zero-dependency package)

5. **Run Quality Checks**
   ```bash
   make all  # Runs lint, format, type-check, and tests
   ```

6. **Commit Your Changes**
   ```bash
   git add .
   git commit -m "feat: add new feature X

   - Detailed description of what changed
   - Why the change was made
   - Any breaking changes or migration notes"
   ```

   Follow [Conventional Commits](https://www.conventionalcommits.org/):
   - `feat:` New features
   - `fix:` Bug fixes
   - `docs:` Documentation changes
   - `test:` Test additions/changes
   - `refactor:` Code refactoring
   - `chore:` Maintenance tasks

7. **Push and Create Pull Request**
   ```bash
   git push origin feature/your-feature-name
   ```
   Then create a PR on GitHub.

## Pull Request Guidelines

### PR Requirements

- **Title**: Clear, descriptive title following conventional commits
- **Description**: 
  - What changes were made
  - Why they were made
  - Link to related issues
  - Breaking changes (if any)
- **Tests**: All tests must pass
- **Coverage**: Maintain 100% code coverage
- **Lint**: No linting errors (`make lint`)
- **Type Check**: No mypy errors (`make type-check`)
- **Documentation**: Update relevant docs

### PR Process

1. Create PR against `main` branch
2. Ensure all checks pass
3. Wait for code review
4. Address feedback
5. Maintainer will merge when approved

## Development Guidelines

### Code Style

- Follow PEP 8
- Use type hints for all functions
- Maximum line length: 88 characters (Black default)
- Use descriptive variable names
- Add docstrings to all public functions using Google style

### Testing

- Write tests for new features
- Maintain 100% test coverage
- Use pytest for testing
- Mock logger instances in tests
- Test edge cases and error conditions

Example test:
```python
def test_log_separator_custom_char():
    """Test log_separator with custom character."""
    mock_logger = MagicMock()
    
    log_separator(mock_logger, separator_char="*")
    
    mock_logger.info.assert_called_once()
    args = mock_logger.info.call_args[0]
    assert "*" * LOG_SEPARATOR_LENGTH in args[0]
```

### Documentation

- Update docstrings for API changes
- Update README for new features
- Update CHANGELOG.md for all changes
- Include usage examples in docstrings

### Package-Specific Guidelines

Since ALT-logging-utils is a zero-dependency package:
- **DO NOT** add any external dependencies
- Use only Python standard library
- Accept logger instances as parameters (don't create them)
- Keep functions generic and reusable
- Use constants for formatting values

## Project Structure

```
ALT-logging-utils/
├── src/alt_logging_utils/  # Source code
│   ├── __init__.py        # Package initialization and exports
│   ├── core.py            # Core logging functions
│   ├── constants.py       # Package constants
│   ├── exceptions.py      # Custom exceptions (if needed)
│   └── py.typed           # Type hint marker
├── tests/                 # Test suite
├── scripts/               # Development scripts
├── docs/                  # Documentation
└── .github/               # GitHub configuration
```

## Getting Help

- Check the [README](https://github.com/avilayani/ALT-logging-utils/blob/main/README.md)
- Review existing [Issues](https://github.com/avilayani/ALT-logging-utils/issues)
- Ask questions in issue discussions

## Recognition

Contributors will be recognized in:
- GitHub contributors page
- Release notes
- Project documentation

Thank you for contributing to ALT-logging-utils!
