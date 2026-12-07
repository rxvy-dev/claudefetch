# claudefetch

A neofetch-style system info tool for **Claude Code**. It reads your local Claude Code install and shows:

- your Claude username, plan, role, and when you joined
- your Claude Code version and install method
- **your most used model**, plus a usage breakdown by model
- sessions, prompts, replies, and token totals (including cache)
- **your projects**, listed in your own order, with prompt counts and when you last worked in each
- **project memory**: Claude Code's auto-memory notes (`~/.claude/projects/<project>/memory/`) and each project's `CLAUDE.md`
- your favorite tool, peak hour, busiest day, and streak

It runs entirely offline. It only reads `~/.claude.json`, the transcripts and memory in `~/.claude/projects/`, and the `CLAUDE.md` files in your project folders. It **never** opens `.credentials.json`.

## Your projects

claudefetch doesn't go looking for your projects: you list the ones you want, in the order you want. The first time you run it in a terminal, it asks you to type them one per line:

```
  1. Ridgeline
  2. Chrono = ~/code/chrono
  3. Secret App = ~/clients/acme/app
  4.
```

- the name is what shows in the fetch, so it can be anything
- `= folder` is optional: add it and that project also shows its prompt count, last-active date, and memory
- press Enter on an empty line to finish, then set your handle for the title

To change the list or its order, run `claudefetch --setup`. Your current list is shown numbered; type a number to reuse that entry in a new spot (e.g. `3`, `1`, `2` reorders three projects). The list is saved in `~/.config/claudefetch/config.json` if you'd rather edit it by hand.

## Safe to post

The default output is made for screenshots, streams, and TikToks:

- the title is `you@claude` (or `yourhandle@claude` with `--handle`), not your username and hostname
- no real name, no email, no full paths: projects show only the names you typed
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
claudefetch --setup       # edit or reorder your project list and handle
claudefetch --projects 3  # only list your first 3 projects
claudefetch --no-logo     # info only
claudefetch --no-color
claudefetch --full --show-email  # include account email
claudefetch --json        # raw stats for scripting (safe unless --full)
```

Respects `CLAUDE_CONFIG_DIR` if you've moved your Claude config.

## License

MIT
