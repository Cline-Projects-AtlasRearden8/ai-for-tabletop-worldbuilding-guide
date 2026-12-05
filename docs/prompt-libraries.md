# Prompt Libraries for TTRPGs

Learn how to write prompts that generate useful, system-specific content for your tabletop roleplaying games.

## Prompt Structure

Every prompt in this guide follows a consistent pattern:

```
[System] + [Setting] + [Task] + [Constraints] + [Output Format]
```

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

Always mention the TTRPG system (D&D 5e, Pathfinder 2e, Call of Cthulhu, etc.). Models understand system-specific terminology better when explicitly named.

### Define Output Format

Specify JSON, bullet points, or a particular template. This makes the output directly usable at the table.

### Include Constraints

Limit length, power level, or specific elements you want to avoid. Example: "No flying monsters," "Keep treasure value under 500gp," "Maximum 3 pages."

### Use Examples

Few-shot prompting works well. Include an example in your prompt if the format is complex.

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

## Next Steps

Now that you have prompts, learn [Adventure Generation](adventure-generation.md) to create full sessions.