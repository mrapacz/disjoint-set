default:
    @just --list

dev:
    uv sync --locked
    uv run --locked prek install

lint: typecheck
    uv run --locked ruff check .
    uv run --locked ruff format --check .

fix:
    uv run --locked ruff check --fix .
    uv run --locked ruff format .

test *args:
    uv run --locked pytest --doctest-modules --doctest-glob="*.md" {{args}}

typecheck:
    uv run --locked ty check

check: lint test

build:
    uv build
