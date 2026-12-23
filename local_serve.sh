#!/usr/bin/env bash
# Run the website on your computer and open it in the browser (macOS and Linux).
# Usage: ./local_serve.sh [extra `jekyll serve` options, e.g. --port 4001]
cd "$(dirname "$0")" || exit 1

ruby_ok() {
  command -v ruby >/dev/null 2>&1 &&
    ruby -e 'exit(Gem::Version.new(RUBY_VERSION) >= Gem::Version.new("3.1") ? 0 : 1)'
}

# Homebrew's Ruby is often installed but not on the PATH (macOS ships an old one).
if ! ruby_ok && command -v brew >/dev/null 2>&1; then
  brew_ruby="$(brew --prefix ruby 2>/dev/null)/bin"
  [ -x "$brew_ruby/ruby" ] && PATH="$brew_ruby:$PATH"
fi

if ! ruby_ok || ! command -v bundle >/dev/null 2>&1; then
  echo "Cannot run Jekyll: Ruby 3.1 or later, with Bundler, is required."
  echo
  case "$(uname -s)" in
    Darwin)
      echo "On macOS, with Homebrew (https://brew.sh):"
      echo "  brew install ruby"
      ;;
    *)
      echo "On Debian or Ubuntu:"
      echo "  sudo apt install ruby-full build-essential"
      echo "On Fedora:"
      echo "  sudo dnf install ruby ruby-devel gcc gcc-c++ make"
      ;;
  esac
  echo "Other systems: https://jekyllrb.com/docs/installation/"
  echo "If Ruby is recent enough but Bundler is missing:  gem install bundler"
  echo
  echo "Then run this script again. Jekyll itself is installed automatically."
  exit 1
fi

if ! bundle check >/dev/null 2>&1; then
  echo "Installing Jekyll and its dependencies (first run only)..."
  if ! bundle install; then
    echo
    echo "Installation failed; see the messages above. If it is a permission error, run:"
    echo "  bundle config set --local path vendor/bundle"
    echo "and then run this script again."
    exit 1
  fi
fi

echo "Starting the site. Press Ctrl+C to stop."
exec bundle exec jekyll serve --open-url "$@"
