# spullara/homebrew-tap

```sh
brew install spullara/tap/openidea-code
```

`openidea-code` runs the OpenIDEA search, code insight and refactoring tools from a shell
(Apple Silicon Macs and Linux). Source: https://github.com/spullara/openidea

## Updates

A `code-cli-v*` release of spullara/openidea writes `Formula/openidea-code.rb` here as it
publishes (with a deploy key that can write to this repository only), and commits only when the
formula changed. To write it by hand, in a checkout of this repository:

```sh
scripts/openidea-code-formula.sh code-cli-vX.Y.Z > Formula/openidea-code.rb
```
