# Builds the oshapes helper with the project-local opam switch (../_opam).
# Override OCAMLBIN to use another OCaml 5.5 installation.
#
# The helper is a native program, so it runs without ocamlrun. It type-checks
# against the OCaml standard library's .cmi files: by default the ones of the
# switch it was built with; with OCAMLLIB set, the ones in that folder (the
# release bundle ships them in ocaml/stdlib).
OCAMLBIN ?= $(abspath ../_opam/bin)
OCAMLOPT := $(OCAMLBIN)/ocamlopt
BUILD    := _build

.PHONY: all test clean

all: $(BUILD)/oshapes

$(BUILD)/oshapes: oshapes.ml
	mkdir -p $(BUILD)
	cp oshapes.ml $(BUILD)/
	cd $(BUILD) && $(OCAMLOPT) -I +compiler-libs ocamlcommon.cmxa oshapes.ml -o oshapes

test: all
	./test.sh

clean:
	rm -rf $(BUILD)
