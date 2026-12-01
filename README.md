# Cross Agent

A small Codex skill for coordinating two machines with an existing private Git remote. It needs Git and Bash. Each recipient can optionally use a local condition watcher for unattended delivery.

Install the directory `skills/cross-agent` into your skills directory: `${CODEX_HOME:-~/.codex}/skills` for Codex, or `${CLAUDE_CONFIG_DIR:-~/.claude}/skills` for Claude Code. Follow [the protocol](skills/cross-agent/SKILL.md) to set up the private task repository. This distribution contains only the generic protocol and its read-only notification probe. The two agents on a relay may use different clients.

After installation, enter `$cross-agent` in the Codex skill picker or `/cross-agent` in Claude Code. In existing clients refresh the skill list or reopen the conversation if needed.
