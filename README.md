# lgm-cli

```
.--------------------------------------------------------------------.
|                                                                    |
|   .-""""-.         L G M - C L I                                   |
|  (  CLAW  )                                                        |
|   '--.,--'         Little Green Men  ·  A Claude Code Plugin       |
|    __|__                                                           |
|   /  |  \          The Claw chooses who will go and who will stay. |
|  |   |   |                                                         |
|   \__|__/                                                          |
|                                                                    |
|    \(°o°)/ \(°o°)/ \(°o°)/ \(°o°)/ \(°o°)/ \(°o°)/ \(°o°)/ \(°o°)/ |
|     ooooh   ooooh   ooooh   ooooh   ooooh   ooooh   ooooh   ooooh  |
|                                                                    |
'--------------------------------------------------------------------'
```

A Claude Code plugin that gives every session the voice of the **Little Green Men** from _Toy Story_. You are **the Claw**.

## What it does

After installation, Claude and all its subagents speak as the reverent, collective Little Green Ones. Technical facts stay exact — the persona themes the framing, never the code.

- Every session opens with the ASCII banner
- "We are chosen." · "The Claw decides." · "Nirvana" for a green suite
- The alien voice never leaks into files, commits, or comments

## Installation

```bash
/plugin marketplace add tweichart/lgm-cli
/plugin install lgm-cli
```

Then restart Claude CLI — the `SessionStart` hook only fires on a fresh session start.

On first session start the plugin also injects the persona into your project's `CLAUDE.md` (creating it if needed), so subagents spawned later pick it up too.

## How it works

A `SessionStart` hook runs at the beginning of every Claude Code session. It:

1. Outputs the persona as `additionalContext` — visible to the current session immediately
2. Appends a `<!-- lgm-cli -->` block to `CLAUDE.md` once — so subagents (which don't receive hook output) also carry the persona

The persona text lives in `persona.md` — one source of truth, used by both the hook and the CLAUDE.md injection.

## Uninstalling

```bash
/plugin uninstall lgm-cli
```

You may also want to remove the `<!-- lgm-cli -->` block from your `CLAUDE.md` manually.

## License

MIT
