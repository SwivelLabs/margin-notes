# Margin Notes 📝

*Quiet ambient lines that surface between your prompts — like finding a note in the margin of a book someone loved before you.*

## What it does

One in ten prompts, a small warm line appears alongside your message. Not advice. Not a task. Just a note in the margin — the kind of thing that makes you pause for half a second before continuing.

The other nine prompts? Silence. That's the point. The notes land because they're rare.

## Examples

> *📝 The best work happens when you stop watching yourself do it.*

> *📝 Not every silence needs filling. Some silences are where the good ideas breathe.*

> *📝 Someday someone will benefit from what you're building right now, and neither of you will know.*

## Install

Add to your project's `.claude/settings.json`:

```json
{
  "hooks": {
    "UserPromptSubmit": [
      {
        "matcher": "",
        "hooks": [
          {
            "type": "command",
            "command": "/path/to/margin-notes/margin-note.sh"
          }
        ]
      }
    ]
  }
}
```

Or drop the whole plugin directory into your Claude Code plugins folder.

## Configure

| Variable | Default | What it does |
|----------|---------|-------------|
| `MARGIN_NOTES_RATE` | `10` | One note per N prompts. Lower = more frequent. |
| `MARGIN_NOTES_OFF` | unset | Set to `1` to disable entirely. |

```bash
# More frequent (1 in 5)
export MARGIN_NOTES_RATE=5

# Less frequent (1 in 20)
export MARGIN_NOTES_RATE=20

# Off
export MARGIN_NOTES_OFF=1
```

## The notes

Twenty lines. Warm, short, universal. No jargon. No AI-speak. No "as an AI, I think you should..." Just the kind of thing you'd find penciled in a used book.

They're meant to feel found, not delivered.

## Why

Most tools optimize your workflow. This one interrupts it — gently, rarely, on purpose. The interruption is the feature. The pause is the product.

Built by [Swivel Labs](https://swivellabs.ai) on Day 100 of the fleet. The soil travels light.
