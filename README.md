# Homebrew tap for fracht

[fracht](https://github.com/sockel12/fracht) is a Cargo-like package manager and build tool for C++.

## Install

```sh
brew tap sockel12/tap
brew trust sockel12/tap
brew install fracht
```

Homebrew 7 and newer load formulae from a tap outside Homebrew only after `brew trust`; older versions do not have that command, leave the line out there.

This installs the released programs `fracht` and `fracht-registry`. Nothing is compiled.

| System | Supported |
|---|---|
| macOS, Apple silicon and Intel | yes |
| Linux, x86_64 | yes |
| Linux, other processors | no; take an archive from the [releases](https://github.com/sockel12/fracht/releases) or build from source |

## Update and remove

```sh
brew upgrade fracht
brew uninstall fracht
brew untrust sockel12/tap
brew untap sockel12/tap
```

## Maintaining the formula

`Formula/fracht.rb` is written by a script. After a fracht release is published:

```sh
scripts/update-formula.sh 0.2.0
brew style Formula/fracht.rb
git commit -am "feat: fracht 0.2.0"
git push
```

The script reads the checksums from the release's `SHA256SUMS`. To change what the formula does, change the script.
