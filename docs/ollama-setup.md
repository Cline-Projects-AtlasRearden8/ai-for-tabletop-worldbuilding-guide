# Local LLM Setup with Ollama

This chapter walks you through installing and configuring Ollama for TTRPG use. All models run entirely on your machine — no data leaves your computer.

## Installation by Operating System

### macOS

```bash
brew install ollama
# Or download from: https://ollama.ai/download/ollama-darwin.zip
```

**Alternative:** If Homebrew is not available, download the DMG from the Ollama website and drag the Ollama app to your Applications folder. Launch it from Applications or use Spotlight to open it.

### Windows

1. Download the Windows installer from [ollama.ai](https://ollama.ai)
2. Run the `.exe` installer
3. Ollama will appear in your Start menu
4. Launch Ollama from the Start menu — it runs in the system tray

**Alternative:** If the installer doesn't work, download the zip package, extract it, and run `ollama.exe` from the extracted folder.

### Linux

```bash
curl -fsSL https://ollama.ai/install.sh | sh
```

**Distribution-specific notes:**
- **Ubuntu/Debian:** The curl | sh method works on all recent versions. If you encounter permission issues, add your user to the ollama group: `usermod -aG ollama $USER`
- **Fedora/RHEL:** May need to enable additional repositories or use the DNF package manager if available.
- **Arch Linux:** Available via `yay -S ollama` or `paru -S ollama` if you use AUR.
- **ARM devices:** On Raspberry Pi or other ARM hardware, Ollama may have arm64 support. Check the Ollama website for ARM-specific instructions.

## Available Models for TTRPGs

| Model | Size | Good For | Recommendation |
|-------|------|----------|----------------|
| `llama3` | 8B | General adventure generation, NPC dialogue | Best starting point |
| `phi3` | 3.8B | Lightweight, fast generation | Older hardware |
| `mistral` | 7B | Balanced performance | Good all-rounder |
| `nemotron` | 8B | Creative storytelling | Rich narrative output |
| `codegemma` | 7B | Rule interpretation, mechanical rules | Rules-lawyer style prompts |

### Model Size Guidelines
- **4GB VRAM or less:** Use `phi3` (3.8B) or `mistral` (7B) with some performance trade-offs
- **8GB VRAM:** `llama3` (8B) runs comfortably with room for context
- **16GB+ VRAM:** All models including larger variants run smoothly
- **CPU-only (no GPU):** `phi3` (3.8B) is the most practical choice, though generation will be slower

### Verifying Your Setup

```bash
ollama list
```

Should show your downloaded models.

```bash
ollama run llama3 "Describe a ruined cathedral in 3 sentences for my D&D game."
```

Should output fantasy text immediately. If you get a timeout error, the model may still be downloading or your hardware may be struggling with the context length.

## Privacy Notes

- Models run entirely on your hardware
- No prompts or outputs leave your machine
- You can disconnect from the internet after models are downloaded
- Your campaign world settings remain confidential
- Even if you share generated content online, the original prompts stay on your machine
- Consider using a local-only model name that doesn't reference cloud services

## Advanced Configuration

### Custom Model Parameters
You can adjust generation parameters by modifying the Modelfile:

```
FROM llama3

PARAMETER temperature 0.7
PARAMETER top_p 0.9
PARAMETER repeat_penalty 1.1
```

Create a custom Modelfile and rebuild:

```bash
ochmod +x /path/to/Modelfile
ollama create custom-llama3 -f /path/to/Modelfile
```

### Multiple Models for Different Tasks
Consider pulling multiple models for different purposes:
- `llama3` for general adventure generation and NPC creation
- `phi3` for quick, light generation when you need fast responses
- `mistral` for balanced performance across all tasks

Switch between them:

```bash
ollama run llama3 "Generate a goblin encounter..."
ollama run phi3 "What's the weather in this location?"
```

## Next Steps

Proceed to [Prompt Libraries](prompt-libraries.md) to learn how to write effective TTRPG prompts.
