#!/usr/bin/env bash
# =============================================================================
#  board_mount.sh - monta/desmonta uma pasta da placa como pasta LOCAL (./board)
#  via sshfs. Leitura e escrita direto no filesystem da placa, sem scp.
#
#  Requer: sudo apt install sshfs
# =============================================================================
set -euo pipefail

# Alias do ~/.ssh/config e pasta remota (relativa ao $HOME da placa).
#Configure as variáveis de ambiente ou configure chave ssh e mude "rock4d" 
#Munde rknnSync para seu repositório na raiz da placa
SSH_HOST="${BOARD_SSH_HOST:-orangepi@192.168.1.16}"
BOARD_REMOTE_DIR="${BOARD_REMOTE_DIR:-rknnSync}"
# =============================================================================

MOUNT_POINT="$(cd "$(dirname "$0")" && pwd)/board"

# ------------------------------------------------------------------ helpers

log() { printf '[board] %s\n' "$*"; }

mount_morto() {
    [ -e "$MOUNT_POINT" ] || return 1
    ls "$MOUNT_POINT" >/dev/null 2>&1 && return 1
    return 0
}

montado() {
    mountpoint -q "$MOUNT_POINT" 2>/dev/null
}

desmonta() {
    fusermount3 -u "$MOUNT_POINT" 2>/dev/null \
        || fusermount -u "$MOUNT_POINT" 2>/dev/null \
        || sudo umount -l "$MOUNT_POINT" 2>/dev/null \
        || return 1
    return 0
}

# ------------------------------------------------------------------- mount

step_mount() {
    if mount_morto; then
        log "mount anterior quebrado (placa sumiu ou host mudou), limpando"
        if desmonta; then
            log "limpo"
        else
            log "nao consegui desmontar automaticamente"
            log "tente: sudo umount -l $MOUNT_POINT"
            exit 1
        fi
    fi

    if montado; then
        log "ja montado em $MOUNT_POINT"
        return 0
    fi

    mkdir -p "$MOUNT_POINT"

    if ! ssh -o BatchMode=yes -o ConnectTimeout=8 "$SSH_HOST" true 2>/dev/null; then
        log "nao alcanco '$SSH_HOST' por ssh sem senha"
        log "diagnostique com: ssh -v $SSH_HOST"
        log "se o IP da placa mudou, ajuste HostName em ~/.ssh/config"
        exit 1
    fi

    if ! command -v sshfs >/dev/null 2>&1; then
        log "sshfs nao instalado: sudo apt install sshfs"
        exit 1
    fi

    sshfs "$SSH_HOST:$BOARD_REMOTE_DIR" "$MOUNT_POINT" \
        -o reconnect,ServerAliveInterval=15,ServerAliveCountMax=3,follow_symlinks

    log "montado em $MOUNT_POINT  ($SSH_HOST:$BOARD_REMOTE_DIR)"
    log "conteudo:"
    ls "$MOUNT_POINT"
}

# ------------------------------------------------------------------ umount

step_umount() {
    if mount_morto; then
        log "mount quebrado, forcando"
        desmonta && log "desmontado" || { log "falhou; tente: sudo umount -l $MOUNT_POINT"; exit 1; }
        return 0
    fi

    if montado; then
        desmonta && log "desmontado" || { log "falhou; tente: sudo umount -l $MOUNT_POINT"; exit 1; }
    else
        log "nao estava montado"
    fi
}

# ------------------------------------------------------------------ status

step_status() {
    if mount_morto; then
        log "QUEBRADO em $MOUNT_POINT (mount zumbi)"
        log "rode: $0 umount   e depois   $0 mount"
        return 0
    fi

    if montado; then
        log "MONTADO em $MOUNT_POINT  ($SSH_HOST:$BOARD_REMOTE_DIR)"
        ls "$MOUNT_POINT"
    else
        log "nao montado"
    fi
}

# -------------------------------------------------------------------- main

case "${1:-status}" in
    mount)  step_mount  ;;
    umount) step_umount ;;
    status) step_status ;;
    *)
        echo "uso: $0 [mount|umount|status]"
        echo "  variaveis: BOARD_SSH_HOST (default rock4d)"
        echo "             BOARD_REMOTE_DIR (default rknnSync)"
        exit 1
        ;;
esac
