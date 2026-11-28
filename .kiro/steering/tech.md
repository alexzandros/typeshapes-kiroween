---
inclusion: always
---

# Tech

## OCaml side

- OCaml 5.5.1 in the project-local opam switch `_opam/` (not committed).
- `ocaml/oshapes.ml` uses compiler-libs (`ocamlcommon.cma`) to parse and
  type-check source from stdin and print JSON to stdout. The schema is
  documented at the top of that file. Bump `version` on breaking changes.
- Build with `make -C ocaml`, test with `make -C ocaml test`. There is no dune
  or ocamlfind in the switch; keep the build a plain `ocamlc` call.
- compiler-libs has no stable API. When a constructor changes shape between
  OCaml versions, fix it in `oshapes.ml` and keep the JSON stable.

## Cuis side

- Cuis Smalltalk 7.9 (image at
  `../Cuis-Smalltalk-Dev/CuisImage/Cuis7.9-8257.image`), Morphic 3.
- Drawing uses the vector canvas. Every shape morph is a `BoxMorph` subclass
  that answers `true` to `requiresVectorCanvas`; otherwise it is drawn on the
  bitmap canvas, which has no path API and fails.
- Path drawing: `aCanvas strokeWidth:color:fillColor:do:` with
  `circleCenter:radius:`, `ellipseCenter:radius:`, `moveTo:`/`lineTo:` style
  path calls inside the block, in the morph's own coordinates.
- Subprocesses: OSProcess (`OSProcess waitForCommand:`), already in the image
  with `UnixOSProcessPlugin`. Quote every path put into a shell command.
- JSON: the image's `Json` class (`Json readFrom: aStream`) answers
  dictionaries and arrays.
- Code lives in the `TypeShapes` package, saved as `cuis/TypeShapes.pck.st`.
  Save the package after each working change; saving the image is not enough
  for version control.

## Working with the live image through MCP

- `evaluate` runs code inside the VM with no sandbox. A bad primitive or a
  malformed object can segfault the VM and drop the MCP connection.
- Never change a class's superclass with `superclass:`. Always send the full
  class definition message (`BoxMorph subclass: #Foo instanceVariableNames: ...`)
  so instances get the right layout. Doing otherwise crashed the VM once.
- Morph drawing errors do not raise; the morph turns into a red box with a
  yellow cross. Take a screenshot after every visual change.
- Morph extent setters live on `BoxMorph` (`morphExtent:`), not `Morph`.
  `Point` has no `min`; use `p x min: p y`.
- `submorphs` is ordered front to back, the reverse of `addMorph:` order.
  Keep parts that have a meaningful order (sockets) in instance variables.
- Before adding an instance variable, rename any method temporaries with the
  same name, or the class definition fails with a clashing-variable error.
- The helper must write nothing but JSON to stdout. Warnings are disabled in
  `oshapes.ml`, and the bridge sends stderr to its own file.
- `MenuMorph popUpInWorld` needs the running world, which is nil in code run
  through MCP. Use `popUpInWorld: (self world ifNil: [ UISupervisor ui ])`.
- New windows are repositioned after `openInWorld`; set `morphPosition:` in a
  later evaluation if a screenshot needs a fixed layout.
- Do not wait with `Delay` inside a test for work handed to
  `UISupervisor whenUIinSafeState:`; tests run in the UI process and would
  block it. Use the synchronous path (`TSWorkbench>>checkNow`) in tests.
- `LinearLayoutMorph>>separation:` sets both the gap between items and the
  padding around them. Use `gap:` and `padding:` separately.
- `openInWorld` adds a window to the world later, not immediately. In tests,
  build windows without opening them (`TSWorkbenchWindow new model: m;
  buildMorphicWindow`), or deleted test windows reappear afterwards.
- `PluggableScrollPane>>vScrollBarValue:` takes a fraction from 0 to 1.

## Release bundle

- `scripts/build-bundle.sh` builds it from git HEAD of Cuis-Smalltalk-Dev;
  `scripts/verify-bundle.sh` must pass before a release is published.
- A fresh Cuis image needs `-u` (CoreUpdates) before it can read package files
  saved by an updated image.
- Startup scripts (`-s`) are compiled before they run: refer to classes they
  load with `Smalltalk at: #Name`, not by name.
- Every class TypeShapes uses from outside the Cuis base image must come from
  a declared package requirement (`OSProcess`, `JSON`). The dev image has
  extra packages loaded, so only the bundle verification catches a missing one.
- Run test suites one at a time, never in parallel tool calls. Concurrent
  helper runs can hit the 10-second timeout, and TSBridgeTest counts temp
  files, so parallel runs produce false failures.
- `TestCase` in Cuis has no `fail:`; use `assert: false description:`.
