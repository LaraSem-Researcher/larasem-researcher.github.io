#!/usr/bin/env bash
#
# Local preview of the site at http://localhost:4000 (Ctrl+C to stop).
#
#   scripts/preview.sh
#
# Rebuilds the page as you edit: templates, posts and _data right away, and
# _sass/ and _js/ through scripts/build-assets.js. Refresh the browser to see
# changes.
#
# Why this script and not `bundle exec jekyll serve`: the Ruby that ships with
# macOS (2.6) is too old for the Jekyll version in the Gemfile. So on Ruby
# older than 3.1 this installs Jekyll 4.2 and plugin versions that still
# support it, into vendor/preview-gems (gitignored, nothing system-wide). The
# page it builds matches the real one; GitHub itself builds with the Gemfile's
# versions. With Ruby 3.1 or newer it uses the Gemfile via Bundler instead.
#
# First run takes a few minutes (gems and node packages); later runs start
# in seconds. Set PORT to use a port other than 4000.

set -euo pipefail

cd "$(dirname "$0")/.."
ROOT="$PWD"
PORT="${PORT:-4000}"

# --- Node packages for compiling CSS and JS ---------------------------------
if [ ! -d node_modules/gulp ]; then
  echo "==> Installing node packages (first run only)..."
  # Through yarn, so yarn.lock is honored rather than rewritten.
  npx --yes yarn@1 install --frozen-lockfile --silent
fi

# --- Jekyll -----------------------------------------------------------------
ruby_ok=$(ruby -e 'print Gem::Version.new(RUBY_VERSION) >= Gem::Version.new("3.1") ? 1 : 0')

if [ "$ruby_ok" = 1 ]; then
  if ! bundle check >/dev/null 2>&1; then
    echo "==> Installing gems from the Gemfile (first run only)..."
    bundle config set --local path vendor/bundle
    bundle install
  fi
  JEKYLL=(bundle exec jekyll)
else
  export GEM_HOME="$ROOT/vendor/preview-gems"
  export GEM_PATH="$GEM_HOME"
  export PATH="$GEM_HOME/bin:$PATH"
  # Jekyll would otherwise load the Gemfile through Bundler and fail on its
  # versions.
  export JEKYLL_NO_BUNDLER_REQUIRE=true

  if [ ! -x "$GEM_HOME/bin/jekyll" ]; then
    echo "==> Installing Jekyll for Ruby $(ruby -e 'print RUBY_VERSION') into vendor/preview-gems (first run only)..."
    # Order matters: each pin is the last release of a dependency that still
    # runs on Ruby 2.6, installed before the gem that would pull a newer one.
    for gem_version in \
      ffi:1.15.5 i18n:1.12.0 em-websocket:0.5.3 public_suffix:5.1.1 \
      json:2.5.1 faraday:1.10.3 octokit:4.25.1 dotenv:2.8.1 webrick:1.9.2 \
      jekyll:4.2.2 jekyll-github-metadata:2.13.0
    do
      gem install --no-document --silent "${gem_version%%:*}" -v "${gem_version##*:}"
    done
  fi
  JEKYLL=(jekyll)
fi

# --- Serve -------------------------------------------------------------------
node scripts/build-assets.js --watch &
ASSETS_PID=$!
trap 'kill "$ASSETS_PID" 2>/dev/null || true' EXIT

echo "==> Serving at http://localhost:$PORT"
"${JEKYLL[@]}" serve --port "$PORT" --destination "$ROOT/_site"
