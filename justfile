# Justfile for Helix Editor
# https://github.com/helix-editor/helix

# Build recipes
build:
    cargo build --release

build-debug:
    cargo build

# Install recipes
install: build
    cargo install --path . --force

install-debug: build-debug
    cargo install --path . --force --debug

# Test recipes
test:
    cargo test --workspace

test-integration:
    cargo integration-test

# Development recipes
docgen:
    cargo xtask docgen

query-check:
    cargo xtask query-check

query-check-all:
    cargo xtask query-check

theme-check:
    cargo xtask theme-check

theme-check-all:
    cargo xtask theme-check

# Clean recipes
clean:
    cargo clean

clean-debug:
    rm -rf target/debug

clean-release:
    rm -rf target/release

# Development helpers
run: build-debug
    cargo run

run-release: build
    cargo run --release

# Linting and formatting
lint:
    cargo clippy --all-targets --all-features -- -D warnings

fmt:
    cargo fmt

fmt-check:
    cargo fmt --check

# Check all targets
check:
    cargo check --workspace

check-release:
    cargo check --release

# Utility recipes
update-deps:
    cargo update

build-with-grammars: build
    @echo "Note: Grammars are typically built automatically when needed"
    @echo "For manual grammar building, see the grammars.nix file or use Nix build"

help:
    @just --list