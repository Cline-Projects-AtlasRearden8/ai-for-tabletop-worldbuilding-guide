# Local LLM Setup with Ollama

This chapter walks you through installing and configuring Ollama for TTRPG use. All models run entirely on your machine — no data leaves your computer.

## Installation by Operating System

### macOS

```bash
brew install ollama
# Or download from: https://ollama.ai/download/ollama-darwin.zip
```

### Windows

1. Download the Windows installer from [ollama.ai](https://ollama.ai)
2. Run the `.exe` installer
3. Ollama will appear in your Start menu

### Linux

```bash
curl -fsSL https://ollama.ai/install.sh | sh
```

## Available Models for TTRPGs

| Model | Size | Good For | Recommendation |
|-------|------|----------|----------------|
| `llama3` | 8B | General adventure generation, NPC dialogue | Best starting point |
| `phi3` | 3.8B | Lightweight, fast generation | Older hardware |
| `mistral` | 7B | Balanced performance | Good all-rounder |
| `nemotron` | 8B | Creative storytelling | Rich narrative output |

Pull a model:

```bash
ollama pull llama3
```

## Verifying Your Setup

```bash
ollama list
```

Should show your downloaded models.

```bash
ollama run llama3 "Describe a ruined cathedral in 3 sentences for my D&D game."
```

Should output fantasy text immediately.

## Privacy Notes

- Models run entirely on your hardware
- No prompts or outputs leave your machine
- You can disconnect from the internet after models are downloaded
- Your campaign world settings remain confidential

## Next Steps

Proceed to [Prompt Libraries](prompt-libraries.md) to learn how to write effective TTRPG prompts.