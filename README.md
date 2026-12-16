# spullara/homebrew-tap

```sh
brew install spullara/tap/openidea-code
```

`openidea-code` runs the OpenIDEA search, code insight and refactoring tools from a shell
(Apple Silicon Macs and Linux). Source: https://github.com/spullara/openidea

## Updates

A `code-cli-v*` release of spullara/openidea writes `Formula/openidea-code.rb` here as it
publishes (with a deploy key that can write to this repository only), and commits only when the
formula changed. `.github/workflows/update-openidea-code.yml` does the same on a schedule, as a
fallback, and by hand (Actions › Update openidea-code › Run workflow) for a given tag.
