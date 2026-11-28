# Design: OCaml Type Shapes

## Overview

```
 Workbench (Cuis)          Bridge (Cuis)                 Helper (OCaml)
 ┌───────────────┐  code  ┌──────────────────┐  stdin   ┌───────────────┐
 │ code pane     │──────▶ │ write temp .ml   │────────▶ │ parse         │
 │ [Check]       │        │ OSProcess:       │          │ type-check    │
 │ result rows   │ ◀───── │ timeout 10 oshapes│ ◀─────── │ print JSON    │
 └───────────────┘ items  │ Json readFrom:   │  stdout  └───────────────┘
        ▲                 │ → TS model       │
        │ morphs          └──────────────────┘
   TSShapeFactory: model → morphs (vector canvas)
```

The Frankenstein seam is the Bridge: a live, dynamic image asks a batch,
static compiler what shapes its code has, then draws the answer.

## Helper (`ocaml/oshapes.ml`)

Already built and tested (`make -C ocaml test`). It reads all of stdin, parses
it as a toplevel script, type-checks phrase by phrase with
`Typemod.type_toplevel_phrase`, and prints `{"version":1,"items":[...]}`. The
JSON schema is documented in the file header. Errors in one phrase become an
error item and checking continues. Type-variable names are assigned per item
in reading order, so they match OCaml's printed type.

## Bridge (`TypeShapes-Bridge`)

`TSBridge`
- `helperPath` defaults to `<repo>/ocaml/_build/oshapes`; settable, since the
  repo location differs per machine. The repo root is stored once in a class
  variable and set by `TSBridge repositoryRoot: '...'`.
- `itemsFor: aString` writes the code to a unique temp file under `/tmp`, runs
  `timeout 10 '<helper>' < '<in>' > '<out>' 2>&1` with `OSProcess
  waitForCommand:`, reads and parses the output, deletes both files, and
  answers a collection of `TSItem`s.
- Failure modes answer a single `TSErrorItem` instead of raising: helper
  missing (Req 1.2), exit status 124 from `timeout` (Req 1.3), output that is
  not JSON, wrong `version`.
- Paths are wrapped in single quotes with embedded `'` escaped (Req 1.5).

`TSWorkbench` (a `TextModel` holding the code) calls the Bridge in a
background process (`[ ... ] forkAt: Processor userBackgroundPriority`) and
hands the result to the UI process with `UISupervisor whenUIinSafeState:`, so
Morphic keeps running (Req 1.4). It announces `#itemsChanged` and
`#statusChanged`; `TSWorkbenchWindow` listens and rebuilds its rows.

## Model (`TypeShapes-Model`)

Plain objects built from the JSON by `TSType fromJson:` / `TSItem fromJson:`.

| Class | From JSON | Fields |
|---|---|---|
| `TSVar` | `var` | `name` |
| `TSArrow` | `arrow` | `label`, `arg`, `res`; `arguments` and `result` flatten currying |
| `TSTuple` | `tuple` | `items` |
| `TSConstructor` | `con` | `name`, `args`; `isAtom` for the six base types |
| `TSObject` | `object` | `methods` (name → type, ordered), `isOpen` |
| `TSUnsupported` | `unsupported` or unknown `k` | `printed` |
| `TSValueItem` | item `val` | `name`, `printed`, `type` |
| `TSTypeItem` | item `type` | `name`, `params`, and `constructors`, `fields` or `alias` |
| `TSErrorItem` | item `error` | `message` |

`TSType>>variables` answers the ghost letters in reading order; the ghost
palette is assigned from that order, so colours are stable per diagram
(Req 6.2). `TSArrow>>hasPhantomResult` answers whether a result variable
appears in no argument (Req 6.3).

## Morphs (`TypeShapes-Morphs`)

All shape morphs subclass `TSShapeMorph`, a `BoxMorph` subclass that answers
`true` to `requiresVectorCanvas`. Each morph sizes itself from its children
(`layoutShape`), then draws its own outline in `drawOn:` with
`strokeWidth:color:fillColor:do:` paths.

| Morph | Draws | Req |
|---|---|---|
| `TSAtomMorph` | square, circle, ribbon, triangle, diamond, ring | 3 |
| `TSSocketMorph` | a notch outlined in the silhouette of the inner shape; dashed rim if optional; label text | 4.2, 4.4 |
| `TSMachineMorph` | dark box, sockets left, plug right, seams between sockets | 4.1, 4.3 |
| `TSTrayMorph` | flat tray, `×` dividers | 5.1 |
| `TSContainerMorph` | deck / cells / maybe-box / lidded box / labelled crate | 5.2 |
| `TSGhostMorph` | translucent blob with wavy bottom and letter | 6.1 |
| `TSPuppetMorph` | panel, one button per method; sealed or torn edge | 8 |
| `TSCardMorph` | variant rows with "or" bars, or record drawers (wavy if mutable) | 7.1, 7.2 |
| `TSRecursionMorph` | small silhouette with curling arrow | 7.3 |
| `TSCrateMorph` | closed crate with printed type | 10.1 |
| `TSSparkMorph` | red spark burst | 9.1 |

`TSShapeFactory` maps a model object to a morph (`morphFor: aType in: aContext`).
The context carries the ghost palette and the name of the type being defined,
so recursive references become `TSRecursionMorph`.

Silhouettes: every shape morph implements `silhouetteOn: aCanvas in: aRect`
that adds its outline path without stroking. Sockets use it to cut the notch,
so a socket always matches the shape that fits it.

Isolation (Req 10.2): each result row wraps its diagram build in `on: Error
do:` and falls back to a `TSCrateMorph`. Drawing errors are already contained
per morph by Morphic.

## UI (`TypeShapes-UI`)

`TSWorkbenchWindow` is a `SystemWindow` on a `TSWorkbench` model, with:
- a code pane (`TextModelMorph`) prefilled with a short example,
- buttons: Check, Examples (menu built from `ocaml/examples/*.ml`, Req 11.1),
- a scrolling results pane: one `TSResultRowMorph` per item with name,
  printed type (monospaced), and diagram, left-aligned (Req 2).

Open it with `TSWorkbench open`.

`TSLegendMorph` lays out one labelled sample per design-language term
(Req 11.2).

Theme: dark night-blue background `#1B1F3B`, shape colours from the design
language, light text `#EDEDED`.

## Testing

- Helper: `make -C ocaml test` (JSON validity, printed types, ghost naming,
  objects, records, errors, escaping).
- Model: SUnit `TSModelTest` builds models from fixed JSON strings and checks
  flattening, variables, phantom results, unsupported fallback.
- Bridge: `TSBridgeTest` runs the real helper on small inputs; missing helper
  and timeout cases use a fake helper path and `sleep`.
- Morphs: `TSMorphTest` builds every morph for `tour.ml`, draws each onto an
  offscreen `VectorCanvas`, and asserts none is marked as failing.
- Visual: screenshots of the Workbench on `tour.ml` saved under `docs/`.
- Properties (Req 12): `TSMethodSetPropertyTest` generates 100 pairs of
  method sets (S, R) from a fixed seed, writes three OCaml phrases per pair
  (`obj_i`, `need_i`, `ok_i`) into one file, and runs the helper once per
  property. Each property is a method answering nil or the reason it fails;
  on failure the case is shrunk by removing methods while it still fails, and
  the report gives the seed, the smallest case and its OCaml. Cuis has no
  property-testing library, so the generator and shrinker are part of the
  test class (about 15 methods).
- Hooks (Req 13): shell scripts in `scripts/hooks/`, wired in `.kiro/hooks/`.

## Decisions

- **Helper JSON, not toplevel text.** Parsing `'a -> 'b list` precedence in
  Smalltalk would duplicate OCaml's printer. The helper gives the tree.
- **Subprocess per check, not a long-lived server.** Typing `tour.ml` takes
  well under a second; a server adds a protocol and lifecycle for no visible
  gain.
- **Temp files, not pipes.** `waitForCommand:` with shell redirection is
  proven in this image; pipe handling in OSProcess is more fragile.
- **Display only.** Agreed scope for the hackathon.
