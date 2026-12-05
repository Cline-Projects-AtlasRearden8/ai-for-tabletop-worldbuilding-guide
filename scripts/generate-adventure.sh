#!/bin/bash
# generate-adventure.sh - Generate a D&D 5e one-shot adventure using local AI
set -e

if [ -z "$1" ]; then
  echo "Usage: $0 <level>"
  echo "Example: $0 3"
  exit 1
fi

LEVEL="$1"

if ! command -v ollama &>/dev/null; then
  echo "Error: Ollama is not installed or not in PATH."
  echo "Install with: ./scripts/setup-ollama.sh"
  exit 1
fi

echo "=== Generating a D&D 5e one-shot adventure for level $LEVEL ==="
echo ""

PROMPT="You are a D&D 5e Game Master. Generate a complete one-shot adventure for a level $LEVEL party.

1. Title and level appropriateness
2. 3-room dungeon structure (entry, climax, conclusion)
3. 3 NPCs with names, motivations, and key dialogue
4. 1 main villain with stat block appropriate for level $LEVEL
5. Treasure appropriate to level $LEVEL
6. Hook to get the party involved
7. Countdown or time pressure element

Keep each section concise (3-5 sentences maximum). Output as markdown with clear section headers."

echo "Querying local LLM..."
echo "---"

ollama run llama3 "$PROMPT"

echo ""
echo "=== Adventure generated above ==="
echo "Save this output to a file for your session."