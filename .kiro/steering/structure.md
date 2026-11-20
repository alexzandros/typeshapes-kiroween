---
inclusion: always
---

# Structure

```
.kiro/steering/          product, tech and structure guidance (this folder)
.kiro/specs/             Kiro specs: requirements.md, design.md, tasks.md
ocaml/oshapes.ml         type checker bridge: OCaml source in, JSON out
ocaml/examples/          OCaml files used in demos and tests
ocaml/test.sh            helper tests (run with make -C ocaml test)
cuis/TypeShapes.pck.st   the Cuis package: model, bridge, morphs, window
docs/                    design language reference and screenshots
_opam/                   local opam switch, ignored by git
```

## Cuis class naming

All classes use the `TS` prefix and live in categories `TypeShapes-Model`,
`TypeShapes-Bridge`, `TypeShapes-Morphs`, `TypeShapes-UI` and
`TypeShapes-Tests`.

## Conventions

- One concept, one term, matching `docs/design-language.md`: atom, machine,
  socket, plug, tray, container, card, drawer, ghost, puppet, crate, spark.
- Tests: OCaml side in `ocaml/test.sh`; Cuis side as SUnit classes in
  `TypeShapes-Tests`.
