#!/usr/bin/env bash
# Kiro PreToolUse hook for the Cuis MCP tools.
#
# Sending `SomeClass superclass: OtherClass` to the live image only swaps the
# superclass pointer: existing instances keep their old layout, and the next
# method that touches an inherited instance variable writes past the end of
# the object. That segfaulted the Cuis VM during this project. This hook
# blocks any Cuis tool call whose code sends superclass: and tells the agent
# what to do instead.
#
# Input: the hook event as JSON on stdin. Exit 2 blocks the call; stderr goes
# to the agent.
set -u
input=$(cat)

# superclass: followed by a class name, nil or a parenthesised expression;
# not the symbol #superclass: and not part of a longer selector.
if printf '%s' "$input" | grep -Pq '(?<![#A-Za-z])superclass:\s*[A-Za-z(]'; then
	cat >&2 <<'EOF'
Blocked by the block-superclass-change hook: this code sends superclass: to a class.
That changes the superclass pointer without reshaping instances, which crashed the
Cuis VM once in this project. Send the full class definition instead, for example:
  BoxMorph subclass: #Foo instanceVariableNames: '...' classVariableNames: '' poolDictionaries: '' category: '...'
(Rename any method temporaries that clash with new instance variables first.)
EOF
	exit 2
fi
exit 0
