#!/usr/bin/env bash
# Extracts dist/typeshapes-linux-x86_64.tar.gz into a fresh folder whose path
# has a space and a quote in it, far from this repository and its opam switch,
# and runs the whole TypeShapes test suite there, headless. Exits non-zero if
# any test fails or the helper does not answer.
set -euo pipefail

REPO=$(cd "$(dirname "$0")/.." && pwd)
NAME=typeshapes-linux-x86_64
PLACE=$(mktemp -d)/"judge's machine"
mkdir -p "$PLACE"
trap 'rm -rf "$(dirname "$PLACE")"' EXIT

tar -C "$PLACE" -xzf "$REPO/dist/$NAME.tar.gz"
B=$PLACE/$NAME
REPORT=$PLACE/report.txt

# No OCaml on PATH: the bundle must not need it.
(cd "$B" && env -i HOME="$HOME" PATH=/usr/bin:/bin \
	"$B/CuisVM.app/Contents/Linux-x86_64/squeak" -vm-display-null \
	CuisImage/TypeShapes.image -s "$REPO/scripts/bundle-verify.st" "$REPORT")

cat "$REPORT"
grep -q "^twice: ('a -> 'a) -> 'a -> 'a$" "$REPORT"
grep -q " 0 failed, 0 errors$" "$REPORT"
echo "== Bundle verified"
