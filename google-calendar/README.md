# Google Calendar Skill

A ready-to-use agent skill that gives an AI assistant full Google Calendar
capabilities through [gcalcli](https://github.com/jay0lee/got-your-back/wiki/gcalcli).
It can read, create, edit, delete and search events, check conflicts, and keep
a local JSON cache of upcoming events for fast offline queries.

## Features

- Agenda, week and month views
- Create events with title, time, location, attendees, reminders and colors
- Natural-language quick add (`gcalcli quick`)
- Edit, delete and search events
- Conflict detection between events
- Import `.ics` files and list all calendars
- `scripts/sync.sh` exports the next 30 days to `~/.zcode/calendar/events.json`

## Prerequisites

1. Python 3 and `pip`
2. `gcalcli`:

   ```bash
   pip install gcalcli
   gcalcli init          # complete the Google OAuth flow once
   ```

3. `python3` on `PATH` (used by the sync script)

## Installation

Copy this directory into the skills folder of your agent, for example:

```bash
# WorkBuddy
cp -R google-calendar ~/.workbuddy/skills/

# Claude Code / other agents that use ~/.claude/skills
cp -R google-calendar ~/.claude/skills/
```

Make the sync helper executable:

```bash
chmod +x ~/.workbuddy/skills/google-calendar/scripts/sync.sh
```

The skill frontmatter declares its trigger keywords and required tools; no
extra registration is needed in most skill-aware agents.

## Usage

Once installed, just ask your agent things like:

- "What is on my calendar today?"
- "Add a project review tomorrow at 3pm for one hour."
- "Find all events this week that mention 'standup'."
- "Do I have any conflicts next week?"

Direct CLI equivalents are documented in [SKILL.md](SKILL.md), for example:

```bash
gcalcli agenda "today" "7 days"
gcalcli quick "Lunch with Alex tomorrow at noon"
gcalcli search "standup" "Feb 1" "Feb 28"
scripts/sync.sh
```

## Local cache and configuration

`scripts/sync.sh` writes two files under `~/.zcode/calendar/`:

- `events.tsv` — raw `gcalcli` export
- `events.json` — structured cache with `last_sync`, `timezone` and `events`

Run the sync script after any write operation (add/edit/delete) so the cache
stays current. The default timezone is `Asia/Shanghai` and the cache path is
hard-coded in `scripts/sync.sh`; edit those two variables if you need a
different setup.

Google OAuth credentials are managed by `gcalcli` in your own home directory.
They are never stored in this repository.

## License

MIT — see [LICENSE](LICENSE). Original author: Shaun Tsai.
