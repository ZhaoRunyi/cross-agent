# Cross Agent

A small Codex skill for coordinating two machines with an existing private Git remote. It needs Git and Bash. Each recipient can optionally use a local condition watcher for unattended delivery.

Install the directory `skills/cross-agent` into your Codex skills directory. Follow [the protocol](skills/cross-agent/SKILL.md) to set up the private task repository. This distribution contains the generic protocol, its read-only notification probe, and an optional Codex wake adapter.

After installation, enter `$cross-agent` in the skill picker. In existing clients refresh the skill list or reopen the conversation if needed.

The optional Codex adapter delegates polling and same-thread delivery to codex-wake. Run `skills/cross-agent/scripts/watch-inbox.sh /path/to/relay --dry-run` first. For another agent runtime, reuse the Git protocol and read-only probe with its own session adapter.
