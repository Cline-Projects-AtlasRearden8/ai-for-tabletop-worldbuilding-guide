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

Run it with Ollama:

```bash
ollama run llama3 "You are a D&D 5e Game Master. Generate a complete one-shot adventure for a level 3 party..." 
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

**Xt’lanth the Abyssal** (Water Weird, adapted): CR 3. Actions: tentacle attack, watery form (half damage from non-magical weapons).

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
  ...
temperature: 0.7
```

## Tips for Better Adventures

- **Iterate**: Don't settle on the first output. Re-roll or re-prompt if something doesn't fit.
- **Combine**: Use multiple prompts and combine the best elements.
- **World-build**: Reference your homebrew locations, deities, or factions to integrate adventures into your campaign.
- **Save**: Keep good outputs in a folder for reuse.

## Next Steps

Now that you can generate adventures, learn [NPC Creation](npc-creation.md) to build memorable characters.