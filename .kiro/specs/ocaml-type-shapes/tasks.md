# Tasks: OCaml Type Shapes

- [x] 1. Helper: type-check OCaml and print JSON
  - `ocaml/oshapes.ml`, `ocaml/Makefile`, `ocaml/test.sh`, `ocaml/examples/tour.ml`
  - _Requirements: 1.1, 6.2, 8, 9.2_

- [x] 2. Cuis package skeleton
  - Create package `TypeShapes` and the five class categories; save to
    `cuis/TypeShapes.pck.st`.
  - _Requirements: 11.3_

- [x] 3. Model
  - [x] 3.1 `TSType` hierarchy and `fromJson:` for every `k`, unknown `k` → `TSUnsupported`
  - [x] 3.2 `TSArrow` flattening, `variables`, `hasPhantomResult`
  - [x] 3.3 `TSItem` hierarchy from item JSON
  - [x] 3.4 `TSModelTest`
  - _Requirements: 6.2, 6.3, 10.1_

- [x] 4. Bridge
  - [x] 4.1 `TSBridge` with repository root, helper path, shell quoting
  - [x] 4.2 `itemsFor:` via temp files, `timeout 10`, Json parsing, cleanup
  - [x] 4.3 Error items for missing helper, timeout, bad JSON, wrong version
  - [x] 4.4 `TSBridgeTest`
  - _Requirements: 1.1, 1.2, 1.3, 1.5_

- [x] 5. Shape morphs, part 1
  - [x] 5.1 `TSShapeMorph` base (vector canvas, layout, silhouette protocol)
  - [x] 5.2 `TSAtomMorph` for the six atoms; screenshot check
  - [x] 5.3 `TSGhostMorph` and ghost palette
  - [x] 5.4 `TSCrateMorph`
  - [x] 5.5 `TSShapeFactory` for atoms, ghosts, crates
  - _Requirements: 3, 6.1, 6.2, 10.1_

- [x] 6. Shape morphs, part 2
  - [x] 6.1 `TSSocketMorph` and `TSMachineMorph`, including nested machines,
        labels, optional rims, hollow plug
  - [x] 6.2 `TSTrayMorph`
  - [x] 6.3 `TSContainerMorph` (list, array, option, ref, other)
  - [x] 6.4 `TSPuppetMorph` (sealed and torn)
  - _Requirements: 4, 5, 6.3, 8_

- [x] 7. Cards and sparks
  - [x] 7.1 `TSCardMorph` for variants and records, mutable drawers
  - [x] 7.2 `TSRecursionMorph` and recursion detection in the factory context
  - [x] 7.3 `TSSparkMorph`, and `TSClashMorph` showing found vs expected
        (helper adds `got`/`expected` types to type-clash errors)
  - _Requirements: 7, 9.1_

- [x] 8. Workbench
  - [x] 8.1 `TSWorkbench` window: code pane, Check, results pane
  - [x] 8.2 `TSResultRowMorph` with name, printed type, diagram, per-row isolation
  - [x] 8.3 Background checking and safe UI update
  - [x] 8.4 Examples menu from `ocaml/examples/` (tour, duck-typing, bugs-caught)
  - [x] 8.5 `TSWorkbenchTest`
  - _Requirements: 1.1, 1.4, 2, 10.2, 11.1_

- [x] 9. Legend
  - `TSLegendMorph` with every design-language term, opened from the
    workbench Legend button or `TSLegendMorph open`; tests in `TSWorkbenchTest`
  - _Requirements: 11.2_

- [x] 10. Tests, release bundle and documentation
  - [x] 10.1 `TSMorphTest` offscreen drawing of all of `tour.ml`
  - [x] 10.2 Screenshots into `docs/screenshots/`
  - [x] 10.3 README: run the bundle, load from source, how it works, Kiro, licences
  - [x] 10.4 Native helper that finds a bundled stdlib next to itself
  - [x] 10.5 Declare the `JSON` requirement (found missing by 10.7)
  - [x] 10.6 `scripts/build-bundle.sh`: fresh Cuis image + updates + packages + fonts, headless
  - [x] 10.7 `scripts/verify-bundle.sh`: all tests pass in a fresh folder without OCaml
  - [x] 10.8 `THIRD_PARTY.md` and licences in the bundle
  - _Requirements: 11.3, 11.4, 11.5, 11.6, 11.7_

- [x] 11. Property-based tests for method sets (Objective ML)
  - [x] 11.1 Seeded generator of method sets S and R, at least 100 cases
  - [x] 11.2 One helper run per property: obj, need and ok phrases per case
  - [x] 11.3 Properties 12.1 inferred requirements, 12.2 fits iff subset, 12.3 drawing
  - [x] 11.4 Shrinking and a failure report with seed and smallest case
  - [x] 11.5 Checked the checker: a wrong belief ("sharing one method is enough")
        is refuted and shrunk to S = (size), R = (size, color); passes under 6 seeds
  - _Requirements: 12_

- [x] 12. Kiro hooks
  - [x] 12.1 `.kiro/hooks/block-superclass-change.json` + `scripts/hooks/block-superclass-change.sh`
  - [x] 12.2 `.kiro/hooks/require-saved-typeshapes.json` + `scripts/hooks/require-saved-typeshapes.sh`
  - [x] 12.3 Scripts tested: crash form and nil blocked; class definition, queries and
        `#superclass:` allowed; stop hook exits 1 only with unsaved changes
  - _Requirements: 13_
