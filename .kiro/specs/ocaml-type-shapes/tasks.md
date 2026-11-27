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

- [ ] 10. Tests and demo polish
  - [ ] 10.1 `TSMorphTest` offscreen drawing of all of `tour.ml`
  - [ ] 10.2 Screenshots into `docs/`
  - [ ] 10.3 README: build, load, open; save package
  - _Requirements: 11.3, 11.4_
