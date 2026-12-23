# #235 Gemfile.lock

Voice and canonical order of the `reference/languages.yml` of the corpus.Sources and fixtures are original.

## Goal

Generate and use a real Gemfile.lock to solve Rake and print Hello, World!.

Gemfile.lock is produced by a genuine Bundler resolution, without inventing checksums or versions. Gemfile and Rakefile are original fixtures. The log records the local installation of the official gem in work, lock/check and Bundler execution; Ruby is invoked explicitly to avoid system shebangs.

## Toolchain and reproduction

Ruby 3.2.3; RubyGems package 3.4.20; Bundler reports 2.4.19 (Ubuntu package 2.4.20-1); Rake 13.3.0

Commands in the example folder with the tools available in PATH. Use a temporary copy for build and output; test dependencies are isolated in work.

```text
gem install --local rake-13.3.0.gem --no-document
bundle lock --local
bundle check
```

```text
bundle exec rake
```

## Expected result and status

Dependencies satisfied and the default Rake task produces stdout Hello, World! followed by newline.

Artifact created: yes. syntax verified: yes. behavior verified: yes.

The `verification/toolchain.json` log records provenance and versions, SHA-256 of sources, actual commands, exit/stdout/stderr and test scope.

## Primary sources

- https://bundler.io/man/bundle-lock.1.html
- https://bundler.io/man/bundle-exec.1.html
- https://rubygems.org/gems/rake/versions/13.3.0
