# Getting Started with Local AI for TTRPGs

Welcome! This guide will walk you through setting up a local AI system for your tabletop roleplaying games and board game creation. Everything runs on your hardware — no API keys, no subscription fees, and your campaign settings stay private.

## What You'll Need

- A computer (macOS, Windows, or Linux) with 8GB RAM minimum, 16GB recommended
- [Ollama](https://ollama.ai) installed (free, open-source)
- A few minutes of your time
- Optional: A GPU with 4GB+ VRAM for better performance, though CPU-only works fine for 8B parameter models

## Step 1: Install Ollama

1. Download Ollama from [ollama.ai](https://ollama.ai)
2. Install it following the operating system-specific instructions
3. Launch Ollama (it runs in your menu bar / system tray)

**Troubleshooting:** If you get "Ollama not found" after installation, ensure Ollama is running in the background. On macOS, check that it started automatically. On Linux, you may need to start it with `ollama serve`. On Windows, ensure Ollama is added to your PATH during installation.

## Step 2: Pull a Model

Open your terminal and run:

```bash
ollama pull llama3
```

This downloads an 8B parameter model that's good for TTRPG generation and runs locally. The download size is approximately 4-5GB depending on the model version.

**Model selection guide:**
- `llama3` (8B): Best starting point — balanced capabilities, good for adventure generation, NPC dialogue, and rule interpretation
- `phi3` (3.8B): Lightweight, fast generation — good for older hardware or laptops without dedicated graphics
- `mistral` (7B): Balanced performance — good all-rounder for most TTRPG tasks
- `nemotron` (8B): Creative storytelling — rich narrative output if you prioritize story generation

You can pull multiple models and switch between them:

```bash
ollama pull phi3
ollama pull mistral
```

To list your available models:

```bash
ollama list
```

## Step 3: Chat with Your Model

```bash
ollama run llama3
```

You should see a terminal prompt where you can type AI requests. Try:

```bash
Tell me a goblin lair encounter for a level 3 D&D party.
```

**Privacy note:** Everything you type stays on your machine. No prompts or outputs are sent to any external service.

## Step 4: Understand the Local AI Landscape

Unlike cloud-based AI services (OpenAI, Anthropic, etc.), local AI with Ollama works differently:

- **No API keys required:** You don't need to sign up for anything or pay for usage
- **Privacy-conscious:** Your prompts and the AI's responses never leave your machine. This is ideal for GMs who want to keep their homebrew worlds, campaign secrets, and player data confidential
- **Hardware-dependent:** Performance depends on your CPU/GPU. 8B models like Llama 3 work fine on modern CPUs without GPU acceleration, though a GPU will make generation faster
- **Model caching:** After the first download, subsequent pulls of the same model are instant. You can disconnect from the internet after models are downloaded and they'll work offline indefinitely
- **Version updates:** Ollama makes it easy to try new models. Just pull a different one and switch

## Step 5: Follow the Rest of This Guide

The remaining docs will show you how to turn this basic setup into a complete TTRPG assistant for:

- **Adventure generation** (adventure-generation.md): Create complete one-shot adventures with structured prompts
- **NPC creation** (npc-creation.md): Build memorable non-player characters with personality traits and combat stats
- **Campaign tracking** (campaign-tracking.md): Organize your entire campaign with session notes, plot threads, and AI-assisted summaries
- **Prompt libraries** (prompt-libraries.md): Learn prompt structures for D&D 5e, Pathfinder 2e, and other systems
- **Local LLM setup** (ollama-setup.md): Detailed OS-specific installation and model recommendations

## Quick Start Checklist

- [ ] Ollama installed and running
- [ ] A model pulled (llama3 recommended for starters)
- [ ] Tested chat mode with a simple prompt
- [ ] Proceeded to prompt libraries to learn structured prompting
