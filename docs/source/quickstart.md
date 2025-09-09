# Quick Start Guide

## Basic Usage

ALT-logging-utils provides standardized logging functions that work with any Python logger instance.

### Setting Up Your Logger

First, set up a basic Python logger:

```python
import logging
import sys

# Configure basic logging
logging.basicConfig(
    level=logging.INFO,
    format='%(asctime)s - %(name)s - %(levelname)s - %(message)s',
    handlers=[logging.StreamHandler(sys.stdout)]
)

logger = logging.getLogger(__name__)
```

### Using Logging Functions

Import the functions you need:

```python
from alt_logging_utils import (
    log_initialization,
    log_test_start,
    log_test_end,
    log_saved_file,
    log_error_with_context
)
```

### Common Use Cases

#### Application Initialization

```python
log_initialization(logger, "MyApp", version="1.0.0", env="production")
# Output: ========== Initializing MyApp ==========
#         Version: 1.0.0
#         Environment: production
```

#### Test Logging

```python
def test_user_creation():
    log_test_start(logger, "test_user_creation")
    
    try:
        # Your test code here
        user = create_user("john@example.com")
        assert user.email == "john@example.com"
        
        log_test_end(logger, "test_user_creation", success=True)
    except Exception as e:
        log_test_end(logger, "test_user_creation", success=False)
        raise
```

#### File Operations

```python
def save_report(data, filepath):
    # Save the file
    with open(filepath, 'w') as f:
        f.write(data)
    
    # Log the operation
    log_saved_file(logger, filepath, size=len(data))
```

#### Error Handling with Context

```python
def process_order(order_id, user_id):
    try:
        # Process the order
        order = get_order(order_id)
        process_payment(order)
    except Exception as e:
        context = {
            "order_id": order_id,
            "user_id": user_id,
            "timestamp": datetime.now().isoformat()
        }
        log_error_with_context(logger, e, context)
        raise
```

### Complete Example

Here's a complete example showing multiple logging functions in action:

```python
import logging
import sys
from pathlib import Path
from alt_logging_utils import (
    log_initialization,
    log_configuration,
    log_operation_status,
    log_collection_completed,
    log_saved_file,
    log_error_with_context
)

# Set up logging
logging.basicConfig(level=logging.INFO)
logger = logging.getLogger("data_processor")

def main():
    # Initialize application
    log_initialization(logger, "DataProcessor", version="2.0.0")
    
    # Log configuration
    config = {
        "input_dir": "/data/input",
        "output_dir": "/data/output",
        "batch_size": 100
    }
    log_configuration(logger, config)
    
    try:
        # Process data
        log_operation_status(logger, "Data Loading", "started")
        data = load_data()
        log_operation_status(logger, "Data Loading", "completed", 
                           details=f"Loaded {len(data)} records")
        
        # Process records
        processed = []
        for record in data:
            processed.append(process_record(record))
        
        log_collection_completed(logger, "Record Processing", 
                                count=len(processed))
        
        # Save results
        output_file = Path("/data/output/results.json")
        save_results(processed, output_file)
        log_saved_file(logger, output_file)
        
    except Exception as e:
        context = {
            "stage": "data_processing",
            "records_processed": len(processed) if 'processed' in locals() else 0
        }
        log_error_with_context(logger, e, context)
        raise

if __name__ == "__main__":
    main()
```

## Best Practices

1. **Always pass logger instances** - Don't create loggers inside the utility functions
2. **Use appropriate log levels** - The functions use INFO, ERROR, and DEBUG appropriately
3. **Provide context** - Use the context parameter in error logging for better debugging
4. **Be consistent** - Use the same logging functions across your project for uniformity
