# Set PATH, MANPATH, etc., for Homebrew.
eval "$(/opt/homebrew/bin/brew shellenv)"

# Added by swiftly
# . "/Users/sean7218/.swiftly/env.sh"

# Added by swiftly
. "/Users/sean7218/.swiftly/env.sh"

export PATH="/Applications/Sublime Text.app/Contents/SharedSupport/bin:$PATH"


# Added by `rbenv init` on Tue Feb 24 14:26:22 EST 2026
eval "$(rbenv init - --no-rehash zsh)"
unset GEM_HOME GEM_PATH

# >>> Codex installer >>>
export PATH="/Users/sean7218/.local/bin:$PATH"
# <<< Codex installer <<<
