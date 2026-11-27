#!/usr/bin/env bash
# Checks that oshapes emits valid JSON with the expected inferred types.
set -euo pipefail
cd "$(dirname "$0")"
BIN=_build/oshapes

python3 - "$BIN" <<'EOF'
import json, subprocess, sys

def run(src):
    out = subprocess.run([sys.argv[1]], input=src, capture_output=True, text=True, check=True).stdout
    return json.loads(out)

failures = 0
def check(name, cond):
    global failures
    print(("ok   " if cond else "FAIL ") + name)
    failures += 0 if cond else 1

doc = run(open("examples/tour.ml").read())
check("version is 1", doc["version"] == 1)
vals = {i["name"]: i for i in doc["items"] if i["kind"] == "val"}
types = {i["name"]: i for i in doc["items"] if i["kind"] == "type"}
errors = [i for i in doc["items"] if i["kind"] == "error"]

expected = {
    "answer": "int",
    "shout": "string -> string",
    "id": "'a -> 'a",
    "compose": "('a -> 'b) -> ('c -> 'a) -> 'c -> 'b",
    "map": "('a -> 'b) -> 'a list -> 'b list",
    "maybe_user": "string option",
    "birthday": "person -> unit",
    "talk": "< speak : 'a; .. > -> 'a",
}
for name, printed in expected.items():
    check(f"{name} : {printed}", vals.get(name, {}).get("printed") == printed)

m = vals["map"]["type"]
check("map ghosts named in reading order",
      m["arg"]["arg"]["name"] == "a" and m["arg"]["res"]["name"] == "b")
check("talk takes an open object", vals["talk"]["type"]["arg"]["k"] == "object"
      and vals["talk"]["type"]["arg"]["open"] is True)
check("duck is a closed object", vals["duck"]["type"]["k"] == "object"
      and vals["duck"]["type"]["open"] is False)
check("tree is a recursive variant", [c["name"] for c in types["tree"]["variant"]] == ["Leaf", "Node"])
check("person.age is mutable", [f["mutable"] for f in types["person"]["record"]] == [False, True])
check("two type errors reported", len(errors) == 2)
check("error message mentions string vs int",
      "string" in errors[0]["message"] and "int" in errors[0]["message"])
check("1 + \"2\": got string, expected int",
      errors[0]["got"]["name"] == "string" and errors[0]["expected"]["name"] == "int")
check("talk 42: got int, expected an open object",
      errors[1]["got"]["name"] == "int" and errors[1]["expected"]["k"] == "object"
      and errors[1]["expected"]["open"] is True)
check("syntax errors carry no clash", "got" not in run("let x = ;;")["items"][0])

esc = run('let s = "quote \\" backslash \\\\ tab";;\nlet bad = "a\\tb" + 1;;')
check("JSON escaping survives quotes and tabs", esc["items"][0]["kind"] == "val")
check("syntax errors become error items", run("let x = ;;")["items"][0]["kind"] == "error")

warned = subprocess.run([sys.argv[1]], input='let join ?(sep = ", ") ~words = String.concat sep words;;',
                        capture_output=True, text=True, check=True)
check("warnings are not printed", warned.stderr == "" and json.loads(warned.stdout)["items"][0]["name"] == "join")

# The release bundle ships the stdlib .cmi files and points OCAMLLIB at them.
import os, shutil, tempfile, glob
stdlib = subprocess.run(["../_opam/bin/ocamlc", "-where"], capture_output=True, text=True).stdout.strip()
with tempfile.TemporaryDirectory() as tmp:
    for f in glob.glob(os.path.join(stdlib, "*.cmi")):
        shutil.copy(f, tmp)
    env = dict(os.environ, OCAMLLIB=tmp)
    out = subprocess.run([sys.argv[1]], input="let xs = List.map succ [1];;", capture_output=True, text=True, env=env).stdout
    check("works with only the stdlib .cmi files in OCAMLLIB",
          json.loads(out)["items"][0]["printed"] == "int list")
    env = dict(os.environ, OCAMLLIB=os.path.join(tmp, "missing"))
    out = subprocess.run([sys.argv[1]], input="let xs = List.map succ [1];;", capture_output=True, text=True, env=env).stdout
    check("a wrong OCAMLLIB gives an error item, not a crash", json.loads(out)["items"][0]["kind"] == "error")

# A bundle layout: <dir>/_build/oshapes next to <dir>/stdlib. With OCAMLLIB
# unset, the helper must use that stdlib, not the one it was built with.
with tempfile.TemporaryDirectory() as tmp:
    os.makedirs(os.path.join(tmp, "_build"))
    os.makedirs(os.path.join(tmp, "stdlib"))
    shutil.copy(sys.argv[1], os.path.join(tmp, "_build", "oshapes"))
    env = {k: v for k, v in os.environ.items() if k not in ("OCAMLLIB", "CAMLLIB")}
    helper = os.path.join(tmp, "_build", "oshapes")
    with open(os.path.join(tmp, "stdlib", "stdlib.cmi"), "wb") as f:
        f.write(b"not a cmi")
    out = subprocess.run([helper], input="let n = 1;;", capture_output=True, text=True, env=env).stdout
    check("a bundled stdlib next to the helper is the one used",
          json.loads(out)["items"][0]["kind"] == "error")
    for f in glob.glob(os.path.join(stdlib, "*.cmi")):
        shutil.copy(f, os.path.join(tmp, "stdlib"))
    out = subprocess.run([helper], input="let xs = List.map succ [1];;", capture_output=True, text=True, env=env).stdout
    check("and it works when the .cmi files are real",
          json.loads(out)["items"][0]["printed"] == "int list")

sys.exit(1 if failures else 0)
EOF
