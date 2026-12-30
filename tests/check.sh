#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
VERSION="$(sed -n 's/^version = "\(.*\)"/\1/p' "$ROOT/typst.toml" | head -n 1)"

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

PKGROOT="$TMP/packages"
STAGE="$PKGROOT/local/itk-thesis-typst-template/$VERSION"
THESIS="$TMP/thesis"
mkdir -p "$STAGE"

# Copy only the distributable package files, not tests/ or workspace metadata.
cp -R "$ROOT/typst.toml" "$ROOT/lib.typ" "$ROOT/src" "$ROOT/assets" \
  "$ROOT/template" "$STAGE/"

typst init --package-path "$PKGROOT" "@local/itk-thesis-typst-template:$VERSION" "$THESIS" >/dev/null
for file in proposal.typ laporan.typ data.typ pustaka.bib; do
  test -f "$THESIS/$file" || { echo "missing generated file: $file"; exit 1; }
done
if [ -e "$THESIS/src" ] || [ -e "$THESIS/lib.typ" ] || [ -e "$THESIS/assets" ]; then
  echo "template copied package implementation files"
  exit 1
fi

typst compile --package-path "$PKGROOT" "$THESIS/proposal.typ" "$THESIS/proposal.pdf"
typst compile --package-path "$PKGROOT" "$THESIS/laporan.typ" "$THESIS/laporan.pdf"
test -s "$THESIS/proposal.pdf" && test -s "$THESIS/laporan.pdf"

# Project-owned paths for bibliography, CSL, and signature image.
cp "$ROOT/tests/fixtures/overrides.typ" "$THESIS/overrides.typ"
cp "$ROOT/assets/citation-style/universitas-gadjah-mada-doctor-of-pharmaceutical-sciences.csl" "$THESIS/custom.csl"
cp "$ROOT/assets/logo-itk.png" "$THESIS/ttd.png"
typst compile --package-path "$PKGROOT" "$THESIS/overrides.typ" "$THESIS/overrides.pdf"

expect_fail() {
  local fixture="$1"
  local pattern="$2"
  local log="$TMP/fail.log"
  if typst compile --package-path "$PKGROOT" "$ROOT/tests/fixtures/$fixture" "$TMP/fail.pdf" >"$log" 2>&1; then
    echo "expected failure: $fixture"
    exit 1
  fi
  if ! grep -Fq "$pattern" "$log"; then
    echo "failure message for $fixture did not contain: $pattern"
    cat "$log"
    exit 1
  fi
}

expect_fail invalid-jenis.typ "data.jenis"
expect_fail invalid-supervisors.typ "data.pembimbing must contain exactly two entries"
expect_fail invalid-unknown-key.typ "Unknown document data key"
expect_fail invalid-laporan-penguji.typ "data.penguji must contain at least one entry"
expect_fail invalid-missing-pustaka.typ "data.pustaka is not set"

echo "All template checks passed."
