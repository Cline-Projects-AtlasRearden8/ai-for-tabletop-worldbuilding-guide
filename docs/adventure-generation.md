# Adventure Generation

Create complete D&D or Pathfinder adventures using local AI with structured prompts and Ollama.

## Generating a One-Shot Adventure

Use this prompt structure to generate a complete adventure in one call:

```
You are a [SYSTEM] Game Master. Generate a complete one-shot adventure with the following structure:

1. Title and level appropriateness
2. 3-room dungeon or encounter structure (room 1: entry, room 2: climax, room 3: conclusion)
3. 3 NPCs with names, motivations, and key dialogue
4. 1 main villain with stat block
5. Treasure appropriate to the level
6. Hook to get the party involved
7. Countdown or time pressure element

Keep each section concise (3-5 sentences maximum). Output as markdown with clear section headers.

[Optional: Specify theme: "gothic horror," "high fantasy," "heist," "rescue mission"]
```

## Prompt Variations for Different Styles

### Horror Adventure

```
You are a D&D 5e Game Master running a gothic horror adventure. Generate a complete one-shot adventure for a level 3 party.

1. Title and level appropriateness
2. 3-room dungeon structure (entry, climax, conclusion)
3. 3 NPCs with names, motivations, and key dialogue
4. 1 main villain with stat block appropriate for level 3
5. Treasure appropriate to level 3
6. Hook to get the party involved
7. Countdown or time pressure element (e.g., curse timer, rising floodwaters)

Keep each section concise (3-5 sentences maximum). Output as markdown with clear section headers.
```

### Heist Adventure

```
You are a D&D 5e Game Master running a heist adventure. Generate a complete one-shot adventure for a level 4 party.

1. Title and level appropriateness
2. 3-room dungeon structure (entry, climax, conclusion)
3. 3 NPCs with names, motivations, and key dialogue
4. 1 main villain with stat block appropriate for level 4
5. Treasure appropriate to level 4 (heist-specific loot)
6. Hook to get the party involved
7. Countdown or time pressure element (e.g., guard rotation, safeties engaging)

Keep each section concise (3-5 sentences maximum). Output as markdown with clear section headers.
```

### Rescue Mission Adventure

```
You are a D&D 5e Game Master running a rescue mission adventure. Generate a complete one-shot adventure for a level 2 party.

1. Title and level appropriateness
2. 3-room dungeon structure (entry, climax, conclusion)
3. 3 NPCs with names, motivations, and key dialogue
4. 1 main villain with stat block appropriate for level 2
5. Treasure appropriate to level 2
6. Hook to get the party involved
7. Countdown or time pressure element (e.g., prisoner survival timer, enemy reinforcement arrival)

Keep each section concise (3-5 sentences maximum). Output as markdown with clear section headers.
```

## Example Prompt (D&D 5e)

```
You are a D&D 5e Game Master. Generate a complete one-shot adventure for a level 3 party.

1. Title and level appropriateness
2. 3-room dungeon structure
3. 3 NPCs with names, motivations, and key dialogue
4. 1 main villain with stat block
5. Treasure appropriate to level 3
6. Hook to get the party involved
7. Countdown or time pressure element

Keep each section concise (3-5 sentences maximum). Output as markdown with clear section headers.
```

## Sample Output Structure

```
# The Sunken Shrine

**Level:** 3 (appropriate for a 3rd-level party)

## The Hook

The village of Oakhaven has offered 50gp per person to investigate the Sunken Shrine, where locals have been disappearing near the submerged catacombs.

## Room 1: The Entrance

A crumbling stone archway partially submerged in knee-deep water. Murky reflections show strange carvings. A successful Perception check (DC 12) reveals disturbed silt leading inside.

## Room 2: The Sacrificial Chamber

Goblins have set up a makeshift altar. Three goblins guard a captured villager. If the party negotiates, the goblin chief wants the village's magic idol in exchange for the prisoner.

## Room 3: The Deep Sanctum

At the chamber's center, a faint blue light emanates from an underground spring. The water is enchanted — anyone who drinks it gains temporary hit points but becomes vulnerable to lightning.

## NPCs

**Chief Skizzik** (Goblin, CR 1/4): Greedy, cowardly, willing to bargain.

**Elder Mira** (Human Commoner): The village elder who hired the party; knows the shrine's history.

**Thalra** (Goblin Whelp): Chief's pet, skittish but alert.

## Villain

**Xt'lanth the Abyssal** (Water Weird, adapted): CR 3. Actions: tentacle attack, watery form (half damage from non-magical weapons).

## Treasure

- +1 dagger (1 item)
- 45gp total in mixed coin
- Minor healing potion (1)

## Time Pressure

The next full moon is in 3 days — the ritual to seal the shrine must be completed before then, or the entity beneath will rise.
```

## Reusable Prompt: `prompts/templates/adventure-template.yaml`

```yaml
name: "One-Shot Adventure"
system: "D&D 5e"
prompt: |
  You are a D&D 5e Game Master. Generate a complete one-shot adventure for a level {{level}} party.

  1. Title and level appropriateness
  2. 3-room dungeon structure (entry, climax, conclusion)
  3. 3 NPCs with names, motivations, and key dialogue
  4. 1 main villain with stat block appropriate for the level
  5. Treasure appropriate to the level
  6. Hook to get the party involved
  7. Countdown or time pressure element

  Keep each section concise (3-5 sentences maximum). Output as markdown with clear section headers.

[Optional theme: "gothic horror," "high fantasy," "heist," "rescue mission"]
temperature: 0.7
```

## Tips for Better Adventures

- **Iterate:** Don't settle on the first output. Re-roll or re-prompt if something doesn't fit. Many GMs find that 2-3 iterations yields the best results.
- **Combine:** Use multiple prompts and combine the best elements. For example, generate the map in one run, NPCs in another, and treasure in a third.
- **World-build:** Reference your homebrew locations, deities, or factions to integrate adventures into your campaign. Mentioning your specific god or city makes the adventure feel part of your world rather than a generic setting.
- **Save:** Keep good outputs in a folder for reuse. Consider creating a "library" of adventure pieces you can mix and match.
- **Difficulty fine-tuning:** If the generated villain or encounter is too easy or too hard for your party, note the party's actual performance and adjust the CR or stats accordingly in your next run.

## Common Pitfalls to Avoid

- **Overly complex rooms:** Keep each room description to 3-5 sentences maximum. The AI tends to write too much, so you may need to trim or re-prompt.
- **Forgetting the hook:** Always include a clear hook (section 6) unless you want the party to have no motivation to engage.
- **Ignoring time pressure:** A countdown element (section 7) gives the party urgency and prevents the adventure from feeling stagnant.
- **Stat block mismatches:** Always verify that the AI's generated villain stats are appropriate for your party's level and composition.

## Next Steps

Now that you can generate adventures, learn [NPC Creation](npc-creation.md) to build memorable characters that fit naturally into your generated adventures.
