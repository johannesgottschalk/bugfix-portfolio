# Bugfix Portfolio – Johannes Gottschalk

A curated, reproducible collection of my open-source bug fixes and tiny papercuts.  
Each **case** contains: a short write-up, repro steps, logs (before/after), patch/diff, and links to upstream issues/PRs.

## Quickstart
- `cases/` — one folder per fix (see ID scheme below).
- `scripts/` — helpers to scaffold new cases and validate metadata.
- CI runs `scripts/validate.sh` on every push.

## Case ID scheme
`NNNN-slug` (4-digit, zero-padded). Example: `0001-godot-27765-rcedit-preflight`.

## Case format
```
cases/0001-godot-27765-rcedit-preflight/
├── README.md        # 1-pager: Summary, Root cause, Fix, Impact
├── status.json      # metadata: upstream links, dates, tags
├── repro/           # minimal steps, assets or scripts
├── logs/            # before.txt, after.txt
├── patch/           # .patch or link to commit/PR
└── screenshots/     # optional PNGs/GIFs
```

## How to add a new case
```
./scripts/new_case.sh "Title here" slug-here
# edit the generated README.md and status.json
git add -A && git commit -m "docs: add case NNNN <slug>"
```

## Conventions
- **Conventional Commits** for this repo (`docs:`, `fix:`, `chore:`).
- Keep write-ups short (≤ 200 words), include *root cause* and *user impact*.
- Prefer **patch files** or direct links to upstream PRs over pasted code.
- Privacy: only include logs/assets you are allowed to share.

## License
MIT — see [LICENSE](LICENSE).
