.PHONY: test lint

test:
	uv run --extra test python -m pytest tests/ -v

lint:
	uv run --with ruff ruff check custom_components/

.PHONY: check
check:
	uv lock --check
	UV_LOCKED=1 $(MAKE) test

.PHONY: prepare-dependency-ci
prepare-dependency-ci:
	pipx install --force uv==0.12.5
