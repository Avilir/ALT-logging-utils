# Installation

## Requirements

ALT-logging-utils requires Python 3.8 or higher. The package has zero runtime dependencies and uses only the Python standard library.

## Install from PyPI

The simplest way to install ALT-logging-utils is using pip:

```bash
pip install ALT-logging-utils
```

## Install from Source

To install the latest development version from GitHub:

```bash
git clone https://github.com/avilayani/ALT-logging-utils.git
cd ALT-logging-utils
pip install -e .
```

## Development Installation

If you want to contribute to ALT-logging-utils, install it with development dependencies:

```bash
git clone https://github.com/avilayani/ALT-logging-utils.git
cd ALT-logging-utils
pip install -e ".[dev]"
```

This will install additional tools for testing, linting, and documentation:
- pytest for testing
- mypy for type checking
- ruff for linting and formatting
- pre-commit for git hooks
- build and twine for packaging

## Verify Installation

To verify the installation, you can import the package in Python:

```python
import alt_logging_utils
print(alt_logging_utils.__version__)
```

Or check available functions:

```python
from alt_logging_utils import log_initialization
import logging

logger = logging.getLogger(__name__)
log_initialization(logger, "TestApp")
