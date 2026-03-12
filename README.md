# AAAI Paper Writing Toolkit

Use **Claude Code + olcli** to write AAAI conference papers with local editing, cloud compilation on Overleaf, and AI-assisted scientific writing.

## Quick Start

```bash
# 1. Install dependencies
bash setup.sh

# 2. Clone your Overleaf project locally
olcli clone <your-overleaf-project-url>
cd <project-dir>

# 3. Start writing with Claude Code
claude
> Write an introduction section about efficient sleep staging with Mamba
```

## PDF Hot-Reload Preview

Two options depending on your setup:

### Option A: Local Compilation (latexmk + VS Code LaTeX Workshop)

Best when you have a local TeX distribution (TeX Live / MiKTeX).

1. Copy `latexmkrc` into your Overleaf project directory
2. Open the project in VS Code — LaTeX Workshop auto-detects the config
3. On every save, LaTeX Workshop compiles and refreshes the PDF preview tab

```bash
# Or run manually in terminal:
latexmk -pvc -xelatex main.tex
```

### Option B: olcli Watch Mode (Push to Overleaf Cloud Compilation)

Best when you don't have a local TeX distribution or your project has custom Overleaf packages.

```bash
# Watch .tex/.bib files and auto-push on change
bash scripts/watch_and_push.sh /path/to/olcli-project

# With auto-compile (downloads PDF after push)
bash scripts/watch_and_push.sh /path/to/olcli-project --compile
```

## Claude Code Research Configuration

This toolkit includes a `CLAUDE.md` pre-configured with scientific paper writing skills:

| Skill | What it does |
|-------|-------------|
| Paper writing | Draft sections, polish academic language, literature review |
| Figure generation | matplotlib/seaborn scientific charts, TikZ architecture diagrams |
| Bibliography | BibTeX entry generation, cross-reference checking |
| LaTeX diagnostics | Compile error fixing, format adjustment |
| Tables | Comparison tables, ablation study tables |
| Submission prep | arXiv packaging, camera-ready checklist |

Copy `CLAUDE.md` into your Overleaf project directory to activate these skills.

## Matplotlib Figure Generation

Generate publication-quality scientific figures:

```bash
python scripts/generate_figures.py --output figures/

# Output:
#   figures/training_curves.pdf  + .png
#   figures/f1_scores.pdf        + .png
```

Edit the data arrays in `scripts/generate_figures.py` to match your own experimental results.

## Complete Daily Workflow

```
1. olcli pull                     # Sync latest from Overleaf
2. claude                         # Open Claude Code in project dir
   > Draft methodology section    # AI writes LaTeX
   > Generate comparison table    # AI creates table
   > Fix compilation errors       # AI diagnoses issues
3. python scripts/generate_figures.py --output figures/
4. olcli push                     # Push changes to Overleaf
5. olcli pdf                      # Compile and download PDF
```

For continuous editing, run `bash scripts/watch_and_push.sh` in a separate terminal.

## Tutorial Documents

Step-by-step guides with screenshots are in `tutorial/`:

- **[tutorial.html](tutorial/tutorial.html)** — Full tutorial: Claude Code + olcli + Overleaf
- **[tutorial_with_vscode.html](tutorial/tutorial_with_vscode.html)** — VS Code integration guide

Open them in your browser: `start tutorial/tutorial.html` (Windows) or `open tutorial/tutorial.html` (macOS).

## Project Structure

```
aaai-paper-tutorial/
├── README.md                  # This file
├── CLAUDE.md                  # Claude Code research writing skills
├── setup.sh                   # One-click environment setup
├── requirements.txt           # Python dependencies
├── package.json               # Node dependencies (olcli)
├── .gitignore
├── latexmkrc                  # latexmk hot-compile config
├── .vscode/
│   ├── settings.json          # LaTeX Workshop + olcli config
│   └── extensions.json        # Recommended VS Code extensions
├── scripts/
│   ├── generate_figures.py    # matplotlib scientific figure generator
│   └── watch_and_push.sh      # olcli watch mode (auto-push on save)
└── tutorial/                  # Step-by-step HTML tutorials
    ├── tutorial.html
    ├── tutorial_with_vscode.html
    ├── generate_pdf.py
    └── vscode_screenshots/
```

## Requirements

- **Node.js** >= 18 (for olcli)
- **Python** >= 3.9 (for figure generation)
- **olcli** (`npm install -g @aloth/olcli`)
- **LaTeX** (optional — TeX Live or MiKTeX for local compilation)

## License

ISC
