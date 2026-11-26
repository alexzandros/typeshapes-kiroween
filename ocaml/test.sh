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

sys.exit(1 if failures else 0)
EOF
