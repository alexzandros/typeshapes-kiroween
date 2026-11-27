#!/usr/bin/env bash
# Builds dist/typeshapes-linux-x86_64.tar.gz, a ready-to-run TypeShapes for
# Linux x86-64: the Cuis VM, a fresh Cuis image with OSProcess and TypeShapes
# loaded and the workbench open, the native OCaml helper with the OCaml
# standard library .cmi files it type-checks against, the examples, and the
# licences of everything included.
#
# Needs: this repository with its opam switch (./_opam), a Cuis-Smalltalk-Dev
# checkout and an OSProcess checkout. By default both are looked for next to
# this repository; override with CUIS_DIR and OSPROCESS_DIR.
set -euo pipefail

REPO=$(cd "$(dirname "$0")/.." && pwd)
CUIS=${CUIS_DIR:-$REPO/../Cuis-Smalltalk-Dev}
OSPROCESS=${OSPROCESS_DIR:-$REPO/../OSProcess}
NAME=typeshapes-linux-x86_64
DIST=$REPO/dist

WORK=$(mktemp -d)
trap 'rm -rf "$WORK"' EXIT

echo "== Building the OCaml helper"
make -C "$REPO/ocaml" >/dev/null

# Cuis looks for packages in the folder above the bundle, so OSProcess is
# placed next to it while the image is being built.
B=$WORK/build/$NAME
mkdir -p "$B/CuisImage" "$B/ocaml/_build" "$B/ocaml/stdlib" "$B/cuis" "$B/LICENSES" "$WORK/build/OSProcess"

echo "== Copying Cuis and a fresh image from $CUIS (git HEAD)"
cp -r "$CUIS/CuisVM.app" "$B/"
cp "$CUIS/RunCuisOnLinux.sh" "$B/"
IMAGE=$(git -C "$CUIS" ls-files 'CuisImage/Cuis*.image' | head -n 1)
git -C "$CUIS" show "HEAD:$IMAGE" > "$B/CuisImage/TypeShapes.image"
git -C "$CUIS" show "HEAD:${IMAGE%.image}.changes" > "$B/CuisImage/TypeShapes.changes"
cp "$CUIS"/CuisImage/*.sources "$B/CuisImage/"
cp "$OSPROCESS/OSProcess.pck.st" "$WORK/build/OSProcess/"

echo "== Copying the helper, the OCaml standard library interfaces and the examples"
cp "$REPO/ocaml/_build/oshapes" "$B/ocaml/_build/"
cp "$("$REPO/_opam/bin/ocamlc" -where)"/*.cmi "$B/ocaml/stdlib/"
cp -r "$REPO/ocaml/examples" "$B/ocaml/"
cp "$REPO/cuis/TypeShapes.pck.st" "$B/cuis/"

echo "== Loading OSProcess and TypeShapes into the image (headless)"
# Cuis finds the packages OSProcess requires in Packages/ next to the image
# folder, and the updates that bring the fresh image to the current Cuis in
# CoreUpdates/ (-u); both are only needed while building.
cp -r "$CUIS/Packages" "$B/Packages"
cp -r "$CUIS/CoreUpdates" "$B/CoreUpdates"
mkdir -p "$B/TrueTypeFonts"
cp -r "$CUIS/TrueTypeFonts/JetBrainsMono" "$B/TrueTypeFonts/"
VM="$B/CuisVM.app/Contents/Linux-x86_64/squeak"
set +e
(cd "$B" && "$VM" -vm-display-null CuisImage/TypeShapes.image -u \
	-s "$REPO/scripts/bundle-setup.st" \
	"$CUIS/Packages/System/Network-Kernel.pck.st" \
	"$CUIS/CompatibilityPackages/SqueakCompatibility.pck.st" \
	"$WORK/build/OSProcess/OSProcess.pck.st" \
	"$B/cuis/TypeShapes.pck.st") > "$WORK/setup.log" 2>&1
STATUS=$?
set -e
# Show the script's own lines, not the VM's heartbeat-thread notice.
grep -E "^(Cuis update|Installed|Fonts|Workbench|Bundle setup failed|  )" "$WORK/setup.log" || true
[ "$STATUS" -eq 0 ] || { echo "Image setup failed (exit $STATUS)"; exit 1; }
rm -rf "$B/Packages" "$B/CoreUpdates" "$B/TrueTypeFonts"

echo "== Adding the launcher, README and licences"
cat > "$B/run.sh" <<'EOF'
#!/usr/bin/env bash
# Start TypeShapes: Cuis Smalltalk with the TypeShapes workbench open.
cd "$(dirname "$0")"
exec ./RunCuisOnLinux.sh CuisImage/TypeShapes.image
EOF
chmod +x "$B/run.sh"
cp "$REPO/scripts/BUNDLE-README.txt" "$B/README.txt"
cp "$REPO/LICENSE" "$B/LICENSES/TypeShapes-MIT.txt"
cp "$CUIS/LICENSE" "$B/LICENSES/Cuis-Smalltalk-MIT.txt"
cp "$OSPROCESS/LICENSE" "$B/LICENSES/OSProcess-MIT.txt"
cp "$REPO/_opam/doc/ocaml/LICENSE" "$B/LICENSES/OCaml-LGPL-2.1-with-linking-exception.txt"
cp "$CUIS/TrueTypeFonts/JetBrainsMono/OFL.txt" "$B/LICENSES/JetBrainsMono-OFL.txt"
cp "$CUIS/TrueTypeFonts/DejaVu/LICENSE" "$B/LICENSES/DejaVu-fonts.txt"
cp "$REPO/THIRD_PARTY.md" "$B/LICENSES/"

echo "== Packing"
mkdir -p "$DIST"
tar -C "$WORK/build" -czf "$DIST/$NAME.tar.gz" "$NAME"
ls -lh "$DIST/$NAME.tar.gz"
