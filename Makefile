.PHONY: dev build test check lint

dev:
	cd web && npm run dev

build:
	cd web && npm ci && npm run build

# The tests alone.
test:
	cargo test --release

check:
	cargo test --release
	cd web && npm ci && npm run build

lint:
	cargo fmt --check
	cargo clippy --all-targets -- -D warnings
	cd web && npm ci && npm run lint
