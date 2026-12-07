# claudefetch

A neofetch-style system info tool for **Claude Code**. It reads your local Claude Code install and shows:

- your Claude username, plan, role, and when you joined
- your Claude Code version and install method
- **your most used model**, plus a usage breakdown by model
- sessions, prompts, replies, and token totals (including cache)
- **your projects**, with prompt counts and when you last worked in each
- **project memory**: Claude Code's auto-memory notes (`~/.claude/projects/<project>/memory/`) and each project's `CLAUDE.md`
- your favorite tool, peak hour, busiest day, and streak

It runs entirely offline. It only reads `~/.claude.json`, the transcripts and memory in `~/.claude/projects/`, and the `CLAUDE.md` files in your project folders. It **never** opens `.credentials.json`.

## First run

The first time you run `claudefetch` in a terminal, it lists the projects it found and asks:

1. which ones to show (`1 3 5-7`, `all`, `none`, or Enter for your top 5)
2. what to call each one (Enter keeps the folder name, so `~/clients/acme/app` can show up as `Secret App`)
3. your handle for the title (e.g. your TikTok name)

Projects you don't pick never show up, not even in `--json`. Your choices are saved to `~/.config/claudefetch/config.json`; run `claudefetch --setup` any time to change them.

## Safe to post

The default output is made for screenshots, streams, and TikToks:

- the title is `you@claude` (or `yourhandle@claude` with `--handle`), not your username and hostname
- no real name, no email, no full paths: projects show only the names you picked (or their folder name)
- memory shows as note counts, never the note text
- anything that still looks like an email address, API token, your username, or your hostname is redacted

Want everything for yourself? `claudefetch --full` shows user@host, your name, full project paths, and the first memory note of each project. Don't post that one.

## Install

```sh
git clone https://github.com/rxvy-dev/claudefetch
cd claudefetch
./install.sh        # copies to ~/.local/bin/claudefetch
```

Requires only Python 3.8+ (standard library).

## Usage

```
claudefetch               # the fetch, safe to post
claudefetch --handle rxvy # put your handle in the title
claudefetch --full        # everything, incl. memory text (private!)
claudefetch --short       # skip the model + project lists
claudefetch --setup       # re-pick projects, names, and handle
claudefetch --projects 10 # list more projects
claudefetch --no-logo     # info only
claudefetch --no-color
claudefetch --full --show-email  # include account email
claudefetch --json        # raw stats for scripting (safe unless --full)
```

Respects `CLAUDE_CONFIG_DIR` if you've moved your Claude config.

## License

MIT
