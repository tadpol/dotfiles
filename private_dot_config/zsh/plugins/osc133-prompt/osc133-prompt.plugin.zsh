# osc133-prompt.plugin.zsh
# Emits OSC 133 semantic-prompt marks for the terminal:
#   A: prompt start   C: command start   D: command finished (with exit code)
# A terminal can use these to jump between prompts.
#
# Not loaded for non-interactive shells.

[[ -o interactive ]] || return

typeset -g __osc133_seen=0

function __osc133_preexec() {
    printf '\033]133;C\a'
}

function __osc133_precmd() {
    local ret=$?
    # D describes a command that already ran; skip it before the first command.
    if (( __osc133_seen )); then
        printf '\033]133;D;%s\a' "$ret"
    fi
    __osc133_seen=1
    printf '\033]133;A\a'
}

autoload -Uz add-zsh-hook
add-zsh-hook preexec __osc133_preexec
add-zsh-hook precmd __osc133_precmd
