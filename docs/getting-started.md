# Getting Started with Local AI for TTRPGs

Welcome! This guide will walk you through setting up a local AI system for your tabletop roleplaying games and board game creation. Everything runs on your hardware — no API keys, no subscription fees, and your campaign settings stay private.

## What You'll Need

- A computer (macOS, Windows, or Linux) with 8GB RAM minimum, 16GB recommended
- [Ollama](https://ollama.ai) installed (free, open-source)
- A few minutes of your time

## Step 1: Install Ollama

1. Download Ollama from [ollama.ai](https://ollama.ai)
2. Install it following the operating system-specific instructions
3. Launch Ollama (it runs in your menu bar / system tray)

## Step 2: Pull a Model

Open your terminal and run:

```bash
ollama pull llama3
```

This downloads a 8B parameter model that's good for TTRPG generation and runs locally.

## Step 3: Chat with Your Model

```bash
ollama run llama3
```

You should see a terminal prompt where you can type AI requests. Try:

```
Tell me a goblin lair encounter for a level 3 D&D party.
```

## Step 4: Follow the Rest of This Guide

The remaining docs will show you how to turn this basic setup into a complete TTRPG assistant for adventure generation, NPC creation, and campaign tracking.

---

**Tip**: If you get an " Ollama not found" error, make sure Ollama is running and your PATH includes its installation directory.