"""RECAMPUS project timeline (Gantt chart) for report section 7.3.

Dates follow the WBS in 7.2, the milestones in 7.3 and the roadmap in 7.5.
Edit the TASKS / MILESTONES lists and run again:

    python3 recampus-gantt.py

Output: recampus-gantt.png (same folder).
"""
from datetime import date, timedelta
from pathlib import Path

import matplotlib
matplotlib.use("Agg")
import matplotlib.dates as mdates
import matplotlib.pyplot as plt
from matplotlib.patches import Patch
from matplotlib.lines import Line2D

BLUE = "#3B6EA8"      # Semester 1: analysis & design
ORANGE = "#E8833A"    # Semester 2: implementation & testing
RED = "#C8102E"       # advisor meetings and report submissions
GREY = "#D9D9D9"      # exam weeks (no project work)
BREAK = "#EEF3F8"     # semester break

d = date

# (WBS code, task name, start, end inclusive, semester)
TASKS = [
    ("1", "Semester 1 – Analysis & Design", None, None, 1),
    ("1.1", "Project definition, related systems, SDG analysis", d(2026, 11, 16), d(2026, 11, 24), 1),
    ("1.2", "Requirements analysis (SRS)", d(2026, 11, 20), d(2026, 12, 1), 1),
    ("1.3", "Use case modeling", d(2026, 11, 24), d(2026, 12, 1), 1),
    ("1.4", "System design (SDD)", d(2026, 11, 25), d(2026, 12, 14), 1),
    ("1.5", "User interface design", d(2026, 12, 1), d(2026, 12, 14), 1),
    ("1.6", "Test plan", d(2026, 12, 1), d(2026, 12, 14), 1),
    ("1.7", "Project plan and conclusion", d(2026, 12, 1), d(2026, 12, 14), 1),
    ("1.8", "Revisions, translation and submission", d(2026, 12, 15), d(2026, 12, 20), 1),
    ("2", "Semester 2 – Implementation & Testing", None, None, 2),
    ("2.1", "Environment setup and learning", d(2027, 1, 18), d(2027, 2, 21), 2),
    ("2.2", "Authentication (Auth)", d(2027, 2, 22), d(2027, 3, 7), 2),
    ("2.3", "Listings and profile", d(2027, 3, 8), d(2027, 3, 21), 2),
    ("2.4", "Search, filters and messaging", d(2027, 3, 22), d(2027, 4, 4), 2),
    ("2.5", "Exchange, notifications and ratings", d(2027, 4, 5), d(2027, 4, 18), 2),
    ("2.6", "AI service", d(2027, 4, 19), d(2027, 5, 2), 2),
    ("2.7", "Admin panel and sustainability counters", d(2027, 5, 3), d(2027, 5, 9), 2),
    ("2.8", "System testing and bug fixing", d(2027, 5, 10), d(2027, 5, 16), 2),
    ("2.9", "Final report, demo and presentation", d(2027, 5, 17), d(2027, 5, 23), 2),
]

# Red markers: advisor meetings and report submissions (7.3, M1–M4, M10)
MILESTONES = [
    ("M1", d(2026, 11, 24), "1st meeting"),
    ("M2", d(2026, 12, 1), "2nd meeting"),
    ("M3", d(2026, 12, 15), "3rd meeting"),
    ("M4", d(2026, 12, 20), "Report"),
    ("M10", d(2027, 5, 23), "Final demo"),
]

EXAMS = [(d(2027, 1, 4), d(2027, 1, 17)), (d(2027, 5, 24), d(2027, 6, 6))]
SEMESTER_BREAK = (d(2027, 1, 18), d(2027, 2, 21))
START, END = d(2026, 11, 16), d(2027, 6, 7)


def main() -> None:
    fig, ax = plt.subplots(figsize=(16, 8.6), dpi=200)
    rows = len(TASKS) + 1  # +1 for the milestone row on top
    y_of = {i: rows - 1 - (i + 1) for i in range(len(TASKS))}
    milestone_y = rows - 1

    # Background bands
    ax.axvspan(SEMESTER_BREAK[0], SEMESTER_BREAK[1] + timedelta(days=1), color=BREAK, zorder=0)
    ax.text(SEMESTER_BREAK[0] + (SEMESTER_BREAK[1] - SEMESTER_BREAK[0]) / 2, -0.95,
            "Semester break", ha="center", va="center", fontsize=9, color="#5A6B7D")
    for s, e in EXAMS:
        ax.axvspan(s, e + timedelta(days=1), facecolor=GREY, zorder=0.5, hatch="///", edgecolor="white", linewidth=0)
        ax.text(s + (e - s) / 2, -0.95, "Exams", ha="center", va="center", fontsize=9, color="#555555")

    # Task bars and group headers
    labels = []
    for i, (code, name, start, end, sem) in enumerate(TASKS):
        y = y_of[i]
        if start is None:
            labels.append((y, f"{code}  {name}", True))
            continue
        labels.append((y, f"{code}  {name}", False))
        color = BLUE if sem == 1 else ORANGE
        width = (end - start).days + 1
        ax.barh(y, width, left=start, height=0.62, color=color, edgecolor="white", linewidth=0.8, zorder=2)

    # Milestones
    for code, day, label in MILESTONES:
        ax.axvline(day, color=RED, linewidth=0.8, linestyle=(0, (2, 3)), alpha=0.55, zorder=1)
        ax.scatter([day], [milestone_y], marker="D", s=70, color=RED, zorder=3)
    # Milestone labels (stagger the four close December markers)
    offsets = {"M1": (-6, 0.42), "M2": (0, -0.55), "M3": (0, 0.42), "M4": (5, -0.55), "M10": (0, 0.42)}
    for code, day, label in MILESTONES:
        dx, dy = offsets[code]
        ax.text(day + timedelta(days=dx), milestone_y + dy, f"{code}", ha="center", va="center",
                fontsize=8.5, color=RED, fontweight="bold")
    labels.append((milestone_y, "Milestones", True))

    # Y axis labels
    ax.set_yticks([y for y, _, _ in labels])
    ax.set_yticklabels([t for _, t, _ in labels])
    for tick, (_, _, is_header) in zip(ax.get_yticklabels(), labels):
        if is_header:
            tick.set_fontweight("bold")
    ax.tick_params(axis="y", length=0, labelsize=10)
    ax.set_ylim(-1.5, rows - 0.3)

    # X axis: weeks (Mondays) with month labels
    ax.set_xlim(START, END)
    ax.xaxis.set_major_locator(mdates.MonthLocator())
    ax.xaxis.set_major_formatter(mdates.DateFormatter("%b %Y"))
    ax.xaxis.set_minor_locator(mdates.WeekdayLocator(byweekday=mdates.MO))
    ax.tick_params(axis="x", which="major", labelsize=10, pad=6)
    ax.grid(axis="x", which="minor", color="#E6E6E6", linewidth=0.6, zorder=0)
    ax.grid(axis="x", which="major", color="#BDBDBD", linewidth=0.9, zorder=0)
    ax.xaxis.tick_top()
    for side in ("right", "left", "bottom"):
        ax.spines[side].set_visible(False)
    ax.spines["top"].set_color("#BDBDBD")

    legend = [
        Patch(color=BLUE, label="Semester 1: analysis & design"),
        Patch(color=ORANGE, label="Semester 2: implementation & testing"),
        Line2D([0], [0], marker="D", color="w", markerfacecolor=RED, markersize=8,
               label="Advisor meetings and report submissions"),
        Patch(facecolor=GREY, hatch="///", edgecolor="white", label="Exam weeks (no project work)"),
    ]
    ax.legend(handles=legend, loc="lower center", bbox_to_anchor=(0.5, -0.07), ncol=4,
              frameon=False, fontsize=9.5)
    ax.set_title("RECAMPUS Project Timeline (WBS codes as in Section 7.2)", fontsize=13,
                 fontweight="bold", pad=34)

    fig.tight_layout()
    out = Path(__file__).with_name("recampus-gantt.png")
    fig.savefig(out, bbox_inches="tight", facecolor="white")
    print(f"Saved {out}")


if __name__ == "__main__":
    main()
