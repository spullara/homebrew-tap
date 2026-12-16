# spullara/homebrew-tap

```sh
brew install spullara/tap/openidea-code
```

`openidea-code` runs the OpenIDEA search, code insight and refactoring tools from a shell
(Apple Silicon Macs and Linux). Source: https://github.com/spullara/openidea

## Updates

`.github/workflows/update-openidea-code.yml` runs every 10 minutes. It writes
`Formula/openidea-code.rb` from the newest `code-cli-v*` release of spullara/openidea and
commits it here. Run it by hand (Actions › Update openidea-code › Run workflow) to update
at once, or to write the formula of a given tag.
