# Homebrew Tap for AFM & Vesta

This Homebrew tap provides:
- **[AFM](https://github.com/scouzi1966/maclocal-api)** - Apple Foundation Models API server with OpenAI-compatible endpoints
- **[Vesta](https://github.com/scouzi1966/vesta-mac-dist)** - macOS AI chat app with Apple Intelligence, MLX, and llama.cpp backends

## Installation

```bash
# Add the tap
brew tap scouzi1966/afm

# Install AFM (CLI server)
brew install afm

# For staging, use a separate installation in place of stable AFM
# brew install afm-staging

# Install Vesta (macOS app)
brew install --cask vesta-mac
```

`afm-staging` is an immutable, manually qualified candidate. It is separate
from the rolling `afm-next` nightly channel and conflicts with both `afm` and
`afm-next` because all three provide the `afm` executable.

---

## AFM - Apple Foundation Models API

### [Stable AFM v0.9.23](https://github.com/scouzi1966/maclocal-api/releases/tag/v0.9.23)

AFM 0.9.23 adds [per-model MLX profiles](https://github.com/scouzi1966/maclocal-api/blob/v0.9.23/docs/inference-profiles.md). Run `afm mlx --profile-list` to inspect the presets.

For an existing stable installation, run

```bash
brew update
brew upgrade scouzi1966/afm/afm
afm --version
```

To run the previous version alongside the current one, use

```bash
brew install --skip-link scouzi1966/afm/afm@0.9.22
"$(brew --prefix scouzi1966/afm/afm@0.9.22)/bin/afm" --version
```

### Requirements

- Apple Silicon and macOS 26 or later.
- For Apple Foundation Models, enable Apple Intelligence in System Settings → Apple Intelligence & Siri.
- For MLX, allow space for the model weights. AFM can download them on first use.

### Usage

```bash
# Start server (default port 9999)
afm

# Start with custom port and verbose logging
afm --port 8080 --verbose

# Single prompt mode
afm -i "you are a pirate, speak in pirate jargon" -s "Explain quantum computing"

# Pipe input support
echo "What is the meaning of life?" | afm
git log --oneline | head -5 | afm -i "summarize"
```

### Features

- OpenAI API Compatible - Works with existing OpenAI client libraries
- Apple Foundation Models - Uses Apple's on-device language models
- Privacy-First - All processing happens locally on your device
- MLX inference with locally cached model weights
- CLI Composability - Accepts piped input from other commands

---

## Vesta - macOS AI Chat App

### Latest: v0.9.7

- **Qwen 3.6 and Gemma 4 MLX support** aligned with maclocal-api
- **Vision capabilities** with Qwen3-VL model (describe images, analyze screenshots)
- **Continuity Camera** input (capture photos directly from iPhone/iPad)
- **Code syntax highlighting** for 20+ programming languages
- **LaTeX math rendering** with KaTeX
- **GitHub Flavored Markdown** rendering

### Requirements

- **macOS 26+** (Tahoe)
- **Apple Silicon Mac** (M1/M2/M3/M4 series)

### Features

- Apple Intelligence integration for on-device AI
- Vision mode for image understanding (llama.cpp + Qwen3-VL)
- MLX backend for Apple Silicon optimized inference
- llama.cpp backend for GGUF model support
- Voice input with speech-to-text
- Developer ID signed and Apple notarized

---

## Documentation

- AFM: https://github.com/scouzi1966/maclocal-api
- Vesta: https://github.com/scouzi1966/vesta-mac-dist

## License

MIT License - see the respective repositories for details.
