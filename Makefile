.PHONY: help run install clean format lint test venv activate setup

# Default target
help:
	@echo "Available commands:"
	@echo "  make run       - Run the main application"
	@echo "  make install   - Install project dependencies"
	@echo "  make setup     - Setup the project (install dependencies)"
	@echo "  make venv      - Show path to virtual environment"
	@echo "  make activate  - Show command to activate virtual environment"
	@echo "  make clean     - Clean cache and temporary files"
	@echo "  make format    - Format code with ruff (if available)"
	@echo "  make lint      - Lint code with ruff (if available)"
	@echo "  make test      - Run tests (if available)"

# Run the application
run:
	.venv/bin/python main.py

# Install dependencies
install:
	uv sync

# Setup project (alias for install)
setup: install

# Show virtual environment path
venv:
	@echo "Virtual environment path:"
	@uv venv --help > /dev/null 2>&1 && echo "$$(uv run python -c 'import sys; print(sys.prefix)')" || echo "Run 'uv sync' first to create the virtual environment"

# Show activation command
activate:
	@echo "To activate the virtual environment, run:"
	@echo "  source .venv/bin/activate"
	@echo ""
	@echo "Or use 'uv run' which automatically uses the virtual environment:"
	@echo "  uv run python main.py"

# Clean cache and temporary files
clean:
	rm -rf __pycache__/
	rm -rf .pytest_cache/
	rm -rf .ruff_cache/
	find . -type d -name "*.egg-info" -exec rm -rf {} + 2>/dev/null || true
	find . -type f -name "*.pyc" -delete
	find . -type f -name "*.pyo" -delete

# Format code (requires ruff)
format:
	uv run ruff format .

# Lint code (requires ruff)
lint:
	uv run ruff check .

# Run tests (if you add tests later)
test:
	uv run pytest

