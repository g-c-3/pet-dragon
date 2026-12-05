#!/usr/bin/env bash
# Writes the engine version into Cargo.toml from a Build & Release run number.
# Last digit = patch, second last = minor, the rest = major: 663 -> 6.6.3, 1019 -> 10.1.9.
# Usage: bash .github/ci/set-version.sh <run number>
set -euo pipefail
n="${1:-}"
case "$n" in ''|*[!0-9]*) echo "::error::Run number missing or not a number: '$n'"; exit 1;; esac
version="$((n / 100)).$((n / 10 % 10)).$((n % 10))"
sed "s/^version = \"[^\"]*\"/version = \"$version\"/" Cargo.toml > Cargo.toml.tmp
mv Cargo.toml.tmp Cargo.toml
grep -q "^version = \"$version\"" Cargo.toml
echo "Engine version $version"
if [ -n "${GITHUB_OUTPUT:-}" ]; then echo "version=$version" >> "$GITHUB_OUTPUT"; fi
