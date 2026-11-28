# Requirements: OCaml Type Shapes

## Introduction

Type Shapes lets a programmer type OCaml code into a window in a live Cuis
Smalltalk image and see every inferred type drawn as shapes, using the design
language in `docs/design-language.md`. It is display only. The audience is
programmers from dynamically typed languages.

## Glossary

- **Helper**: the `oshapes` program in `ocaml/`, which type-checks OCaml and
  prints JSON.
- **Workbench**: the Cuis window where the user types code and sees shapes.
- **Item**: one result from the helper: a value, a type definition or an error.

## Requirement 1: Type-check OCaml from the image

**User story:** As a reader, I want to type OCaml in the image and press a
button, so that I see what OCaml infers without leaving the image.

1. WHEN the user presses "Check" THEN the Workbench SHALL send the code to the
   Helper and show one result row per Item, in source order.
2. WHEN the Helper is not built or not found THEN the Workbench SHALL show a
   message naming the expected path and the build command, and SHALL NOT raise
   a debugger.
3. WHEN the Helper runs longer than 10 seconds THEN the Workbench SHALL stop
   waiting and show a timeout message.
4. The Workbench SHALL run the Helper without blocking the Morphic UI.
5. The Bridge SHALL quote every path it passes to the shell.

## Requirement 2: Show the printed type next to every shape

1. Each value row SHALL show the value's name, OCaml's printed type in a
   monospaced font, and the shape diagram.
2. Each type definition row SHALL show `type name` with its parameters and the
   card diagram.

## Requirement 3: Draw atoms

1. `int`, `float`, `string`, `bool`, `char` and `unit` SHALL each be drawn with
   the shape and colour listed in the design language.
2. Atoms SHALL be distinguishable in greyscale (different outlines).

## Requirement 4: Draw machines

1. A function type SHALL be drawn as a machine with one socket per argument and
   one plug, flattening curried arrows.
2. A socket SHALL be outlined in the silhouette of the type it accepts.
3. A function-typed argument SHALL be drawn as a nested machine inside its
   socket.
4. Labelled arguments SHALL show their label; optional arguments SHALL have a
   dashed socket rim.

## Requirement 5: Draw trays and containers

1. A tuple SHALL be drawn as a tray with `×` dividers.
2. `list`, `array`, `option` and `ref` SHALL use the container drawings from the
   design language. Any other constructor SHALL be a labelled crate with one
   window per parameter.

## Requirement 6: Draw ghosts

1. A type variable SHALL be drawn as a ghost with its letter.
2. WHEN the same type variable appears more than once in a diagram THEN every
   copy SHALL have the same colour, and different variables SHALL have
   different colours.
3. WHEN a type variable appears in a function's result but in none of its
   arguments THEN the plug SHALL be drawn hollow.

## Requirement 7: Draw cards

1. A variant definition SHALL be drawn as a card with one row per constructor,
   separated by "or" bars.
2. A record definition, or inline record, SHALL be drawn as a card with one
   labelled drawer per field; mutable drawers SHALL have a wavy border.
3. A reference to the type being defined SHALL be drawn as a small recursive
   marker, not expanded.

## Requirement 8: Draw puppets

1. An object type SHALL be drawn as a puppet with one labelled button per
   public method, each showing the method's type shape.
2. A closed object SHALL have a sealed frame; an open object (`..`) SHALL have
   a torn edge with "…".

## Requirement 9: Draw sparks

1. WHEN the Helper reports an error THEN the row SHALL show a spark icon and
   OCaml's message unchanged.
3. WHEN the error is a type clash THEN the row SHALL draw the found type and
   the expected type as shapes on either side of the spark.
2. Code after an error SHALL still be checked and drawn.

## Requirement 10: Unsupported types never break the view

1. WHEN the Helper returns `unsupported`, or a type the Workbench does not know,
   THEN it SHALL draw a crate labelled with the printed type.
2. A drawing failure in one row SHALL NOT stop other rows from drawing.

## Requirement 11: Demo and packaging

1. The Workbench SHALL offer the examples in `ocaml/examples/tour.ml` from a
   menu, so a judge can see every shape in one click.
2. A legend SHALL show every term in the design language with its shape.
3. All Cuis code SHALL be in the `TypeShapes` package, saved as
   `cuis/TypeShapes.pck.st`, and loadable into a fresh Cuis 7.9 image that has
   OSProcess.
4. The README SHALL explain how to build the Helper, load the package and open
   the Workbench.
5. A release bundle for Linux x86-64 SHALL run TypeShapes with no other
   installation: Cuis VM and image, the Helper and the OCaml standard library
   interfaces it needs, examples, and the licences of everything included.
6. The bundle SHALL pass the whole TypeShapes test suite when extracted into a
   fresh folder with no OCaml installed on the PATH.
7. The repository SHALL disclose the third-party software TypeShapes builds on
   and its licences (THIRD_PARTY.md), as the hackathon rules require.

## Requirement 12: Objects are typed by the methods they have (property-based)

Based on Rémy and Vouillon, "Objective ML: An effective object-oriented
extension to ML" (TAPOS, 1998), the design behind OCaml's objects: an object's
type is the set of its methods, and a function that calls methods gets an open
object type `< m1 : 'a; ...; .. >` inferred without annotations.

For randomly generated method sets S (an object's methods) and R (the methods
a function calls), with a fixed, reportable seed:

1. The inferred type of `fun o -> (o#r1, ..., o#rn)` SHALL be an open object
   type whose methods are exactly R.
2. Applying that function to an object with methods S SHALL type-check if and
   only if R is a subset of S. WHEN it does not THEN the error SHALL be a
   clash whose found type is the closed object with methods S and whose
   expected type is the open object with methods R.
3. The object SHALL be drawn as a sealed puppet with one button per method in
   S; the function's socket SHALL hold a torn puppet with one button per
   method in R; every diagram SHALL draw without errors.
4. WHEN a property fails THEN the test SHALL report the seed and a smallest
   failing case, found by removing methods while the property still fails.

## Requirement 13: Kiro hooks guard the live image

1. A PreToolUse hook SHALL block any Cuis MCP tool call whose code sends
   `superclass:` to a class, with a message that tells the agent to send a full
   class definition instead.
2. A Stop hook SHALL keep the agent working while the TypeShapes package in the
   live image has unsaved changes, and SHALL let it stop when Cuis is not
   running.
