# Examples

This page provides comprehensive examples of using ALT-logging-utils in various scenarios.

## Web Application Example

```python
import logging
from flask import Flask, request
from alt_logging_utils import (
    log_initialization,
    log_configuration,
    log_operation_status,
    log_error_with_context
)

app = Flask(__name__)
logger = logging.getLogger(__name__)

# Initialize on startup
log_initialization(logger, "WebAPI", version="1.0.0", env="production")

# Log configuration
config = {
    "host": "0.0.0.0",
    "port": 5000,
    "debug": False,
    "max_connections": 100
}
log_configuration(logger, config)

@app.route('/api/process', methods=['POST'])
def process_data():
    request_id = request.headers.get('X-Request-ID')
    
    try:
        log_operation_status(logger, f"Request {request_id}", "started")
        
        # Process the request
        data = request.json
        result = perform_processing(data)
        
        log_operation_status(logger, f"Request {request_id}", "completed",
                           details=f"Processed {len(result)} items")
        return {"status": "success", "result": result}
        
    except Exception as e:
        context = {
            "request_id": request_id,
            "endpoint": "/api/process",
            "method": request.method,
            "remote_addr": request.remote_addr
        }
        log_error_with_context(logger, e, context)
        return {"status": "error", "message": str(e)}, 500
```

## Data Pipeline Example

```python
import logging
from pathlib import Path
from datetime import datetime
from alt_logging_utils import (
    log_initialization,
    log_found_file,
    log_collection_completed,
    log_saved_file,
    log_debug_value
)

logger = logging.getLogger("data_pipeline")

class DataPipeline:
    def __init__(self, input_dir, output_dir):
        self.input_dir = Path(input_dir)
        self.output_dir = Path(output_dir)
        log_initialization(logger, "DataPipeline", 
                         input_dir=str(input_dir),
                         output_dir=str(output_dir))
    
    def process(self):
        # Find input files
        input_files = list(self.input_dir.glob("*.csv"))
        for file in input_files:
            log_found_file(logger, file, file.stat().st_size)
        
        log_collection_completed(logger, "Input Files Discovery", 
                               count=len(input_files))
        
        # Process each file
        results = []
        for file in input_files:
            log_debug_value(logger, "Processing file", str(file))
            data = self.process_file(file)
            results.extend(data)
        
        # Save results
        output_file = self.output_dir / f"results_{datetime.now():%Y%m%d_%H%M%S}.json"
        self.save_results(results, output_file)
        log_saved_file(logger, output_file, metadata={
            "records": len(results),
            "source_files": len(input_files)
        })
        
        return results
```

## Testing Framework Integration

```python
import pytest
import logging
from alt_logging_utils import log_test_start, log_test_end

logger = logging.getLogger("tests")

@pytest.fixture(autouse=True)
def log_test_execution(request):
    """Automatically log test start and end."""
    test_name = request.node.name
    log_test_start(logger, test_name)
    
    yield
    
    if hasattr(request.node, "rep_call"):
        success = request.node.rep_call.passed
    else:
        success = True
    
    log_test_end(logger, test_name, success=success)

def test_user_creation():
    """Test creating a new user."""
    user = create_user("test@example.com")
    assert user.email == "test@example.com"
    logger.info(f"Created user: {user.id}")

def test_user_authentication():
    """Test user authentication."""
    user = create_user("auth@example.com", password="secure123")
    token = authenticate(user.email, "secure123")
    assert token is not None
    logger.info(f"Authentication successful for user: {user.id}")
```

## Error Recovery Example

```python
import logging
import time
from alt_logging_utils import (
    log_operation_status,
    log_error_with_context,
    log_debug_value
)

logger = logging.getLogger("recovery_system")

class ResilientProcessor:
    def __init__(self, max_retries=3, backoff_factor=2):
        self.max_retries = max_retries
        self.backoff_factor = backoff_factor
    
    def process_with_retry(self, data, operation_id):
        """Process data with automatic retry on failure."""
        attempts = 0
        last_error = None
        
        while attempts < self.max_retries:
            try:
                log_operation_status(logger, f"Operation {operation_id}", 
                                   "attempt", 
                                   details=f"Attempt {attempts + 1}/{self.max_retries}")
                
                result = self.process(data)
                log_operation_status(logger, f"Operation {operation_id}", 
                                   "success")
                return result
                
            except Exception as e:
                attempts += 1
                last_error = e
                
                context = {
                    "operation_id": operation_id,
                    "attempt": attempts,
                    "max_retries": self.max_retries,
                    "will_retry": attempts < self.max_retries
                }
                log_error_with_context(logger, e, context)
                
                if attempts < self.max_retries:
                    wait_time = self.backoff_factor ** attempts
                    log_debug_value(logger, "Backoff wait time", wait_time)
                    time.sleep(wait_time)
        
        # All retries exhausted
        log_operation_status(logger, f"Operation {operation_id}", 
                           "failed", 
                           details="All retries exhausted")
        raise last_error
```

## File Monitoring Example

```python
import logging
from pathlib import Path
from watchdog.observers import Observer
from watchdog.events import FileSystemEventHandler
from alt_logging_utils import (
    log_found_file,
    log_file_operation_error,
    log_operation_status
)

logger = logging.getLogger("file_monitor")

class FileMonitor(FileSystemEventHandler):
    def __init__(self, watch_dir):
        self.watch_dir = Path(watch_dir)
        log_operation_status(logger, "File Monitor", "initialized",
                           details=f"Watching {watch_dir}")
    
    def on_created(self, event):
        if not event.is_directory:
            file_path = Path(event.src_path)
            try:
                file_size = file_path.stat().st_size
                log_found_file(logger, file_path, file_size)
                self.process_new_file(file_path)
            except Exception as e:
                log_file_operation_error(logger, file_path, "process", e)
    
    def on_modified(self, event):
        if not event.is_directory:
            file_path = Path(event.src_path)
            log_operation_status(logger, f"File {file_path.name}", 
                               "modified")
    
    def on_deleted(self, event):
        if not event.is_directory:
            file_path = Path(event.src_path)
            log_operation_status(logger, f"File {file_path.name}", 
                               "deleted")
    
    def start_monitoring(self):
        observer = Observer()
        observer.schedule(self, str(self.watch_dir), recursive=True)
        observer.start()
        log_operation_status(logger, "File Monitor", "started")
        return observer
```

## Configuration Management Example

```python
import logging
import json
from pathlib import Path
from alt_logging_utils import (
    log_configuration,
    log_saved_file,
    log_debug_value
)

logger = logging.getLogger("config_manager")

class ConfigManager:
    def __init__(self, config_file):
        self.config_file = Path(config_file)
        self.config = self.load_config()
        log_configuration(logger, self.config)
    
    def load_config(self):
        """Load configuration from file."""
        if self.config_file.exists():
            with open(self.config_file) as f:
                config = json.load(f)
                log_debug_value(logger, "Config loaded from", str(self.config_file))
                return config
        else:
            # Use defaults
            config = self.get_default_config()
            log_debug_value(logger, "Using default configuration", "No config file found")
            return config
    
    def save_config(self):
        """Save current configuration to file."""
        with open(self.config_file, 'w') as f:
            json.dump(self.config, f, indent=2)
        log_saved_file(logger, self.config_file, 
                      metadata={"settings_count": len(self.config)})
    
    def update_config(self, updates):
        """Update configuration with new values."""
        old_values = {k: self.config.get(k) for k in updates}
        self.config.update(updates)
        
        # Log the changes
        for key, new_value in updates.items():
            old_value = old_values.get(key)
            if old_value != new_value:
                log_debug_value(logger, f"Config {key}", 
                              f"{old_value} -> {new_value}")
        
        self.save_config()
        log_configuration(logger, self.config)
    
    @staticmethod
    def get_default_config():
        return {
            "debug": False,
            "max_workers": 4,
            "timeout": 30,
            "retry_count": 3
        }
```
