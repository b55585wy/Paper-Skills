#!/usr/bin/env python3
"""
generate_figures.py — Publication-quality scientific figure generator.

Generates example training curves and F1-score comparison charts.
Edit the data arrays below to match your own experimental results.

Usage:
    python scripts/generate_figures.py --output figures/
"""
import argparse
import os

import numpy as np


def generate_training_curves(output_dir):
    """Generate training/validation accuracy and loss curves over 50 epochs."""
    import matplotlib
    matplotlib.use("Agg")
    import matplotlib.pyplot as plt
    import seaborn as sns

    sns.set_theme(style="whitegrid", font_scale=1.1)
    np.random.seed(42)

    epochs = np.arange(1, 51)

    # ── Edit these to match your training logs ──
    train_acc = 50 + 35 * (1 - np.exp(-epochs / 12)) + np.random.normal(0, 0.8, 50)
    val_acc = 48 + 34 * (1 - np.exp(-epochs / 14)) + np.random.normal(0, 1.2, 50)
    train_loss = 1.8 * np.exp(-epochs / 10) + 0.15 + np.random.normal(0, 0.02, 50)
    val_loss = 2.0 * np.exp(-epochs / 12) + 0.20 + np.random.normal(0, 0.03, 50)

    train_acc = np.clip(train_acc, 50, 95)
    val_acc = np.clip(val_acc, 45, 92)
    train_loss = np.clip(train_loss, 0.1, 2.0)
    val_loss = np.clip(val_loss, 0.12, 2.2)

    fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(10, 4))

    ax1.plot(epochs, train_acc, label="Train Accuracy", linewidth=2, color="#2196F3")
    ax1.plot(epochs, val_acc, label="Val Accuracy", linewidth=2, color="#FF9800", linestyle="--")
    ax1.axvline(x=30, color="#E91E63", linestyle=":", linewidth=1.5, alpha=0.7, label="Focal loss switch")
    ax1.set_xlabel("Epoch")
    ax1.set_ylabel("Accuracy (%)")
    ax1.set_title("(a) Accuracy")
    ax1.legend(loc="lower right", fontsize=9)
    ax1.set_ylim(45, 100)

    ax2.plot(epochs, train_loss, label="Train Loss", linewidth=2, color="#2196F3")
    ax2.plot(epochs, val_loss, label="Val Loss", linewidth=2, color="#FF9800", linestyle="--")
    ax2.axvline(x=30, color="#E91E63", linestyle=":", linewidth=1.5, alpha=0.7, label="Focal loss switch")
    ax2.set_xlabel("Epoch")
    ax2.set_ylabel("Loss")
    ax2.set_title("(b) Loss")
    ax2.legend(loc="upper right", fontsize=9)

    fig.suptitle("Training and Validation Curves over 50 Epochs", fontsize=13, fontweight="bold")
    fig.tight_layout(rect=[0, 0, 1, 0.94])

    os.makedirs(output_dir, exist_ok=True)
    fig.savefig(os.path.join(output_dir, "training_curves.pdf"), bbox_inches="tight", dpi=300)
    fig.savefig(os.path.join(output_dir, "training_curves.png"), bbox_inches="tight", dpi=150)
    plt.close(fig)
    print(f"  training_curves.pdf + .png -> {output_dir}")


def generate_f1_chart(output_dir):
    """Generate per-class F1-score comparison bar chart."""
    import matplotlib
    matplotlib.use("Agg")
    import matplotlib.pyplot as plt
    import seaborn as sns

    sns.set_theme(style="whitegrid", font_scale=1.1)

    # ── Edit these to match your results ──
    stages = ["Wake", "N1", "N2", "N3", "REM"]
    models = ["DeepSleepNet", "AttnSleep", "SleepTransformer", "Cmamba (Ours)"]
    colors = ["#90CAF9", "#FFE082", "#A5D6A7", "#E91E63"]

    f1_data = {
        "DeepSleepNet":      [0.84, 0.42, 0.85, 0.78, 0.81],
        "AttnSleep":         [0.87, 0.48, 0.87, 0.80, 0.83],
        "SleepTransformer":  [0.88, 0.51, 0.88, 0.82, 0.84],
        "Cmamba (Ours)":     [0.90, 0.56, 0.89, 0.84, 0.86],
    }

    x = np.arange(len(stages))
    bar_width = 0.18
    fig, ax = plt.subplots(figsize=(9, 5))

    for i, (model, color) in enumerate(zip(models, colors)):
        offset = (i - 1.5) * bar_width
        bars = ax.bar(x + offset, f1_data[model], bar_width,
                      label=model, color=color, edgecolor="white", linewidth=0.5)
        if "Ours" in model:
            for bar, val in zip(bars, f1_data[model]):
                ax.text(bar.get_x() + bar.get_width() / 2, bar.get_height() + 0.01,
                        f"{val:.2f}", ha="center", va="bottom", fontsize=8, fontweight="bold")

    ax.set_xlabel("Sleep Stage")
    ax.set_ylabel("F1-Score")
    ax.set_title("Per-Class F1-Score Comparison on Sleep-EDF", fontsize=13, fontweight="bold")
    ax.set_xticks(x)
    ax.set_xticklabels(stages)
    ax.set_ylim(0.3, 1.0)
    ax.legend(loc="upper left", fontsize=9)
    fig.tight_layout()

    os.makedirs(output_dir, exist_ok=True)
    fig.savefig(os.path.join(output_dir, "f1_scores.pdf"), bbox_inches="tight", dpi=300)
    fig.savefig(os.path.join(output_dir, "f1_scores.png"), bbox_inches="tight", dpi=150)
    plt.close(fig)
    print(f"  f1_scores.pdf + .png -> {output_dir}")


def main():
    parser = argparse.ArgumentParser(description="Generate scientific figures for paper")
    parser.add_argument("--output", "-o", default="figures/",
                        help="Output directory (default: figures/)")
    args = parser.parse_args()

    print("Generating figures...")
    generate_training_curves(args.output)
    generate_f1_chart(args.output)
    print("Done.")


if __name__ == "__main__":
    main()
