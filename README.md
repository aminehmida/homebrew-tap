# homebrew-tap

Personal Homebrew tap for [aminehmida](https://github.com/aminehmida)'s projects.

## Usage

```bash
brew install aminehmida/tap/roam              # macOS and Linux
brew install --cask aminehmida/tap/adwamtally # macOS
```

## Formulae

| Formula | Description |
|------|-------------|
| [`roam`](Formula/roam.rb) | [roam](https://github.com/aminehmida/roam): folders, tool profiles and agent sessions that move between machines |

`Formula/roam.rb` is copied from roam's newest release by
[`update.yml`](.github/workflows/update.yml), every six hours or by hand:
`gh workflow run update.yml --repo aminehmida/homebrew-tap`.

## Casks

| Cask | Description |
|------|-------------|
| [`adwamtally`](Casks/adwamtally.rb) | [Adwam Tally](https://github.com/aminehmida/AdwamTally) — menu-bar tally counter for dhikr (tasbih) counting |
