#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
cargo test --locked
cargo clippy --locked --all-targets -- -D warnings
bash -n scripts/capture.sh
bash -n scripts/verify-capture.sh
bash -n scripts/probe.sh
bash scripts/test-capture.sh
bash -n scripts/extract.sh
bash scripts/test-extract.sh
bash -n scripts/segment.sh
bash -n scripts/verify-segmentation.sh
bash scripts/test-segment.sh
bash -n scripts/align-pilot.sh
bash -n scripts/align-expanded.sh
bash scripts/check-authority-links.sh
bash -n scripts/align-refined.sh
bash scripts/test-align-refined.sh
bash -n scripts/probe-product.sh
bash -n scripts/align-product.sh
bash scripts/test-align-product.sh
bash -n scripts/align-youtube-addenda.sh
bash scripts/test-align-youtube-addenda.sh
bash -n scripts/inventory-paid-general.sh
bash scripts/test-paid-general-registry.sh
bash scripts/test-paid-evidence-graph.sh
bash scripts/test-paid-evidence-graph-v2.sh
bash -n scripts/check-visible-version.sh
bash -n scripts/probe-general-expansion.sh
bash scripts/test-general-expansion-registry.sh
bash -n scripts/align-general-context.sh
bash scripts/test-general-dom.sh
bash scripts/check-general-tos-triage.sh
bash scripts/check-privacy-20261210-triage.sh
bash -n scripts/compare-privacy-blocks.sh
bash -n scripts/probe-privacy-version-diff.sh
bash -n scripts/probe-virtual-items-dependency.sh
bash scripts/test-compare-privacy-blocks.sh
bash scripts/check-privacy-direct-spot-check.sh
bash -n scripts/probe-virtual-items-target.sh
bash scripts/check-virtual-items-registry.sh
bash -n scripts/probe-hype-refund.sh
bash scripts/check-hype-refund-registry.sh
lake build
