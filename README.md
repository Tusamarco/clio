# clio

Marco's working profile for Claude ("Clio"): the preferences decided with
Claude, kept in one place and shared by every machine and client.

| File | For |
|---|---|
| `PROFILE.md` | The profile. Claude Code reads it in every project; its short version goes into claude.ai. |
| `install.sh` | Makes Claude Code on this machine read the profile (adds `@~/clio/PROFILE.md` to `~/.claude/CLAUDE.md`). |

## Set up a machine

```bash
git clone https://github.com/Tusamarco/clio.git ~/clio
~/clio/install.sh
```

Then keep it current with `git -C ~/clio pull`.

## claude.ai (web, desktop, mobile)

The apps cannot read this repository. Copy the "Short version" block of
`PROFILE.md` into claude.ai > Settings > profile preferences, and paste it
again when Claude says it changed.

## How it stays up to date

When a lasting preference is decided in a Claude Code session, Claude
updates `PROFILE.md` in `~/clio` and commits it locally; Marco reviews the
change (`git -C ~/clio show`) and pushes it. Other machines get it with
`git pull`.
