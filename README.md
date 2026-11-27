# TypeShapes

A static type system is a set of shapes plus a rule: only matching shapes fit.
TypeShapes shows this by drawing OCaml's inferred types as shapes inside a
live Cuis Smalltalk image. It is written for programmers who use dynamically
typed languages and want to see what a type checker actually does.

- A function is a **machine**: holes on the left are what goes in, the solid
  shape on the right is what comes out.
- A type variable (`'a`) is a **ghost**: it takes any shape, but every copy of
  it takes the same one.
- An object is a **puppet** with one button per method. An open object type
  (`< speak : 'a; .. >`) has a torn edge: anything with at least these
  buttons fits. That is duck typing, checked before the program runs.
- A type error is a **spark** between the shape OCaml found and the shape it
  expected.

The full vocabulary is in [docs/design-language.md](docs/design-language.md),
and the workbench's **Legend** button shows every shape with an example.

Built for Kiroween 2026, Frankenstein category: a dynamic, image-based
Smalltalk stitched to OCaml's static type checker through a subprocess and
JSON.

![The workbench on bugs-caught.ml](docs/screenshots/workbench-bugs-caught.jpg)

## Run it

### Ready-to-run bundle (Linux x86-64)

Download `typeshapes-linux-x86_64.tar.gz` from the latest GitHub release, then:

```sh
tar -xzf typeshapes-linux-x86_64.tar.gz
./typeshapes-linux-x86_64/run.sh
```

The workbench opens. Type OCaml in the top pane and press **Check**, pick a
file from **Examples**, or open the **Legend**. Nothing else needs installing:
the bundle holds the Cuis VM and image, the OCaml helper and the OCaml
standard library interfaces it type-checks against.

### From source, in your own Cuis image

Needs OCaml 5.5 with compiler-libs, and Cuis Smalltalk 7.9 with the
[OSProcess](https://github.com/Cuis-Smalltalk/OSProcess) package available.
Tested on Linux.

Build and test the OCaml helper (this repository uses a local opam switch):

```sh
opam switch create . 5.5.1   # once, creates ./_opam
make -C ocaml test           # builds ocaml/_build/oshapes and runs its tests
echo 'let compose f g x = f (g x);;' | ocaml/_build/oshapes
```

Then, in a Cuis Workspace, with the path changed to your clone:

```smalltalk
CodePackageFile installPackage: '/path/to/typeshapes/cuis/TypeShapes.pck.st' asFileEntry.
TSWorkbench open.
```

The package requires `OSProcess` and `JSON` and loads them. It finds the
helper from where the package was loaded, or next to the image; if it cannot,
tell it with `TSBridge repositoryRoot: '/path/to/typeshapes'`.

Run the Cuis tests from the SUnit Test Runner, category `TypeShapes-Tests`.

## How it works

```
Cuis image (Smalltalk, live)            OCaml helper (ocaml/oshapes.ml)
  TSWorkbench  -- code -->  TSBridge  -- stdin -->  parse, type-check with compiler-libs
  shape morphs <-- model <-- Json    <-- JSON ---   inferred types as trees
```

- `ocaml/oshapes.ml` reads OCaml source, type-checks it phrase by phrase with
  the real OCaml type checker, and prints every value's type, every type
  definition and every error as JSON. For type clashes it includes the found
  and expected types from OCaml's unification trace.
- `cuis/TypeShapes.pck.st` runs the helper through OSProcess in a background
  process, turns the JSON into a small type model, and draws it with Morphic 3
  vector graphics.

## Build the release bundle

```sh
scripts/build-bundle.sh    # dist/typeshapes-linux-x86_64.tar.gz
scripts/verify-bundle.sh   # extracts it in a fresh folder and runs all tests there
```

The build starts from an untouched Cuis image (git HEAD of a
Cuis-Smalltalk-Dev checkout next to this repository), applies Cuis updates,
loads the packages headless and saves. Set `CUIS_DIR` and `OSPROCESS_DIR` if
your checkouts are elsewhere.

## How Kiro was used

The project was built with Kiro CLI, spec first. See
[.kiro/specs/ocaml-type-shapes/](.kiro/specs/ocaml-type-shapes/) for the
requirements, design and task list, and [.kiro/steering/](.kiro/steering/) for
the product, tech and structure guidance. Kiro worked inside the live Cuis
image through the Cuis MCP server: defining classes, running tests and taking
screenshots of what it drew.

## Third-party software and licence

TypeShapes is MIT licensed, see [LICENSE](LICENSE). It builds on Cuis
Smalltalk, OSProcess and OCaml's compiler-libs; see
[THIRD_PARTY.md](THIRD_PARTY.md) for what each is used for and its licence.
