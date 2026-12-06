#!/usr/bin/env bash
set -e

cd -- "$(dirname -- "$0")"

bundler=bundle
if ! command -v "$bundler" >/dev/null 2>&1; then
  ruby_series=$(ruby -e 'print RUBY_VERSION.split(".").first(2).join(".")')
  bundler="bundle$ruby_series"
fi

exec "$bundler" exec jekyll serve --host 127.0.0.1 --baseurl "" --livereload "$@"
