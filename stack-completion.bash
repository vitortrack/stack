_stack_completion() {
    [[ ${COMP_CWORD} -eq 1 ]] || return 0
    COMPREPLY=($(compgen -W "$(stack --complete 2>/dev/null)" -- "${COMP_WORDS[1]}"))
}
complete -F _stack_completion stack
