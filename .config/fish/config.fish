if status is-interactive
    # Commands to run in interactive sessions can go here
end

# Disable greeting
set -g fish_greeting

# Useful aliases
alias ll 'ls -lah'
alias cls 'clear'

# Git shortcuts
alias gs 'git status'
alias ga 'git add'
alias gp 'git push'
alias gl 'git pull'
zoxide init fish | source
