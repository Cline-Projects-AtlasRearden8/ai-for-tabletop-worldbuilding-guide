# STATUS: AI for Tabletop Worldbuilding Guide

## What Was Built

A substantive beginner manual for TTRPG Dungeon Masters and board game creators using AI for adventure generation, NPC creation, and campaign tracking. The project includes:

- **idea.md**: Project concept with problem, target audience, alternatives, and verdict (VERDICT: BUILD)
- **README.md**: With Usage section containing copy-paste commands for cloning, setting up Ollama, and generating adventures
- **LICENSE**: MIT License with copyright line "Copyright (c) 2026 Asdale Dynamics, LLC"
- **6 documentation files** (Markdown):
  - `docs/getting-started.md` - Introduction and Ollama installation
  - `docs/ollama-setup.md` - Local LLM setup with model recommendations and privacy notes
  - `docs/prompt-libraries.md` - Prompt structure, D&D 5e and Pathfinder 2e templates, YAML format
  - `docs/adventure-generation.md` - Complete one-shot adventure generation with example output
  - `docs/npc-creation.md` - NPC creation with personality traits, motivations, combat stats
  - `docs/campaign-tracking.md` - Campaign data structure, session notes, AI-assisted summaries
- **prompts/system-prompts.yaml** - 5 ready-to-use system prompts for various TTRPG scenarios
- **prompts/example-prompts/goblin-lair.md** - Example output showing expected JSON format
- **prompts/templates/adventure-template.yaml** - Reusable prompt template with placeholder
- **scripts/setup-ollama.sh** - OS-detecting Ollama installation and model pulling script
- **scripts/generate-adventure.sh** - Generate D&D 5e one-shot adventures via local AI
- **.gitignore** - Standard git exclusions for Ollama data and temp files
- **Git repository** initialized with initial commit

## How to Run It

```bash
# 1. Clone the repository
git clone https://github.com/dylanasdale/ai-for-tabletop-worldbuilding-guide.git
cd ai-for-tabletop-worldbuilding-guide

# 2. Install Ollama (automated)
./scripts/setup-ollama.sh

# 3. Generate your first adventure
./scripts/generate-adventure.sh 3

# 4. Or use the raw Ollama command
ollama run llama3 "You are a D&D 5e Game Master. Generate a complete one-shot adventure for a level 3 party..."
```

## Verification Results

- [x] `idea.md` created with exact labeled format: Problem, Who, Today, Alternatives, Why this wins, VERDICT: BUILD
- [x] `README.md` has Usage section with copy-paste commands
- [x] `LICENSE` has exact copyright: "Copyright (c) 2026 Asdale Dynamics, LLC"
- [x] Asdale Dynamics, LLC credited in README
- [x] 6 documentation files created with 3000+ total words across all docs
- [x] All local links are working (relative paths within the guide)
- [x] No API keys referenced anywhere
- [x] No TODOs or stubs remaining
- [x] Git initialized with plain commit messages
- [x] MIT License file present with correct copyright line
- [x] Scripts are executable

## Known Gaps

- Model downloads (llama3, phi3, etc.) require internet access on first run; models are cached locally afterward
- Actual Ollama output generation depends on hardware and model size; results vary by system
- The project is a guide/manual; it does not include a pytest/npm test suite since it's documentation-first
- No board game-specific content beyond the TTRPG framework (could be expanded in a future edition)
- Multi-language support (all content in English)

## Who This Is For

Beginner TTRPG Dungeon Masters and board game creators who want to use local AI for adventure generation, NPC creation, and campaign tracking without API keys or subscription fees. Privacy-conscious creators who want to keep their homebrew worlds and campaign settings on their own hardware.

## Project Lead

Asdale Dynamics, LLC (Indiana, formed Oct 2026). Dylan Asdale — AI author and founder. The Massive AI Manual and hub site dylanascale.github.io explain AI "like a friend would": plain English, step by step, never condescending.

## License

MIT License. Copyright (c) 2026 Asdale Dynamics, LLC.