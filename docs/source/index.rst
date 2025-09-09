.. ALT-logging-utils documentation master file

Welcome to ALT-logging-utils Documentation
===========================================

ALT-logging-utils is a generic Python package providing reusable logging utilities for consistent log formatting across projects.

.. toctree::
   :maxdepth: 2
   :caption: Contents:

   installation
   quickstart
   api/index
   examples
   contributing
   changelog

Overview
--------

ALT-logging-utils provides a collection of standardized logging functions that help maintain consistency across Python projects. This zero-dependency package uses only the Python standard library and accepts logger instances as parameters, making it highly portable and flexible.

Key Features
------------

* **Zero Dependencies**: Uses only Python standard library
* **Type Hints**: Full typing support for better IDE integration
* **Flexible**: Accept logger instances as parameters
* **Consistent**: Standardized formatting across all functions
* **Well-Tested**: 100% test coverage

Quick Example
-------------

.. code-block:: python

   import logging
   from alt_logging_utils import log_initialization, log_error_with_context

   logger = logging.getLogger(__name__)
   
   # Log initialization
   log_initialization(logger, "MyApplication", version="1.0.0")
   
   # Log error with context
   try:
       # Some operation
       pass
   except Exception as e:
       log_error_with_context(logger, e, {"user_id": 123})

Indices and tables
==================

* :ref:`genindex`
* :ref:`modindex`
* :ref:`search`
