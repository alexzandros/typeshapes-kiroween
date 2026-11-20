# Builds the oshapes helper with the project-local opam switch (../_opam).
# Override OCAMLBIN to use another OCaml 5.5 installation.
OCAMLBIN ?= $(abspath ../_opam/bin)
OCAMLC   := $(OCAMLBIN)/ocamlc
BUILD    := _build

.PHONY: all test clean

all: $(BUILD)/oshapes

$(BUILD)/oshapes: oshapes.ml
	mkdir -p $(BUILD)
	cd $(BUILD) && $(OCAMLC) -I +compiler-libs ocamlcommon.cma ../oshapes.ml -o oshapes

test: all
	./test.sh

clean:
	rm -rf $(BUILD)
