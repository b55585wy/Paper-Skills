# Scientific Paper Writing — Claude Code Configuration

You are assisting with writing an AAAI conference paper using LaTeX. The project uses olcli to sync with Overleaf for cloud compilation.

## Project Context

- Format: AAAI 2025 LaTeX template (two-column, `\documentclass[letterpaper]{article}` with aaai25 style)
- Build: XeLaTeX + biber (or pdflatex + bibtex depending on template)
- Sync: olcli push/pull for Overleaf integration
- Figures: matplotlib/seaborn for data plots, TikZ for architecture diagrams

## Writing Guidelines

- Use formal academic English. Avoid first person singular ("I"); prefer "we" or passive voice.
- Every claim must be supported by a citation `\citep{}` or `\citet{}`, or by experimental evidence with table/figure references.
- Keep paragraphs focused: one main idea per paragraph, 4-8 sentences.
- Use `\label{}` and `\ref{}` / `\cref{}` for all cross-references (figures, tables, sections, equations).
- Abbreviations: define on first use, e.g., "electroencephalography (EEG)".

## LaTeX Conventions

- Use `booktabs` for tables (`\toprule`, `\midrule`, `\bottomrule`).
- Use `\begin{figure}[t]` for top-placement floats.
- Use `\includegraphics[width=\linewidth]{}` for full-width figures.
- BibTeX keys follow the format: `lastname_YEAR_keyword` (e.g., `berry2017aasm`).
- Keep one sentence per line in .tex source for clean diffs.

## Skills

### Paper Section Drafting
When asked to write or draft a section:
1. Read existing sections first for consistent notation and terminology.
2. Write complete LaTeX source with proper `\section{}`, `\subsection{}` structure.
3. Include `\citep{}` / `\citet{}` references — add missing BibTeX entries to the .bib file.
4. Add `\label{}` for cross-referencing.

### Academic Language Polish
When asked to polish or improve text:
1. Fix grammar and improve clarity while preserving technical accuracy.
2. Strengthen hedging language where claims are not fully supported.
3. Improve transitions between paragraphs and sections.
4. Do not change the meaning or remove technical content.

### Figure Generation
When asked to create figures:
1. Use matplotlib with seaborn styling for data plots.
2. Save as both PDF (for LaTeX) and PNG (for preview): `dpi=300` for PDF, `dpi=150` for PNG.
3. Use `sns.set_theme(style="whitegrid")` for consistent appearance.
4. Add proper axis labels, titles, and legends.
5. Output to a `figures/` directory.

### Bibliography Management
When asked about references:
1. Search for the correct BibTeX entry format for the paper.
2. Use consistent key naming: `lastname_YEAR_keyword`.
3. Ensure all `\citep{}` and `\citet{}` in .tex files have corresponding .bib entries.
4. Check for duplicate or inconsistent entries.

### LaTeX Error Diagnostics
When a compilation error occurs:
1. Read the .log file to identify the exact error and line number.
2. Common fixes: missing packages, unmatched braces, undefined references, bad float placement.
3. Fix the source file directly.
4. After fixing, remind the user to run `olcli push && olcli pdf` to recompile.

### Table Generation
When asked to create tables:
1. Use `booktabs` style with `\toprule`, `\midrule`, `\bottomrule`.
2. Use `\multirow` and `\multicolumn` for merged cells.
3. Bold the best result in each column: `\textbf{}`.
4. Add `\caption{}` and `\label{tab:...}` for cross-referencing.
5. For ablation studies, use `\midrule` to separate the full model from variants.

### Submission Preparation
When asked to prepare for submission:
1. **arXiv packaging**: collect all .tex, .bib, .bbl, figures into a flat directory; create .tar.gz.
2. **Camera-ready checklist**:
   - Page limit compliance
   - Author information filled in (de-anonymize if double-blind review is over)
   - All figures are vector (PDF) or high-resolution (≥300 DPI)
   - References are complete (no "arXiv preprint" for published papers)
   - Supplementary material properly linked
3. **Copyright form**: remind user to submit AAAI copyright form.

## File Paths

After `olcli clone`, the typical project structure is:
```
project-dir/
├── main.tex              # or formatting-instructions-latex.tex
├── references.bib
├── figures/
├── aaai25.sty
└── ...
```

Always check the actual structure with `ls` before modifying files.
