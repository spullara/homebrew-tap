# spullara/homebrew-tap

```sh
brew install spullara/tap/openidea-code
```

`openidea-code` runs the OpenIDEA search, code insight and refactoring tools from a shell
(macOS and Linux). Source: https://github.com/spullara/openidea

## Updating a formula

After a `code-cli-v*` release finishes, in a checkout of spullara/openidea:

```sh
scripts/code-cli-formula.sh code-cli-vX.Y.Z > ../homebrew-tap/Formula/openidea-code.rb
```

Then commit and push it here.
