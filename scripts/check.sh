#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
cargo test --locked
cargo clippy --locked --all-targets -- -D warnings
bash -n scripts/capture.sh
lake build
