# Third-party software

TypeShapes was written for Kiroween 2026. It builds on the following
open-source software, which it uses but did not write. All of it is included
in the release bundle under its own licence; the repository itself contains
only TypeShapes' own code.

| Component | Used for | Licence | Source |
|---|---|---|---|
| Cuis Smalltalk 7.9 (image and OpenSmalltalk VM) | the live image TypeShapes runs in, Morphic 3 vector graphics | MIT | https://github.com/Cuis-Smalltalk/Cuis-Smalltalk-Dev |
| OSProcess | running the OCaml helper from the image | MIT | https://github.com/Cuis-Smalltalk/OSProcess |
| OCaml 5.5 compiler-libs and standard library | type inference in `ocaml/oshapes.ml`; the bundle ships the stdlib `.cmi` files | LGPL 2.1 with the OCaml static linking exception | https://github.com/ocaml/ocaml |
| Cuis-MCPServer | development only: lets Kiro work inside the live image. Not part of TypeShapes or the bundle | MIT | https://github.com/hernanwilkinson/Cuis-MCPServer |

Fonts (JetBrains Mono, DejaVu Sans, Source Sans 3) come with Cuis Smalltalk
under their own open licences.
