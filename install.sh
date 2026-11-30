#!/bin/bash
#===============================================================================
# jimmy installer
#
#   ./install.sh             install to ~/.local/bin (or $PREFIX/bin)
#   sudo ./install.sh        install to /usr/local/bin
#   ./install.sh --uninstall remove installed files
#
# Environment overrides:
#   PREFIX   install root (default: /usr/local if root, else $HOME/.local)
#===============================================================================
set -euo pipefail

FILES=(jimmy jimmy-cli)

if [[ ${1:-} == "--uninstall" ]]; then
  PREFIX="${PREFIX:-/usr/local}"
  [[ $EUID -ne 0 && $PREFIX == /usr/local ]] && PREFIX="$HOME/.local"
  for f in "${FILES[@]}"; do
    rm -f "$PREFIX/bin/$f" && echo "removed $PREFIX/bin/$f"
  done
  exit 0
fi

PREFIX="${PREFIX:-}"
if [[ -z $PREFIX ]]; then
  if [[ $EUID -eq 0 ]]; then
    PREFIX=/usr/local
  else
    PREFIX="$HOME/.local"
  fi
fi

mkdir -p "$PREFIX/bin"
for f in "${FILES[@]}"; do
  install -m 0755 "$(dirname "$0")/$f" "$PREFIX/bin/$f"
  echo "installed $PREFIX/bin/$f"
done

# --- dependency check ---
missing=()
command -v python3 >/dev/null || missing+=("python3 (required)")
command -v curl >/dev/null || missing+=("curl (needed for one-shot/json mode)")

if [[ ${#missing[@]} -gt 0 ]]; then
  echo "WARNING: missing dependencies:" >&2
  printf '  - %s\n' "${missing[@]}" >&2
  echo "Install them with your package manager, e.g.:" >&2
  echo "  Debian/Ubuntu: sudo apt-get install python3 curl" >&2
  echo "  Fedora:        sudo dnf install python3 curl" >&2
  echo "  Arch:          sudo pacman -S python curl" >&2
else
  echo "dependencies OK: python3, curl"
fi

# --- PATH check ---
case ":$PATH:" in
  *":$PREFIX/bin:"*) ;;
  *)
    echo "NOTE: $PREFIX/bin is not on your PATH." >&2
    echo "Add this line to your shell rc file (~/.bashrc, ~/.zshrc, ...):" >&2
    echo "  export PATH=\"$PREFIX/bin:\$PATH\"" >&2
    ;;
esac

echo
echo "Done! Type 'jimmy' to start chatting."
