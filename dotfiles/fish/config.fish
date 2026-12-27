if test -x /home/linuxbrew/.linuxbrew/bin/brew
    /home/linuxbrew/.linuxbrew/bin/brew shellenv fish | source
end

if test -x /opt/homebrew/bin/brew
    /opt/homebrew/bin/brew shellenv fish | source
end

# Puts ~/.local/bin on PATH, which mise needs on Linux.
for file in ~/.config/fish/conf.d/custom/*.fish
    source "$file"
end

# >>> mise:activate >>> managed by mise — do not edit between markers
mise activate fish | source
# <<< mise:activate <<<

if status is-interactive
    if functions -q fzf_configure_bindings
        fzf_configure_bindings --history=
    end

    command -q atuin; and atuin init fish | source
    command -q starship; and starship init fish | source
    command -q zoxide; and zoxide init fish | source

    source ~/.config/fish/aliases.fish
end

if test (uname) = Darwin
    # Added by LM Studio CLI (lms)
    set -gx PATH $PATH $HOME/.lmstudio/bin
    # End of LM Studio CLI section

    # opencode
    fish_add_path $HOME/.opencode/bin

    # pnpm
    set -gx PNPM_HOME "$HOME/Library/pnpm"
    if not string match -q -- "$PNPM_HOME/bin" $PATH
        set -gx PATH "$PNPM_HOME/bin" $PATH
    end
    # pnpm end

    # qlty
    set --export QLTY_INSTALL "$HOME/.qlty"
    set --export PATH $QLTY_INSTALL/bin $PATH
    set -gx AI_MEMORY_SERVER_URL "127.0.0.1:49392"
    # Added by Devin
    fish_add_path $HOME/.codeium/windsurf/bin
end
