#!/usr/bin/env bash
set -Eeuo pipefail

BIN_DIR="${HOME}/.local/bin"
COMPLETION_DIR="${HOME}/.local/share/bash-completion/completions"
MARKER="# gerado por install.sh (CLI de projeto)"

usage() {
    cat <<EOF
Uso:
  bash install.sh install <prefixo> [pasta do projeto]   (padrão: pasta atual)
  bash install.sh uninstall <prefixo>

O comando <prefixo> repassa tudo para o appDev (ou app) da pasta do projeto:
  <prefixo> restart api   →   appDev restart api
EOF
}

die() {
    printf 'Erro: %s\n' "$1" >&2
    exit 1
}

valid_prefix() {
    [[ "$1" =~ ^[a-z][a-z0-9-]*$ ]] || die "use só letras minúsculas, números e hífen no prefixo (ex.: rota)."
}

owned_by_us() {
    grep -qxF "${MARKER}" "${BIN_DIR}/$1" 2>/dev/null
}

install_cli() {
    local name="$1" dir app
    valid_prefix "${name}"
    dir="$(cd "${2:-.}" && pwd)" || die "pasta não encontrada: ${2}"
    for candidate in appDev app; do
        [[ -x "${dir}/${candidate}" ]] && app="${dir}/${candidate}" && break
    done
    [[ -n "${app:-}" ]] || die "nenhum appDev ou app executável em ${dir} (confira o chmod +x)."
    if command -v "${name}" >/dev/null 2>&1 && ! owned_by_us "${name}"; then
        die "já existe um comando ${name} ($(command -v "${name}")); escolha outro prefixo."
    fi

    mkdir -p "${BIN_DIR}" "${COMPLETION_DIR}"
    printf '#!/usr/bin/env bash\n%s\ncd %q && exec %q "$@"\n' "${MARKER}" "${dir}" "${app}" > "${BIN_DIR}/${name}"
    chmod +x "${BIN_DIR}/${name}"

    local fn="_${name//-/_}_completion"
    cat > "${COMPLETION_DIR}/${name}" <<EOF
${fn}() {
    [[ \${COMP_CWORD} -eq 1 ]] || return 0
    COMPREPLY=(\$(compgen -W "\$($(printf '%q' "${app}") help 2>/dev/null | awk '/^Opções/{exit} /^  [a-z]/{print \$1}')" -- "\${COMP_WORDS[1]}"))
}
complete -F ${fn} ${name}
EOF

    printf '%s instalado: %s restart, %s logs, %s status… (projeto: %s)\n' "${name}" "${name}" "${name}" "${name}" "${dir}"
    printf 'O autocomplete vale a partir do próximo terminal.\n'
}

uninstall_cli() {
    local name="$1"
    valid_prefix "${name}"
    owned_by_us "${name}" || die "${BIN_DIR}/${name} não foi criado por este instalador; nada removido."
    rm -f "${BIN_DIR}/${name}" "${COMPLETION_DIR}/${name}"
    printf '%s removido.\n' "${name}"
}

case "${1:-}" in
    install) [[ $# -ge 2 ]] || { usage; exit 1; }; install_cli "$2" "${3:-.}" ;;
    uninstall) [[ $# -eq 2 ]] || { usage; exit 1; }; uninstall_cli "$2" ;;
    *) usage; [[ "${1:-}" =~ ^(help|-h|--help)$ ]] ;;
esac
