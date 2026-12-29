.PHONY: develop test install-py-dev build

develop \
install-js-dev \
install-rs-dev : setup

.PHONY: setup
setup:
	rustup toolchain install stable --profile minimal --component rustfmt --component clippy --no-self-update
	uv sync --locked --inexact
	.venv/bin/maturin develop

test:
	OPHIO_SETTINGS=test .venv/bin/pytest -vv tests -v -m "not ci_only"

tests: test

# install-rs-dev/install-py-dev mimick sentry's naming conventions

test-rust:
	cargo test --workspace
.PHONY: test-rust

lint-rust:
	cargo clippy --workspace --all-targets --no-deps -- -D warnings
.PHONY: lint-rust

format-rust:
	cargo +stable fmt --all
.PHONY: format-rust

format-rust-ci:
	cargo +stable fmt --all --check
.PHONY: format-rust-ci

build:
	maturin develop
.PHONY: build
