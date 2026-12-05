# Example: Goblin Lair Encounter

**Generated using:** `ollama run llama3 "You are a D&D 5e Dungeon Master. Generate a goblin lair encounter for a level 3 party..."`

## encounter_json

```json
{
  "monsters": [
    {
      "name": "Goblin",
      "count": 5,
      "stat_block": "Goblin (MM p. 184): AC 15, HP 7, attacks: Scimitar +5 (1d6+2 piercing) or Shortbow +5 (1d6+2 piercing)"
    },
    {
      "name": "Goblin Warchief",
      "count": 1,
      "stat_block": "Goblin Warchief (MM p. 185): AC 16, HP 33, attacks: Scimitar +6 (1d6+3 piercing), Dog +4 (1d4+3 piercing)"
    }
  ],
  "treasure": {
    "type": "Standard (50gp per character)",
    "items": ["Masterwork shortbow", "2 potions of healing", "Goblin chief's badge"]
  },
  "lair_actions": [
    "Sneaky goblins drop caltrops in adjacent corridors.",
    "Goblins can use the lair's ventilation shafts to appear undetected on a 1-2 on d6.",
    "Poisoned well water: anyone drinking must succeed on a DC 11 Con save or be poisoned for 1 minute."
  ]
}
```

## Running the Prompt

```bash
ollama run llama3 "You are a D&D 5e Dungeon Master. Generate a goblin lair encounter for a level 3 party. Output as JSON with monsters, treasure, and lair_actions."
```