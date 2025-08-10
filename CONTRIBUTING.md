# Contributing

This repo is my personal portfolio, but suggestions and tiny fixes are welcome.

## Style
- Keep case write-ups concise and technical.
- English prose; short sentences.
- Filenames: lowercase, hyphen-separated.

## Add a new case (maintainer-only)
Use the helper script:
```
./scripts/new_case.sh "Title" slug
```
Then fill `README.md` and `status.json` inside the new folder.

## Commit style
Use Conventional Commits:
- `docs: add case 0002 foo-bar`
- `fix: correct link for 0001`
- `chore: CI tweaks`
