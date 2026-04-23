.PHONY: help venv install install-dev sync clean

VENV := .venv

.DEFAULT_GOAL := help

help:
	@echo "Available targets:"
	@echo "  make help         Show this help message (default)"
	@echo "  make venv         Create the uv virtual environment ($(VENV))"
	@echo "  make install      Install runtime dependencies only"
	@echo "  make install-dev  Install runtime + dev dependencies"
	@echo "  make sync         Sync the environment to match pyproject.toml"
	@echo "  make clean        Remove the virtual environment and uv cache"

venv:
	uv venv $(VENV)

install: venv
	uv sync --no-dev

install-dev: venv
	uv sync

sync:
	uv sync

clean:
	rm -rf $(VENV) .uv-cache
