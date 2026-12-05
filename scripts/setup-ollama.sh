#!/bin/bash
# setup-ollama.sh - Install and configure Ollama for TTRPG use
set -e

echo "=== AI for Tabletop Worldbuilding: Ollama Setup ==="
echo ""

# Detect OS and install Ollama
if command -v brew &>/dev/null; then
  echo "Detected macOS — installing via Homebrew..."
  brew install ollama
elif [ -f /etc/os-release ]; then
  . /etc/os-release
  if [ "$ID" = "ubuntu" ] || [ "$ID" = "debian" ]; then
    echo "Detected Debian/Ubuntu — installing via curl..."
    curl -fsSL https://ollama.ai/install.sh | sh
  else
    echo "Unsupported Linux distribution. Please install Ollama manually from https://ollama.ai"
    exit 1
  fi
elif [ "$OSTYPE" = "msys" ] || [ "$OSTYPE" = "win32" ]; then
  echo "Windows detected — please download Ollama from https://ollama.ai"
  exit 1
else
  echo "Unknown OS. Please install Ollama from https://ollama.ai"
  exit 1
fi

echo ""
echo "Starting Ollama service..."
# Ollama starts as a background service; wait a moment
sleep 2

# Pull the default model
echo "Pulling Llama 3 model (this may take a few minutes on first run)..."
ollama pull llama3

echo ""
echo "=== Ollama is ready! ==="
echo "You can now run: ollama run llama3"
echo "Or use the generate-adventure.sh script to create adventures."