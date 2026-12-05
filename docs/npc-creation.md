# NPC Creation

Create memorable non-player characters for your TTRPG campaigns using local AI.

## NPC Prompt Structure

```
You are a [SYSTEM] expert. Create an NPC with the following details:

1. Name and title
2. Race/class or equivalent
3. Appearance (3-5 key descriptors)
4. Personality trait, ideal, bond, and flaw (TTRPG core)
5. Motivation (what drives them)
6. Combat statistics appropriate to the threat level
7. Unique ability or quirk that makes them memorable

Output as structured text or JSON.
```

## Example: D&D 5e Noble NPC

```
You are a D&D 5e expert. Create an NPC with the following details:

1. Name and title
2. Race/class or equivalent  
3. Appearance (3-5 key descriptors)
4. Personality trait, ideal, bond, and flaw
5. Motivation (what drives them)
6. Combat statistics appropriate for a level 3 party
7. Unique ability or quirk that makes them memorable

Output as markdown.

Example format:
**Name:** Sir Gareth of Ashbury
**Title:** Knight Commander
**Race:** Human
**Class:** Fighter 3
**Appearance:** Tall, silver-haired, wears a distinctive blue sash; always carries a rapier at his side
**Personality Trait:** I judge others by their actions, not their words.
**Ideal:** Justice. The law must be upheld for all, even those who disagree.
**Bond:** I will protect the people of my town, no matter the cost.
**Flaw:** I secretly believe I'm destined for greatness, and others are just obstacles.
**Motivation:** To expose the corruption in the city watch that framed his family for treason.
**Combat AC:** 18, HP: 45, Attacks: Longsword +6 (1d8+3 slashing)
**Unique Quirk:** Touches his rapier's hilt whenever he's being dishonest.
```

Run it:

```bash
ollama run llama3 "You are a D&D 5e expert. Create an NPC with..."
```

## YAML NPC Template

```yaml
name: "Sir Gareth of Ashbury"
title: "Knight Commander"
race: "Human"
class: "Fighter 3"
appearance: "Tall, silver-haired, wears a distinctive blue sash; always carries a rapier at his side"
personality_trait: "I judge others by their actions, not their words."
ideal: "Justice. The law must be upheld for all, even those who disagree."
bond: "I will protect the people of my town, no matter the cost."
flaw: "I secretly believe I'm destined for greatness, and others are just obstacles."
motivation: "To expose the corruption in the city watch that framed his family for treason."
combat:
  ac: 18
  hp: 45
  attacks:
    - name: "Longsword"
      dice: "1d8+3"
      damage_type: "slashing"
unique_quirk: "Touches his rapier's hilt whenever he's being dishonest."
temperature: 0.8
```

## Generating NPC Parties

Create a whole group at once:

```
You are a D&D 5e Game Master. Generate 4 NPCs for a level 3 party combat encounter. 
Include for each: name, role, appearance, key personality trait, and combat stats. 
Output as a YAML list suitable for use at the table.
```

## Integration with Adventures

When generating an adventure (see adventure-generation.md), use the same prompt style to create NPCs that fit naturally into the adventure structure. Reference room numbers, locations, and plot points from your adventure to keep everything consistent.

## Next Steps

Now that you can create NPCs, learn [Campaign Tracking](campaign-tracking.md) to organize your whole campaign.