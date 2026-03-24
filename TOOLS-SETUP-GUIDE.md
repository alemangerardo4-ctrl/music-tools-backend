# PUBLIC WORKS Audio Tools - Setup Guide

## Two-Step Setup (One Time Only)

### Step 1: Install Backend (5-10 minutes, one time)

Open Terminal and run:

```bash
curl -sSL https://publicworks.design/install-backend.sh | bash
```

**What this does:**
- Creates `~/music-tools/` directory
- Installs Python libraries (demucs, basic-pitch)
- Takes 5-10 minutes
- **Only needed once!**

---

### Step 2: Download Tools

Once backend is installed, download any tools:

**StemSplitter:**
1. Download StemSplitter.zip
2. Unzip
3. Double-click StemSplitter.app
4. Look for 🎧 icon in menu bar
5. Click → "Separate Audio File..."

**Voice2MIDI:**
1. Download Voice2MIDI.zip
2. Unzip
3. Double-click Voice2MIDI.app
4. Look for 🎵 icon in menu bar
5. Click → "Convert Audio..."

**AudioBridge:**
1. Download AudioBridge-1.0.0.pkg
2. Double-click to install
3. Approve system extension in Privacy & Security
4. Restart Mac
5. Look for 🔊 icon in menu bar

---

## System Requirements

- **macOS:** 11.0 (Big Sur) or later
- **Python:** 3.9+ (comes with macOS)
- **Disk Space:** ~2 GB for backend libraries
- **RAM:** 4 GB minimum, 8 GB recommended

---

## Troubleshooting

### "Backend missing" error
Run backend installer: `curl -sSL publicworks.design/install-backend.sh | bash`

### Tools don't appear in menu bar
- Right-click app → Open (first launch only)
- Check Activity Monitor - search for app name

### AudioBridge won't install
- System Settings → Privacy & Security
- Approve blocked extension
- Restart Mac

---

## Uninstall

```bash
# Remove backend
rm -rf ~/music-tools

# Remove apps
rm -rf ~/Downloads/StemSplitter.app
rm -rf ~/Downloads/Voice2MIDI.app
rm -rf /Applications/AudioBridge.app

# Remove AudioBridge driver
sudo rm -rf /Library/Audio/Plug-Ins/HAL/AudioBridge.driver
sudo killall -9 coreaudiod
```

---

**Questions?** Open an issue on GitHub or contact hello@publicworks.studio
