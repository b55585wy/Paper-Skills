#!/usr/bin/env bash
# ============================================================
# watch_and_push.sh — Watch .tex/.bib files and auto-push via olcli
#
# Usage:
#   bash scripts/watch_and_push.sh /path/to/olcli-project [--compile]
#
# Options:
#   --compile    Also run `olcli pdf` after each push
#   --interval N Poll interval in seconds (default: 3)
#   --help       Show this help message
# ============================================================
set -e

# ── Parse arguments ──────────────────────────────────────────
PROJECT_DIR=""
DO_COMPILE=false
POLL_INTERVAL=3

show_help() {
    echo "Usage: bash scripts/watch_and_push.sh <project-dir> [options]"
    echo ""
    echo "Watch .tex/.bib files in <project-dir> and auto-push to Overleaf via olcli."
    echo ""
    echo "Options:"
    echo "  --compile      Run 'olcli pdf' after each push (download compiled PDF)"
    echo "  --interval N   Poll interval in seconds (default: 3)"
    echo "  --help         Show this help message"
    echo ""
    echo "Examples:"
    echo "  bash scripts/watch_and_push.sh ~/my-paper"
    echo "  bash scripts/watch_and_push.sh ~/my-paper --compile --interval 5"
}

while [[ $# -gt 0 ]]; do
    case "$1" in
        --compile)  DO_COMPILE=true; shift ;;
        --interval) POLL_INTERVAL="$2"; shift 2 ;;
        --help|-h)  show_help; exit 0 ;;
        *)
            if [[ -z "$PROJECT_DIR" ]]; then
                PROJECT_DIR="$1"
            else
                echo "Error: unexpected argument '$1'"
                show_help
                exit 1
            fi
            shift
            ;;
    esac
done

if [[ -z "$PROJECT_DIR" ]]; then
    echo "Error: project directory is required."
    echo ""
    show_help
    exit 1
fi

if [[ ! -d "$PROJECT_DIR" ]]; then
    echo "Error: directory '$PROJECT_DIR' does not exist."
    exit 1
fi

if ! command -v olcli &>/dev/null; then
    echo "Error: olcli not found. Install with: npm install -g @aloth/olcli"
    exit 1
fi

# ── Snapshot function: get modification timestamps ───────────
snapshot() {
    # Use stat to get modification times of all .tex and .bib files
    find "$PROJECT_DIR" -maxdepth 3 \( -name "*.tex" -o -name "*.bib" \) \
        -exec stat --format='%n %Y' {} \; 2>/dev/null \
    || find "$PROJECT_DIR" -maxdepth 3 \( -name "*.tex" -o -name "*.bib" \) \
        -exec stat -f '%N %m' {} \; 2>/dev/null \
    || echo ""
}

# ── Main loop ────────────────────────────────────────────────
echo "Watching .tex/.bib files in: $PROJECT_DIR"
echo "Poll interval: ${POLL_INTERVAL}s"
[[ "$DO_COMPILE" == true ]] && echo "Auto-compile: ON" || echo "Auto-compile: OFF"
echo "Press Ctrl+C to stop."
echo ""

PREV_SNAPSHOT=$(snapshot)

while true; do
    sleep "$POLL_INTERVAL"
    CURR_SNAPSHOT=$(snapshot)

    if [[ "$CURR_SNAPSHOT" != "$PREV_SNAPSHOT" ]]; then
        TIMESTAMP=$(date '+%H:%M:%S')
        echo "[$TIMESTAMP] Change detected — pushing to Overleaf..."

        cd "$PROJECT_DIR"
        if olcli push 2>&1; then
            echo "[$TIMESTAMP] Push complete."
        else
            echo "[$TIMESTAMP] Push failed (see error above)."
            PREV_SNAPSHOT="$CURR_SNAPSHOT"
            continue
        fi

        if [[ "$DO_COMPILE" == true ]]; then
            echo "[$TIMESTAMP] Compiling PDF..."
            if olcli pdf 2>&1; then
                echo "[$TIMESTAMP] PDF downloaded."
            else
                echo "[$TIMESTAMP] Compile failed (see error above)."
            fi
        fi

        PREV_SNAPSHOT="$CURR_SNAPSHOT"
        echo ""
    fi
done
