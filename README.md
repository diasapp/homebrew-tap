# Homebrew tap for Dias

[Dias](https://dias.travel) is a free map maker for travelers and road trippers. This tap has its command-line client, [dias-cli](https://github.com/julianbialowas/dias-cli), for macOS and Linux.

```bash
brew install julianbialowas/tap/dias
```

To upgrade:

```bash
brew update
brew upgrade dias
```

Report problems in [dias-cli](https://github.com/julianbialowas/dias-cli/issues).

## How it is updated

[update.yml](.github/workflows/update.yml) checks for a new dias-cli release every six hours. It rewrites `Formula/dias.rb`, tests it and commits it. To run it now:

```bash
gh workflow run update.yml --repo julianbialowas/homebrew-tap
```

GitHub turns the schedule off after 60 days without a commit. If the command above says the workflow is disabled, run this first:

```bash
gh workflow enable update.yml --repo julianbialowas/homebrew-tap
```
