# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.1.0] - 2025-01-08

### Added
- Initial release of ALT-logging-utils
- Core logging utility functions:
  - `log_test_start` and `log_test_end` for test execution logging
  - `log_saved_file` and `log_found_file` for file operation logging
  - `log_file_operation_error` for file error logging
  - `log_initialization` and `log_configuration` for component lifecycle
  - `log_error_with_context` for rich error logging
  - `log_operation_status` with automatic level selection
  - `log_collection_completed` for collection operations
  - `log_debug_value` for debug value logging
- Formatting constants (LOG_SEPARATOR_LENGTH, LOG_SEPARATOR_CHAR, LOG_SUBSEPARATOR_CHAR)
- Type hints for all functions
- Comprehensive test suite
- Documentation and examples
