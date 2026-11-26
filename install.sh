#!/usr/bin/env bash
set -Eeuo pipefail

HERE="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
BIN="${HOME}/.local/bin/stack"
COMPLETION="${HOME}/.local/share/bash-completion/completions/stack"

case "${1:-install}" in
    install)
        if command -v stack >/dev/null 2>&1 && [[ "$(readlink -f "$(command -v stack)")" != "${HERE}/stack" ]]; then
            printf 'Erro: já existe outro comando stack (%s). Remova-o antes de instalar.\n' "$(command -v stack)" >&2
            exit 1
        fi
        chmod +x "${HERE}/stack"
        mkdir -p "$(dirname "${BIN}")" "$(dirname "${COMPLETION}")"
        ln -sfn "${HERE}/stack" "${BIN}"
        install -m 0644 "${HERE}/stack-completion.bash" "${COMPLETION}"
        printf 'stack instalado em %s (autocomplete vale a partir do próximo terminal).\n' "${BIN}"
        ;;
    uninstall)
        rm -f "${BIN}" "${COMPLETION}"
        printf 'stack removido.\n'
        ;;
    *)
        printf 'Uso: bash install.sh [install|uninstall]\n'
        [[ "$1" =~ ^(help|-h|--help)$ ]]
        ;;
esac
