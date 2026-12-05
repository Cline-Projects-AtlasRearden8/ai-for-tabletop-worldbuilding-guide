# Campaign Tracking

Organize your entire TTRPG campaign using local AI and simple tools — no expensive software required.

## Campaign Data Structure

Keep your campaign information in a single markdown file or YAML file that the AI can reference. Example structure:

```yaml
campaign: "The Sunken Empires"
system: "D&D 5e"
start_date: "2024-01-15"
current_session: 12

player_characters:
  - name: "Aldric"
    class: "Fighter"
    level: 5
    backstory: "Former city watch captain framed for a crime he didn't commit."
  - name: "Syla"
    class: "Ranger"
    level: 5
    backstory: "Woodland tracker seeking her missing sister."

locations:
  - name: "Oakhaven"
    type: "Village"
    description: "Coastal village where the campaign begins"
    notable_npcs: ["Elder Mira", "Captain Thorne"]
  - name: "Sunken Shrine"
    type: "Dungeon"
    level_range: "3-5"
    status: "Cleared" | "Active" | "Forsaken"

active_threads:
  - title: "Missing Villagers"
    status: "In Progress"
    last_session: 10
    hooks: ["The next disappearance is in 3 days"]
  - title: "City Corruption"
    status: "Pending"
    last_session: 8
```

## Session Note Template

After each session, take 5 minutes to journal what happened:

```
## Session 12 - The Sunken Shrine

### What Happened
- Party explored the Sunken Shrine
- Defeated Chief Skizzik
- Rescued 3 captured villagers
- Discovered the blue-water ritual

### Plot Advancement
- Missing villagers thread: RESOLVED (3 saved)
- City corruption thread: STILL PENDING
- New lead: Ancient sea statue found in shrine basement

### Experience Awarded
- Each player: 800 XP
- Milestone check: approaching level 6

### Notes for Next Session
- Players want to investigate the ancient sea statue
- The city watch is still corrupt (per earlier threads)
- Time pressure: next full moon in 2 sessions
```

## AI-Assisted Campaign Summary

Before each session, use Ollama to generate a catch-up summary:

```
Summarize the previous session of "The Sunken Empires" campaign for D&D 5e.
Include: player character updates, active plot threads, current level,
recent major events, and unresolved hooks. Keep it to 3-4 paragraphs
for quick reference at the start of session.
```

Run with Ollama to get a refresher before play.

## Location Generator

Create new locations on the fly:

```
You are a D&D 5e Game Master. Generate a location suitable for a level 4 party.
Include: name, type, description, 3 key features, potential encounters,
and a d6 rumor table. Output as markdown.
```

## Export & Backup

Since everything is text-based (markdown/YAML), you can:
- Git commit your campaign file after each session
- Store it in Dropbox/Google Drive/Proton Drive (your choice)
- Export to PDF for archival
- Version your campaign like code

## Multi-Session Campaign Planning

For long-running campaigns, consider these additional organizational patterns:

### Session Spacing and Time Jumps
Track the passage of time between sessions. Note any training, downtime activities, or aging effects on player characters. Use AI to generate downtime activities:

```
Summarize what each character did during the downtime between sessions. Include:
- Gold earned from downtime activities
- Any spells or abilities crafted or researched
- Downtime activities like training, gambling, or social encounters
- Any complications or story hooks that emerged during downtime
```

### Faction Tracking
Keep notes on the major factions in your campaign world and their current standings with the party. Useful for creating political intrigue and unexpected complications.

```
Faction: The City Watch
- Current stance: Hostile/Neutral/ Friendly (circle one)
- Key members: Captain Thorne, Lieutenant Mara
- Recent actions: Raided the party's safehouse, ignored a crime in progress
- Party's last interaction: Bribed an officer, warned off a corrupt sergeant
```

### Adventure Log
Maintain a running log of major events, monster discoveries, and plot revelations. This becomes an invaluable reference for new players joining the campaign or for refreshing your memory before a session after a long break.

## Next Steps

You now have the full suite: [Getting Started](getting-started.md), [Local LLM Setup](ollama-setup.md), [Prompt Libraries](prompt-libraries.md), [Adventure Generation](adventure-generation.md), [NPC Creation](npc-creation.md), and [Campaign Tracking](campaign-tracking.md).

## Quick Start Checklist

- [ ] Ollama installed and a model pulled
- [ ] One adventure generated using the adventure-template
- [ ] 3 NPCs created for your next session
- [ ] Campaign data file initialized
- [ ] First session notes template filled out
- [ ] Faction standings documented
- [ ] Session log started
