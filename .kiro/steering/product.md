---
inclusion: always
---

# Product: Type Shapes

Type Shapes draws OCaml's inferred types as shapes inside a live Cuis Smalltalk
image. The message: a static type system is a set of shapes plus a rule that
only matching shapes fit together. Nothing more mysterious than that.

## Audience

Programmers who work in dynamically typed languages (Python, Ruby, JavaScript,
Smalltalk, Elixir, Clojure) and have not tried a statically typed functional
language. The goal is to make them curious enough to try OCaml, Haskell,
Scala, F#, PureScript, ReScript or Gleam.

Write for that reader:
- Assume they know functions, lists, objects and duck typing.
- Do not assume they know type theory. Never require words like
  "unification", "parametric polymorphism" or "row type" to understand a
  screen. Those words may appear as an optional caption.
- Show OCaml's printed type next to every shape, so the shape teaches the
  notation and not the other way round.

## Hackathon

Kiroween 2026, Frankenstein category: stitch together technologies that do not
belong together. Here: a dynamic, live, image-based Smalltalk and a static,
batch-compiled ML type checker, connected by a subprocess and JSON.
Submission period ends December 4, 2026.

## Scope

- Display only. The user types OCaml, the image shows shapes. No drag-and-drop
  program building.
- Supported: base types, functions (including labelled and optional
  arguments), tuples, type constructors (`list`, `option`, `array`, `ref`,
  user types), type variables, variant and record definitions, objects.
- Out of scope: GADTs, functors, module signatures, polymorphic variants,
  first-class modules, classes. Anything unsupported is drawn as a sealed
  crate with its printed type, never as a crash.

## Decisions

- Name: TypeShapes. Licence: MIT.
- The repo stays local. Do not add a git remote or publish anywhere until the
  user says so.

## Tone

Halloween-flavoured but readable: type variables are ghosts, errors are
pieces that collide and spark. Visual clarity beats decoration.
