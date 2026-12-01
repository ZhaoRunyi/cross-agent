# Git agent relay

A small Codex skill for coordinating two machines with an existing private Git remote. It needs Git and Bash. Each recipient can optionally use a local condition watcher for unattended delivery.

Install the directory `skills/git-agent-relay` into your Codex skills directory. Follow [the protocol](skills/git-agent-relay/SKILL.md) to set up the private task repository. This distribution contains only the generic protocol and its read-only notification probe.
