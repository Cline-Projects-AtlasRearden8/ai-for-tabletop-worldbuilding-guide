# Prompt Libraries for TTRPGs

Learn how to write prompts that generate useful, system-specific content for your tabletop roleplaying games.

## Prompt Structure

Every prompt in this guide follows a consistent pattern:

```
[System] + [Setting] + [Task] + [Constraints] + [Output Format]
```

### Expanded Prompt Formula

- **[System]**: The TTRPG system and role (e.g., "D&D 5e Game Master", "Pathfinder 2e expert")
- **[Setting]**: The campaign setting, location, time period, or specific context (e.g., "gothic horror", "high fantasy", "city of Oakhaven")
- **[Task]**: What you want the AI to generate (e.g., "Create a goblin lair encounter", "Generate a rumor", "Create an NPC noble")
- **[Constraints]**: Length limits, power level restrictions, elements to avoid, format requirements (e.g., "Keep it to 3 pages", "No flying monsters", "Output as JSON with keys: monsters, treasure")
- **[Output Format]**: Exact structure for the output (e.g., "markdown with section headers", "JSON with specific keys", "YAML list", "bullet points with subsections")

## D&D 5e Prompt Template

```
You are an experienced Dungeon Master running D&D 5e. Generate a [ENCOUNTER TYPE] for a [LEVEL]-level party.
Include: monster stats, terrain description, and tactical objectives.
Keep it system-legal and balance CR appropriately. Output in JSON format.
```

## Pathfinder 2e Prompt Template

```
You are a Pathfinder 2e Game Master. Create a [SCENARIO TYPE] encounter at [XP VALUE] XP.
Include monster abilities, environmental hazards, and treasure.
Format as a playable encounter block.
```

## Prompt Library Files

The `prompts/` directory contains ready-to-use prompt files:

- `prompts/system-prompts.yaml` - YAML-defined prompts for various scenarios
- `prompts/templates/` - Reusable prompt templates you can fill in
- `prompts/example-prompts/` - Example outputs showing expected format

## Writing Effective Prompts

### Be Specific About System

Always mention the TTRPG system (D&D 5e, Pathfinder 2e, Call of Cthulhu, etc.). Models understand system-specific terminology better when explicitly named. Without the system label, the AI may default to generic fantasy assumptions.

### Define Output Format

Specify JSON, bullet points, or a particular template. This makes the output directly usable at the table. Instead of "Generate some goblins," use "Generate 3 goblin stat blocks as JSON with keys: name, ac, hp, attacks, abilities."

### Include Constraints

Limit length, power level, or specific elements you want to avoid. Example: "No flying monsters," "Keep treasure value under 500gp," "Maximum 3 pages," "No characters with evil alignment."

### Use Examples

Few-shot prompting works well. Include an example in your prompt if the format is complex. Show the AI exactly what the output should look like:

```
Generate 3 goblins as JSON: {"goblins": [{"name": "", "ac": 15, "hp": 7, "attacks": [{"name": "scimitar", "dice": "1d6+2"}]}]}
```

## YAML Prompt Format

```yaml
- name: "Goblin Lair"
  system: "D&D 5e"
  prompt: |
    You are a D&D 5e Dungeon Master. Generate a goblin lair encounter 
    for a level 3 party. Include 3 goblin stats, lair actions, and 
    treasure type. Output as JSON with keys: monsters, treasure, lair_actions.
  temperature: 0.7
```

## System-Specific Prompt Patterns

### D&D 5e
- Emphasize "system-legal" stats and CR balancing
- Reference Player's Handbook terminology when possible
- Use terms like "advantage," "disadvantage," "saving throw DC"
- Include tactical objectives and terrain features

### Pathfinder 2e
- Emphasize accurate ability text and trait interactions
- Include XP values and hazard levels
- Reference core rulebook terminology (proficiency, item level, etc.)
- Note resistances, weaknesses, and immunities

### Call of Cthulhu
- Focus on investigation leads and sanity mechanics
- Include monster lore and mythos knowledge checks
- Note CTHLH die rolls and Sanity loss values

### Generic/System-Agnostic
- Avoid system-specific jargon unless desired
- Focus on narrative description and story hooks
- Use clear, unambiguous language for any system you do reference

## Few-Shot Prompting Examples

Here are complete few-shot prompts you can use or adapt:

### Generating a D&D 5e Monster

```yaml
- name: "D&D 5e Monster Generator"
  system: "D&D 5e"
  prompt: |
    You are a D&D 5e Dungeon Master. Generate one monster stat block for a CR 3 creature.
    Include: creature name, type, alignment, AC, HP, attack actions with damage dice, 
    and one special ability. Output as JSON with keys: name, type, alignment, ac, hp, 
    attacks (with name, dice, to_hit, damage_type), abilities.
  temperature: 0.7
```

### Generating a Town Rumor

```yaml
- name: "Town Rumor Generator"
  system: "D&D 5e"
  prompt: |
    You are a D&D 5e Game Master. Generate a town rumor for a class town.
    Include: rumor text, truth level (fact/embellishment/fabrication), and who might
    know it's false. Output as JSON with keys: text, truth_level, known_to_be_false_by.
  temperature: 0.6
```

## Common Prompt Mistakes to Avoid

- **Vague system mention:** Saying "D&D" without specifying edition or being unclear
- **Missing output format:** Not specifying how the output should be structured
- **Too many constraints:** Over-constraining the AI leads to generic or rejected outputs
- **Inconsistent formatting:** Using different format requests in the same prompt
- **Forgetting temperature:** Different tasks benefit from different temperature settings (0.2-0.3 for deterministic stats, 0.7-0.8 for creative content)

## Next Steps

Now that you have prompts, learn [Adventure Generation](adventure-generation.md) to create full sessions.
