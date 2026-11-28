#!/usr/bin/env bash
# Kiro Stop hook: before the agent ends its turn, ask the live Cuis image
# whether the TypeShapes package has changes that are not written to
# cuis/TypeShapes.pck.st. Work that only lives in the image is lost on a VM
# crash and is invisible to git, so the agent is told to keep working and save.
#
# Exit 1 makes the agent continue; exit 0 lets it stop. If Cuis is not
# running there is nothing to check, so the hook lets it stop.
set -u
URL=${TYPESHAPES_CUIS_MCP_URL:-http://127.0.0.1:2358/mcp}

response=$(curl -s -m 5 -X POST "$URL" -H 'Content-Type: application/json' \
	-d '{"jsonrpc":"2.0","id":1,"method":"tools/call","params":{"name":"unsaved_packages","arguments":{}}}') || exit 0

if printf '%s' "$response" | grep -q 'TypeShapes'; then
	message="The TypeShapes package has unsaved changes in the Cuis image. Save it with the save_package tool (TypeShapes), run the TypeShapes-Tests, and commit cuis/TypeShapes.pck.st before finishing."
	echo "$message"
	echo "$message" >&2
	exit 1
fi
exit 0
