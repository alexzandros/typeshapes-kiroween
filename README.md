# Type Shapes

A static type system is a set of shapes plus a rule: only matching shapes fit.
Type Shapes shows this by drawing OCaml's inferred types as shapes inside a
live Cuis Smalltalk image.

Built for Kiroween 2026, Frankenstein category: a dynamic, image-based
Smalltalk stitched to a static ML type checker through a subprocess and JSON.

- Design language: [docs/design-language.md](docs/design-language.md)
- Spec: [.kiro/specs/ocaml-type-shapes/](.kiro/specs/ocaml-type-shapes/)

## Status

The OCaml helper is done and tested. The Cuis package is in progress.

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

Requires Cuis 7.9 with OSProcess. Instructions will follow once
`cuis/TypeShapes.pck.st` exists.

## Licence

MIT, see [LICENSE](LICENSE).
