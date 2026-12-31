#!/bin/sh
# One-line installer for vein (Excalidraw-like ASCII/Unicode diagramming TUI in Blood).
#
# Usage:
#   curl -fsSL https://raw.githubusercontent.com/KumarPrateek16/vein-cli/main/install.sh | sh
#
# Installs the compiled `vein` binary into $VEIN_BIN_DIR (default: $HOME/.local/bin)
# from source cloned into $VEIN_SRC_DIR (default: $HOME/.local/share/vein).
set -eu

REPO_URL="${VEIN_REPO_URL:-https://github.com/KumarPrateek16/vein-cli.git}"
SRC_DIR="${VEIN_SRC_DIR:-$HOME/.local/share/vein}"
BIN_DIR="${VEIN_BIN_DIR:-$HOME/.local/bin}"

say() { printf '%s\n' "$*"; }
err() { printf 'vein-install: %s\n' "$*" >&2; }
die() { err "$*"; exit 1; }

find_blood() {
    if command -v blood >/dev/null 2>&1; then
        command -v blood
        return 0
    fi
    if [ -x "$HOME/.blood/bin/blood" ]; then
        printf '%s\n' "$HOME/.blood/bin/blood"
        return 0
    fi
    return 1
}

main() {
    command -v git >/dev/null 2>&1 || die "git is required"
    command -v clang >/dev/null 2>&1 || die "clang (16+) is required to compile Blood programs"

    if BLOOD_BIN="$(find_blood)"; then
        say "Using Blood: $BLOOD_BIN"
    else
        say "Blood toolchain not found — installing Blood first..."
        command -v curl >/dev/null 2>&1 || die "curl is required to install Blood"
        curl -fsSL https://blood-lang.org/install.sh | sh
        BLOOD_BIN="$(find_blood)" || die "Blood installation finished but 'blood' was not found"
    fi

    mkdir -p "$(dirname "$SRC_DIR")" "$BIN_DIR"
    if [ -d "$SRC_DIR/.git" ]; then
        say "Updating vein source in $SRC_DIR..."
        git -C "$SRC_DIR" fetch --depth 1 origin main
        git -C "$SRC_DIR" reset --hard origin/main
    else
        say "Cloning vein into $SRC_DIR..."
        git clone --depth 1 "$REPO_URL" "$SRC_DIR"
    fi

    say "Building vein..."
    (cd "$SRC_DIR" && "$BLOOD_BIN" build)

    install -m 0755 "$SRC_DIR/vein" "$BIN_DIR/vein"
    say "Installed vein to $BIN_DIR/vein"

    case ":${PATH:-}:" in
        *":$BIN_DIR:"*)
            say "Done! Run 'vein' from any terminal."
            ;;
        *)
            say ""
            say "Add $BIN_DIR to your PATH:"
            say "  export PATH=\"$BIN_DIR:\$PATH\""
            say "Then run 'vein' from any terminal."
            ;;
    esac
}

main "$@"
