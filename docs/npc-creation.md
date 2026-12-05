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
3. Appearance (3-5 descriptors)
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

## Advanced NPC Creation Techniques

### Personality Systems
The TTRPG standard of Trait/Ideal/Bond/Flaw gives you a solid foundation, but you can enrich NPCs further with additional dimensions:

- **Speech patterns:** Does the NPC use formal language, slang, stutters, or catchphrases?
- ** moral alignment:** Lawful, Neutral, Chaotic combined with Good, Neutral, Evil gives a 9-point alignment grid.
- **Backstory hooks:** Each NPC has a defining past event that shapes their current motivations.
- **Relationship map:** How does this NPC relate to other NPCs in your campaign? Allies, rivals, unknown connections?
- **Secret identity:** Many NPCs have a hidden aspect they keep concealed from the party.

### Combat Stat Customization
When generating combat stats for NPCs, consider the party's makeup:

- **Martial-heavy parties:** Increase NPC AC and HP slightly to survive initial strikes.
- **Magic-heavy parties:** Give NPCs magic resistance or anti-magic abilities.
- **Stealth-focused parties:** Add perception bonuses and alertness features to NPCs.
- **Mix of everything:** Balance stats across defense, offense, and utility.

### Memorable Quirks Table
When you need inspiration, use these d6 tables to assign quirks:

#### d6 Quirk Table
1. Touches his rapier's hilt whenever he's being dishonest.
2. Always orders the same dish at the tavern, even when it's unavailable.
3. Has a distinctive laugh that can be heard from across the room.
4. Never goes anywhere without a lucky charm or token.
5. Speaks in the third person about themselves.
6. Has a phobia or aversion they openly acknowledge.

#### d6 Motivation Table
1. Personal revenge against a specific individual or group.
2. Protection of a loved one or valuable possession.
3. Ambition for power, status, or recognition.
4. Duty to a code, organization, or ideology.
5. Search for a lost artifact, person, or knowledge.
6. Desire to prove oneself worthy of respect or inheritance.

## Integration with Adventures

When generating an adventure (see adventure-generation.md), use the same prompt style to create NPCs that fit naturally into the adventure structure. Reference room numbers, locations, and plot points from your adventure to keep everything consistent. NPCs generated this way feel like they belong in the same world rather than being randomly generated.

## Next Steps

Now that you can create NPCs, learn [Campaign Tracking](campaign-tracking.md) to organize your whole campaign.
