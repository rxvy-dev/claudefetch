# claudefetch

A neofetch-style system info tool for **Claude Code**. It reads your local Claude Code install and shows:

- your Claude username, plan, role, and when you joined
- your Claude Code version and install method
- **your most used model**, plus a usage breakdown by model
- sessions, prompts, replies, and token totals (including cache)
- **your projects**, with prompt counts and when you last worked in each
- your favorite tool, peak hour, busiest day, and streak

It runs entirely offline. It only reads `~/.claude.json` and the transcripts in `~/.claude/projects/`, and **never** opens `.credentials.json`. Your email is hidden unless you pass `--show-email`.

## Install

```sh
git clone https://github.com/rxvy-dev/claudefetch
cd claudefetch
./install.sh        # copies to ~/.local/bin/claudefetch
```

Requires only Python 3.8+ (standard library).

## Usage

```
claudefetch               # the full fetch
claudefetch --short       # skip the model + project lists
claudefetch --projects 10 # list more projects
claudefetch --no-logo     # info only
claudefetch --no-color
claudefetch --show-email  # include account email
claudefetch --json        # raw stats for scripting
```

Respects `CLAUDE_CONFIG_DIR` if you've moved your Claude config.

## License

MIT
