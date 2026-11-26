# The Type Shapes design language

A type is a shape. A value fits a place only if its shape matches the hole.
The type checker is the person who tries every piece before the program runs.

Every diagram shows OCaml's printed type underneath, so the shape and the
notation are always learned together. The vocabulary below is language-neutral:
the same shapes describe Haskell, Scala, F#, PureScript, ReScript and Gleam
types. OCaml is the first language we read them from.

## Vocabulary

| Term | Means | OCaml |
|---|---|---|
| atom | a base type | `int`, `float`, `string`, `bool`, `char`, `unit` |
| machine | a function | `a -> b` |
| socket | a machine's input, cut in the shape it accepts | the `a` in `a -> b` |
| plug | a machine's output | the `b` in `a -> b` |
| tray | several shapes carried together | `a * b` |
| container | a shape wrapped by a type constructor | `a list`, `a option`, `a ref` |
| card | the definition of a named type | `type t = ...` |
| drawer | a labelled record field | `{ name : string }` |
| ghost | a type variable | `'a` |
| puppet | an object, a panel of methods | `< speak : string >` |
| crate | a type we do not open: abstract or unsupported | `Buffer.t` |
| spark | two shapes that do not fit: a type error | `1 + "2"` |

## Atoms

| Type | Shape | Colour |
|---|---|---|
| `int` | square | pumpkin orange `#F28C28` |
| `float` | circle | slime teal `#2BB3A3` |
| `string` | long rounded ribbon | moss green `#7BC043` |
| `bool` | triangle | potion purple `#9B5DE5` |
| `char` | diamond | candle yellow `#F5D547` |
| `unit` | hollow ring with a thick rim | bone grey `#C9C5BA` |

Shapes differ in outline, not only colour, so the language works for
colour-blind readers and in greyscale screenshots.

## Machines (functions)

A machine is a dark box. On its left are sockets, on its right one plug.

- A socket is a notch cut in the silhouette of the type it accepts: an atom
  or ghost is drawn as a dark hole rimmed in its colour. An `int` socket is a
  square hole; a `string` socket is a ribbon-shaped slot. The plug is drawn
  solid: holes go in, solid shapes come out.
- `a -> b -> c` is drawn as one machine with two sockets and one plug. A thin
  seam between the sockets shows that feeding the first one gives back a
  smaller machine (currying), without making the reader learn the word.
- A socket whose shape is itself a machine is a higher-order function:
  `(a -> b) -> c` has a machine-shaped socket.
- Labelled arguments (`~name:`) write the label on the socket. Optional
  arguments (`?name:`) draw the socket with a dashed rim.

## Trays (tuples)

Shapes sit side by side on one flat tray with `×` dividers: "this AND that".

## Containers

| Constructor | Drawing |
|---|---|
| `list` | a deck: three offset sheets, each holding a copy of the shape, "any number of these". Sheets are opaque so see-through ghosts do not blur together |
| `array` | a row of equal cells |
| `option` | a box split by a dashed line: the shape on one side, empty on the other, "maybe" |
| `ref` | a box with a hinged lid: a cell you can open and change |
| any other `('a, 'b) t` | a labelled crate with one window per parameter |

## Cards (type definitions)

- A variant is a card with rows separated by "or" bars. Each row has the
  constructor name on an amber chip and the shape or tray it carries.
  Exactly one row is ever filled.
- A record is a card with labelled drawers. A `mutable` drawer has a wavy
  gold border and a small key: its contents can change.
- A type alias (`type id = int`) is a card holding the shape it names; an
  abstract type is a card holding a crate labelled "abstract".
- A recursive reference (a `tree` inside a `tree`) is drawn as a small copy of
  the card's silhouette with a curling arrow, not by drawing the card again.

## Ghosts (type variables)

A ghost is a translucent shape with a wavy bottom edge, two eyes and a large
bold letter.

- A ghost can take any shape, but once it does, every copy of that ghost must
  take the same shape. This is the whole idea of generic code.
- Within one diagram each letter keeps one colour, so `'a -> 'a` reads as "the
  same ghost goes in and comes out". Colours are handed out in reading order
  from a saturated palette drawn at 70% opacity: ice blue `#6EC6FF`, magenta
  `#FF5CC8`, lime `#C6FF4D`, coral `#FF8A5C`, violet `#B58CFF`, aqua `#4DFFD2`.
- A ghost that appears only on the plug side (`'a -> 'b`) is a machine that
  never delivers: the plug is drawn hollow. This applies only to the whole
  value's machine. Inside `('a -> 'b) -> 'a list -> 'b list` the caller
  decides what `'b` is, so that inner plug stays solid.

## Puppets (objects)

A puppet is a control panel with one button per method, each button showing
its type.

- A closed puppet (`< speak : string >`) has a sealed frame: exactly these
  methods.
- An open puppet (`< speak : 'a; .. >`) has a torn right edge with "…": "anything
  with at least these buttons fits". This is duck typing, checked before the
  program runs, and it is the bridge to Python, Ruby and JavaScript readers.

## Sparks (type errors)

For a type clash ("this has type X but an expression was expected of type
Y"), the shape OCaml found and the shape it expected are drawn side by side,
captioned "found" and "expected", with a red spark burst between them. The
helper reads both types from OCaml's unification trace, so they are real
shapes, not parsed text. OCaml's message is shown next to them, unchanged.
Other errors (syntax errors, unbound names) show the spark alone.

## Crates

Anything outside the supported subset is a closed crate labelled with its
printed type. The diagram still renders.
