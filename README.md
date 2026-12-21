# m16t Homebrew tap

Install [m16t](https://github.com/mbarakaja/m16t) and its language server,
`m16t-lsp`, on Apple Silicon or Intel macOS:

```sh
brew tap mbarakaja/tap
brew trust --formula mbarakaja/tap/m16t
brew install mbarakaja/tap/m16t
```

Homebrew 7 requires the trust command for third-party formulae. Skip that
command on older versions of Homebrew that do not have `brew trust`.

To upgrade:

```sh
brew update
brew upgrade mbarakaja/tap/m16t
```

The formula installs verified binaries from GitHub Releases. See
[the m16t release guide](https://github.com/mbarakaja/m16t/blob/main/docs/releasing.md#update-the-homebrew-formula)
for update instructions.
