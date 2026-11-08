# rlaace423/tap

Homebrew formulae for tools published by [rlaace423](https://github.com/rlaace423).

## ssm-commander

[ssm-commander](https://github.com/rlaace423/ssm-commander) connects to EC2 instances and ECS containers
by name through AWS Session Manager.

```bash
brew install rlaace423/tap/ssm-commander
```

Homebrew installs Node for you. The Session Manager plugin is a cask, so it still needs its own command:

```bash
brew install --cask session-manager-plugin
```

Later releases arrive with `brew upgrade ssm-commander`.

Homebrew 7 loads formulae from third-party taps only after you trust them. The fully qualified name above
does that for you. If you tapped the repository first and `brew install ssm-commander` refuses to load the
formula, run `brew trust rlaace423/tap`.

## Keeping the formula current

A GitHub Actions workflow, [bump.yml](.github/workflows/bump.yml), compares the formula with the version
published on npm once a day. When npm is ahead it rewrites `url` and `sha256`, runs `brew audit`,
`brew install` and `brew test` on a macOS runner, and commits the result to `main`. Right after
`npm publish` you can run it at once instead of waiting for the schedule:

```bash
gh workflow run bump.yml -R rlaace423/homebrew-tap
```

GitHub pauses the schedule when the repository has seen no commits for 60 days; a manual run or any push
resumes it.
