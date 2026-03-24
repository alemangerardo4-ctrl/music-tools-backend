#!/bin/bash
# PUBLIC WORKS Audio Tools - Backend Installer
# One-time setup for StemSplitter and Voice2MIDI

set -e

echo "🎵 PUBLIC WORKS Audio Tools - Backend Installer"
echo "================================================"
echo ""
echo "WHAT THIS INSTALLS:"
echo "  • Python virtual environment (isolated, safe)"
echo "  • Demucs - AI stem separation library (Meta/Facebook open source)"
echo "  • Basic-Pitch - Voice to MIDI library (Spotify open source)"
echo "  • PyTorch - Machine learning framework (required by Demucs)"
echo ""
echo "WHERE:"
echo "  ~/music-tools/ (your home folder - no system changes)"
echo ""
echo "WHY:"
echo "  StemSplitter and Voice2MIDI are lightweight menu bar apps"
echo "  that use these AI libraries to process audio."
echo ""
echo "SAFETY:"
echo "  • Everything installs to YOUR home folder only"
echo "  • No system files modified"
echo "  • No admin/sudo required"
echo "  • Open source libraries only"
echo "  • Easy to uninstall (just delete ~/music-tools/)"
echo ""
echo "Installation takes ~5-10 minutes | ~2 GB disk space"
echo ""
read -p "Continue? (y/n) " -n 1 -r
eecho ""
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Installation cancelled."
    exit 1
fi
echo ""

# Create install directory
INSTALL_DIR="$HOME/music-tools"
mkdir -p "$INSTALL_DIR"
cd "$INSTALL_DIR"

echo "✓ Created install directory: $INSTALL_DIR"
echo ""

# Check for Python 3
if ! command -v python3 &> /dev/null; then
    echo "❌ Python 3 not found!"
    echo "Please install Python 3.9+ from python.org"
    exit 1
fi

PYTHON_VERSION=$(python3 --version | cut -d' ' -f2 | cut -d'.' -f1,2)
echo "✓ Found Python $PYTHON_VERSION"
echo ""

# Create virtual environment
echo "Creating Python virtual environment..."
python3 -m venv venv
source venv/bin/activate

echo "✓ Virtual environment created"
echo ""

# Upgrade pip
echo "Upgrading pip..."
pip install --quiet --upgrade pip

# Install ffmpeg check
if ! command -v ffmpeg &> /dev/null; then
    echo "⚠️  FFmpeg not found (recommended for audio conversion)"
    echo "   Install via: brew install ffmpeg"
    echo ""
fi

# Install StemSplitter dependencies
echo "──────────────────────────────────────────"
echo "Installing StemSplitter dependencies..."
echo "  • demucs (Meta's audio separation AI)"
echo "  • torch (PyTorch machine learning)"
echo "  • torchaudio (audio processing)"
echo ""
echo "This takes 5-10 minutes (downloading ~500 MB)..."
pip install --quiet demucs torch torchaudio

echo "✓ StemSplitter backend installed"
echo ""

# Install Voice2MIDI dependencies
echo "──────────────────────────────────────────"
echo "Installing Voice2MIDI dependencies..."
echo "  • basic-pitch (Spotify's voice-to-MIDI AI)"
echo "  • tensorflow-lite (ML inference)"
echo "  • librosa (audio analysis)"
echo ""
echo "This takes 3-5 minutes (downloading ~300 MB)..."
pip install --quiet basic-pitch

echo "✓ Voice2MIDI backend installed"
echo ""

# Create launcher scripts
cat > "$INSTALL_DIR/test-stemsplitter.sh" << 'EOF'
#!/bin/bash
source ~/music-tools/venv/bin/activate
python3 -c "import demucs; print('✓ StemSplitter backend ready!')"
EOF

cat > "$INSTALL_DIR/test-voice2midi.sh" << 'EOF'
#!/bin/bash
source ~/music-tools/venv/bin/activate
python3 -c "import basic_pitch; print('✓ Voice2MIDI backend ready!')"
EOF

chmod +x "$INSTALL_DIR/test-stemsplitter.sh"
chmod +x "$INSTALL_DIR/test-voice2midi.sh"

echo ""
echo "================================================"
echo "✅ Installation Complete!"
echo "================================================"
echo ""
echo "WHAT WAS INSTALLED:"
echo "  Location: $INSTALL_DIR"
echo "  Size: ~1.5-2 GB"
echo "  Libraries: demucs, basic-pitch, torch (all open source)"
echo ""
echo "NEXT STEPS:"
echo "  1. Go to: publicworks.design/tools"
echo "  2. Download StemSplitter.zip (menu bar app)"
echo "  3. Download Voice2MIDI.zip (menu bar app)"
echo "  4. Unzip both files"
echo "  5. Double-click apps to run!"
echo ""
echo "VERIFY INSTALLATION (optional):"
echo "  bash ~/music-tools/test-stemsplitter.sh"
echo "  bash ~/music-tools/test-voice2midi.sh"
echo ""
echo "TO UNINSTALL (anytime):"
echo "  rm -rf ~/music-tools"
echo ""
echo "The backend is now ready! Download the tools and start creating. 🏔️"
echo ""
