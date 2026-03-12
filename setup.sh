#!/usr/bin/env bash
# ============================================================
# aaai-paper-tutorial — One-click environment setup
# Usage: bash setup.sh
# ============================================================
set -e

echo "=============================================="
echo "  AAAI Paper Writing Toolkit — Setup"
echo "=============================================="
echo ""

ERRORS=0

# ── 1. Node.js ──────────────────────────────────────────────
echo "[1/5] Checking Node.js..."
if command -v node &>/dev/null; then
    NODE_VER=$(node --version)
    echo "  OK: Node.js $NODE_VER"
else
    echo "  NOT FOUND. Attempting install via winget..."
    if command -v winget &>/dev/null; then
        winget install OpenJS.NodeJS.LTS --accept-source-agreements --accept-package-agreements
        echo "  Installed. Please restart your terminal, then re-run this script."
        exit 1
    else
        echo "  ERROR: winget not available. Install Node.js manually: https://nodejs.org"
        ERRORS=$((ERRORS + 1))
    fi
fi

# ── 2. Python ───────────────────────────────────────────────
echo "[2/5] Checking Python..."
if command -v python &>/dev/null; then
    PY_VER=$(python --version 2>&1)
    echo "  OK: $PY_VER"
elif command -v python3 &>/dev/null; then
    PY_VER=$(python3 --version 2>&1)
    echo "  OK: $PY_VER"
else
    echo "  NOT FOUND. Attempting install via winget..."
    if command -v winget &>/dev/null; then
        winget install Python.Python.3.12 --accept-source-agreements --accept-package-agreements
        echo "  Installed. Please restart your terminal, then re-run this script."
        exit 1
    else
        echo "  ERROR: winget not available. Install Python manually: https://python.org"
        ERRORS=$((ERRORS + 1))
    fi
fi

# ── 3. LaTeX (optional) ────────────────────────────────────
echo "[3/5] Checking LaTeX (optional — for local PDF compilation)..."
if command -v xelatex &>/dev/null; then
    LATEX_VER=$(xelatex --version 2>&1 | head -1)
    echo "  OK: $LATEX_VER"
else
    echo "  Not found (optional). You can use Overleaf for cloud compilation."
    echo "  To install: https://tug.org/texlive/ or https://miktex.org/"
fi

# ── 4. pip install ──────────────────────────────────────────
echo "[4/5] Installing Python dependencies..."
pip install -r requirements.txt
echo "  Done."

# ── 5. olcli ────────────────────────────────────────────────
echo "[5/5] Checking / installing olcli..."
if command -v olcli &>/dev/null; then
    OLCLI_VER=$(olcli --version 2>&1 || echo "unknown")
    echo "  OK: olcli $OLCLI_VER"
else
    echo "  Installing olcli globally..."
    npm install -g @aloth/olcli
    echo "  Done."
fi

# ── Optional: Playwright (for tutorial PDF generation) ──────
echo ""
echo "Optional: Install Playwright for tutorial PDF generation?"
echo "  Run: npx playwright install chromium"

# ── Summary ─────────────────────────────────────────────────
echo ""
echo "=============================================="
echo "  Setup Summary"
echo "=============================================="
printf "  %-20s %s\n" "Node.js" "$(node --version 2>/dev/null || echo 'MISSING')"
printf "  %-20s %s\n" "Python" "$(python --version 2>&1 || echo 'MISSING')"
printf "  %-20s %s\n" "pip packages" "$(pip show matplotlib &>/dev/null && echo 'OK' || echo 'MISSING')"
printf "  %-20s %s\n" "olcli" "$(olcli --version 2>/dev/null || echo 'MISSING')"
printf "  %-20s %s\n" "LaTeX" "$(xelatex --version 2>/dev/null | head -1 || echo 'N/A (optional)')"
echo ""

if [ $ERRORS -gt 0 ]; then
    echo "  $ERRORS error(s) detected. Fix them and re-run."
    exit 1
else
    echo "  All set! Next steps:"
    echo "    1. olcli clone <your-overleaf-url>"
    echo "    2. cd <project-dir>"
    echo "    3. claude"
fi
