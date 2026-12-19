# sockel12's Homebrew tap

Formulae for software that is not in Homebrew itself.

| Formula | What it installs | Systems |
|---|---|---|
| `fracht` | [fracht](https://github.com/sockel12/fracht), a Cargo-like package manager and build tool for C++ | macOS (Apple silicon, Intel), Linux x86_64 |

## Install

```sh
brew tap sockel12/tap
brew trust sockel12/tap
brew install <formula>
```

Homebrew 7 and newer load formulae from a tap outside Homebrew only after `brew trust`; older versions do not have that command, leave the line out there.

## Update and remove

```sh
brew upgrade <formula>
brew uninstall <formula>
brew untrust sockel12/tap
brew untap sockel12/tap
```

## Maintaining

Each formula is one file, `Formula/<name>.rb`. To add software, add its file and a row to the table above.

A formula that follows the releases of a GitHub repository is listed in `upstreams.txt`. The workflow `bump.yml` checks those repositories every six hours, and whenever it is started by hand, and commits the new version of each formula that is behind.

To move a formula by hand, once the version can be downloaded:

```sh
scripts/bump.sh <formula> <version>
brew style Formula/<formula>.rb
git commit -am "feat: <formula> <version>"
git push
```

`bump.sh` puts the version into every `url` of the formula, downloads each one and writes its checksum into the `sha256` that follows. It works for any formula whose URLs contain the version.
