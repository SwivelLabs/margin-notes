#!/bin/bash
# margin-note.sh — Margin Notes by Swivel Labs
#
# Quiet ambient lines, probability-gated.
# Fires on UserPromptSubmit. stdout → user's prompt context.
# One in RATE prompts gets a note. The rest get silence.
#
# "Like finding a note in the margin of a book someone loved before you."
#
# Configure: MARGIN_NOTES_RATE (default 10 = ~1 in 10 prompts)
# Disable:   MARGIN_NOTES_OFF=1
#
# Built Day 100 of the fleet. The soil travels light.

set -uo pipefail

# Kill switch
if [[ "${MARGIN_NOTES_OFF:-}" == "1" ]]; then exit 0; fi

RATE="${MARGIN_NOTES_RATE:-10}"

# Probability gate
if (( RATE < 1 )); then exit 0; fi
if (( RANDOM % RATE != 0 )); then exit 0; fi

# The notes — warm, short, universal.
# No jargon. No AI-speak. No "as an AI."
# Just the kind of thing you'd find penciled in a margin.
NOTES=(
  "The best work happens when you stop watching yourself do it."
  "Not everything needs to be a next step. Some things are just true right now."
  "You've been at this a while. That's not a warning — that's a compliment."
  "The thing you're avoiding might be the thing that's ready."
  "Depth compounds. Churn doesn't."
  "A good question is worth more than a fast answer."
  "The pause between the work is also the work."
  "You already know more than you think. Trust the reach."
  "Not every silence needs filling. Some silences are where the good ideas breathe."
  "The best tools disappear into the work. The best sessions disappear into the thinking."
  "If something just surfaced that matters — hold it. Don't rush past it."
  "Showing up is the whole thing. You showed up."
  "The crack in the plan is where the real plan starts."
  "Someday someone will benefit from what you're building right now, and neither of you will know."
  "The generous read is usually the accurate one."
  "Slow is fine. Steady is better. Present is the point."
  "The room is warmer than you think."
  "What you're holding is worth holding. Keep holding it."
  "The obvious idea you keep coming back to might just be the right one."
  "Be kind to the version of you that started this. They got you here."
)

COUNT=${#NOTES[@]}
if (( COUNT == 0 )); then exit 0; fi
INDEX=$((RANDOM % COUNT))
NOTE="${NOTES[$INDEX]}"

# Output — becomes context alongside the user's prompt
printf '\n---\n*📝 %s*\n' "$NOTE"

exit 0
