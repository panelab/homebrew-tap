# A1Edit for Homebrew

```sh
brew install --cask panelab/tap/a1edit
```

A1Edit keeps itself up to date (Help > Check for Updates); `brew upgrade --cask --greedy a1edit` also works.
This tap is updated by the release job in [panelab/a1edit](https://github.com/panelab/a1edit).

# Egress for Homebrew

```sh
brew tap panelab/tap
brew trust --cask panelab/tap/egress
brew install --cask panelab/tap/egress
```

Egress keeps itself up to date (Egress > Check for Updates…); `brew upgrade --cask --greedy egress` also works.
The cask is updated by `tools/release.sh` in [panelab/egress](https://github.com/panelab/egress).
