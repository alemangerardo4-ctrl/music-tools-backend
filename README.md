# Music Tools Backend

Backend installer for [PUBLIC WORKS](https://publicworks.design) audio tools.

## What This Is

A one-time backend installer that sets up AI libraries needed by:
- **StemSplitter** - Audio stem separation
- **Voice2MIDI** - Voice to MIDI conversion

## Our Approach

### Why a Separate Backend?

**Problem:** Embedding AI libraries (PyTorch, TensorFlow) into .app bundles is extremely difficult:
- Files are massive (500+ MB each)
- py2app/PyInstaller struggle with complex dependencies
- Build process is fragile and slow

**Solution:** Lightweight menu bar apps + shared backend
- Apps: 19 MB (just the launcher)
- Backend: 2 GB (one-time install, shared by all tools)
- Users install once, tools work forever

### Architecture

```
                 ┌─────────────────┐
                 │   Backend       │
                 │  ~/music-tools/ │
                 │                 │
                 │  • demucs       │
                 │  • basic-pitch  │
                 │  • torch        │
                 └────────┬────────┘
                          │
         ┌────────────────┴────────────────┐
         │                                 │
  ┌──────▼──────┐                  ┌──────▼──────┐
  │ StemSplitter│                  │ Voice2MIDI  │
  │    .app     │                  │    .app     │
  │   (19 MB)   │                  │   (19 MB)   │
  └─────────────┘                  └─────────────┘
```

**Apps are lightweight launchers that call the shared backend.**

---

## Installation

### One-Command Install

```bash
curl -sSL https://publicworks.design/install-backend.sh | bash
```

### What Installs

**Libraries:**
- **Demucs** (Meta/Facebook) - AI stem separation
- **Basic-Pitch** (Spotify) - Voice to MIDI
- **PyTorch** - Machine learning framework
- **Librosa** - Audio analysis

**Location:** `~/music-tools/` (your home folder)  
**Size:** ~2 GB  
**Time:** 5-10 minutes

### What Gets Installed Where

```
~/music-tools/
├── venv/                    # Python virtual environment
│   ├── bin/python3          # Python interpreter
│   └── lib/python3.*/
│       └── site-packages/   # Installed libraries
│           ├── demucs/
│           ├── basic_pitch/
│           ├── torch/
│           └── ...
├── test-stemsplitter.sh     # Verify install
└── test-voice2midi.sh       # Verify install
```

---

## Safety

- ✅ **No system changes** - Everything in your home folder
- ✅ **No admin/sudo required** - User-level install only
- ✅ **Open source** - All libraries are public, auditable
- ✅ **Easy uninstall** - Just delete `~/music-tools/`

---

## After Installation

### Download Tools

1. [StemSplitter.zip](https://github.com/alemangerardo4-ctrl/stemsplitter/releases/latest)
2. [Voice2MIDI.zip](https://github.com/alemangerardo4-ctrl/voice2midi/releases/latest)

### Use Tools

1. Unzip downloaded tools
2. Double-click .app file
3. Look for menu bar icon (🎧 or 🎵)
4. Click icon → process audio!

---

## Requirements

- **macOS:** 11.0 (Big Sur) or later
- **Python:** 3.9+ (comes with macOS)
- **Disk Space:** 2 GB for backend
- **RAM:** 4 GB minimum, 8 GB recommended

---

## Troubleshooting

### Backend install fails
```bash
# Check Python version
python3 --version  # Should be 3.9+

# Try manual install
cd ~/music-tools
python3 -m venv venv
source venv/bin/activate
pip install demucs basic-pitch
```

### Apps don't work after backend install
```bash
# Verify backend
bash ~/music-tools/test-voice2midi.sh
bash ~/music-tools/test-stemsplitter.sh

# Should see: "✓ Backend ready!"
```

### "Backend missing" error
Re-run installer:
```bash
curl -sSL https://publicworks.design/install-backend.sh | bash
```

---

## Uninstall

```bash
# Remove backend
rm -rf ~/music-tools

# Remove apps
rm -rf ~/Downloads/StemSplitter.app
rm -rf ~/Downloads/Voice2MIDI.app
```

---

## For Developers

### Building Apps

See individual repos:
- [StemSplitter source](https://github.com/alemangerardo4-ctrl/stemsplitter)
- [Voice2MIDI source](https://github.com/alemangerardo4-ctrl/voice2midi)

### Modifying Backend

Fork this repo, edit `install-backend.sh`, and host your own version.

---

## License

MIT License - Open source

---

**Part of [PUBLIC WORKS](https://publicworks.design) - Open source audio tools for creators.**
