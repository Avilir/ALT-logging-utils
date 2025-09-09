#!/bin/bash
#
# Script to test ALT-logging-utils installation from PyPI or TestPyPI
# Usage: ./test_install.sh [test|prod]
#

set -e  # Exit on error

# Source common utilities
source "$(dirname "$0")/common_utils.sh"

# Package name
# Note: PyPI package name uses hyphens, but the wheel/module uses underscores
PACKAGE_NAME="alt-logging-utils"  # PyPI normalized name

# Function to display usage
usage() {
    echo "Usage: $0 [test|prod]"
    echo ""
    echo "Test package installation from PyPI or TestPyPI"
    echo ""
    echo "Arguments:"
    echo "  test - Install from TestPyPI (default)"
    echo "  prod - Install from PyPI (production)"
    exit 1
}

# Function to create test environment
create_test_environment() {
    local test_dir=$1
    
    success "Creating fresh virtual environment..."
    python3 -m venv test_venv
    source test_venv/bin/activate
    
    # Upgrade pip
    pip install --upgrade pip
}

# Function to install package
install_package() {
    local target=$1
    
    if [ "$target" = "test" ]; then
        warning "Installing from TestPyPI..."
        pip install --index-url https://test.pypi.org/simple/ --extra-index-url https://pypi.org/simple/ "$PACKAGE_NAME"
    else
        warning "Installing from PyPI..."
        pip install "$PACKAGE_NAME"
    fi
    
    # Show installed version
    success "Installed version:"
    pip show "$PACKAGE_NAME"
}

# Function to create and run test script
run_functionality_tests() {
    info "Creating test script..."
    
    cat > test_package.py << 'EOF'
#!/usr/bin/env python3
"""Test ALT-logging-utils package functionality."""

import sys
import logging
from io import StringIO

try:
    # Test imports
    print("Testing imports...")
    import alt_logging_utils
    from alt_logging_utils import __version__
    print(f"✓ Successfully imported alt_logging_utils version {__version__}")
    
    # Test all main function imports
    print("\nTesting function imports...")
    from alt_logging_utils import (
        log_initialization,
        log_configuration,
        log_test_start,
        log_test_end,
        log_saved_file,
        log_found_file,
        log_file_operation_error,
        log_error_with_context,
        log_operation_status,
        log_collection_completed,
        log_debug_value,
        # Constants
        LOG_SEPARATOR_LENGTH,
        LOG_SEPARATOR_CHAR,
        LOG_SUBSEPARATOR_CHAR,
        # Exceptions
        ALTLoggingUtilsError,
        ConfigurationError,
        ValidationError,
        LoggerError,
        FormattingError
    )
    print("✓ All functions and constants imported successfully")
    
    # Test basic functionality
    print("\nTesting basic functionality...")
    
    # Create a test logger with string capture
    stream = StringIO()
    handler = logging.StreamHandler(stream)
    handler.setLevel(logging.DEBUG)
    logger = logging.getLogger("test")
    logger.setLevel(logging.DEBUG)
    logger.addHandler(handler)
    
    # Test log_initialization (correct usage: component and optional details string)
    log_initialization(logger, "TestApp", "Version 1.0.0 in test environment")
    output = stream.getvalue()
    assert "Initialized TestApp" in output
    assert "Version 1.0.0" in output
    print("✓ log_initialization works")
    
    # Test log_operation_status
    stream.truncate(0)
    stream.seek(0)
    log_operation_status(logger, "Test Operation", "started")
    output = stream.getvalue()
    assert "Test Operation" in output
    assert "started" in output
    print("✓ log_operation_status works")
    
    # Test log_test_start/end
    stream.truncate(0)
    stream.seek(0)
    log_test_start(logger, "test_example", "TestClass")
    log_test_end(logger, "test_example")
    output = stream.getvalue()
    assert "Starting test: test_example" in output
    assert "Completed test: test_example" in output
    print("✓ log_test_start/end works")
    
    # Test log_error_with_context
    stream.truncate(0)
    stream.seek(0)
    try:
        raise ValueError("Test error")
    except Exception as e:
        log_error_with_context(logger, e, "Processing test data", test_id=123)
    output = stream.getvalue()
    assert "Test error" in output
    assert "Processing test data" in output
    print("✓ log_error_with_context works")
    
    # Test log_saved_file
    stream.truncate(0)
    stream.seek(0)
    from pathlib import Path
    log_saved_file(logger, "test file", Path("test_file.txt"))
    output = stream.getvalue()
    assert "test_file.txt" in output
    print("✓ log_saved_file works")
    
    # Test log_configuration
    stream.truncate(0)
    stream.seek(0)
    log_configuration(logger, "TestApp", debug=True, port=8080)
    output = stream.getvalue()
    assert "TestApp configured" in output
    print("✓ log_configuration works")
    
    # Test constants
    assert LOG_SEPARATOR_LENGTH == 60
    assert LOG_SEPARATOR_CHAR == "="
    assert LOG_SUBSEPARATOR_CHAR == "-"
    print("✓ Constants are accessible")
    
    # Test exceptions
    try:
        raise ALTLoggingUtilsError("Test exception")
    except ALTLoggingUtilsError as e:
        assert str(e) == "Test exception"
    print("✓ Custom exceptions work")
    
    # Test module structure
    print("\nTesting module structure...")
    assert hasattr(alt_logging_utils, 'core')
    assert hasattr(alt_logging_utils, 'exceptions')
    assert hasattr(alt_logging_utils, 'constants')
    print("✓ All modules present")
    
    print("\n" + "="*50)
    print("✅ All tests passed! ALT-logging-utils is working correctly.")
    print("="*50)
    
except Exception as e:
    print(f"\n❌ Test failed: {e}")
    import traceback
    traceback.print_exc()
    sys.exit(1)
EOF
    
    info "Running functionality tests..."
    python test_package.py
}

# Main function
main() {
    # Default to test PyPI
    local target=${1:-test}
    
    # Validate target
    if [ "$target" != "test" ] && [ "$target" != "prod" ]; then
        error "Invalid target '$target'. Use 'test' or 'prod'"
        usage
    fi
    
    # Create temporary directory for testing
    local test_dir=$(mktemp -d -t ${PACKAGE_NAME}-test-XXXXXX)
    success "Creating test environment in: $test_dir"
    
    # Change to test directory
    cd "$test_dir"
    
    # Create and activate virtual environment
    create_test_environment "$test_dir"
    
    # Install package
    install_package "$target"
    
    # Run tests
    run_functionality_tests
    
    # Cleanup
    deactivate
    cd ..
    rm -rf "$test_dir"
    
    success "✓ Test completed successfully!"
}

# Run main function
main "$@"
