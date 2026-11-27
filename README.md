# Type Shapes

A static type system is a set of shapes plus a rule: only matching shapes fit.
Type Shapes shows this by drawing OCaml's inferred types as shapes inside a
live Cuis Smalltalk image.

Built for Kiroween 2026, Frankenstein category: a dynamic, image-based
Smalltalk stitched to a static ML type checker through a subprocess and JSON.

- Design language: [docs/design-language.md](docs/design-language.md)
- Spec: [.kiro/specs/ocaml-type-shapes/](.kiro/specs/ocaml-type-shapes/)

## Status

Working: the OCaml helper, the Cuis workbench that draws values, type
definitions and type errors, and the legend. In progress: final tests and demo
polish (see `.kiro/specs/ocaml-type-shapes/tasks.md`).

## Build the OCaml helper

Needs OCaml 5.5 with compiler-libs. The project uses a local opam switch:

```sh
opam switch create . 5.5.1   # once, creates ./_opam
make -C ocaml test           # builds ocaml/_build/oshapes and runs its tests
```

Try it:

```sh
echo 'let compose f g x = f (g x);;' | ocaml/_build/oshapes
```

## Load into Cuis

Requires Cuis 7.9 with OSProcess on Linux or macOS. In a Workspace, with the
path changed to where you cloned this repository:

```smalltalk
Feature require: 'OSProcess'.
CodePackageFile installPackage: '/path/to/kiroween_2026/cuis/TypeShapes.pck.st' asFileEntry.
TSWorkbench open.
```

Press **Check** to see the shapes of the code in the top pane, pick a file
from **Examples**, or open the **Legend** to see every shape explained. The package finds the helper at
`<repository>/ocaml/_build/oshapes` from where it was loaded; if it cannot,
set it with `TSBridge repositoryRoot: '/path/to/kiroween_2026'`.

Run the Cuis tests from the SUnit Test Runner, category `TypeShapes-Tests`.

## Licence

MIT, see [LICENSE](LICENSE).
