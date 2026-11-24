#!/usr/bin/env bash
# One-time setup for the Transcend testbed. Run inside WSL2 Ubuntu.
# Downloads PX4 (px4xplane fork) at the tested commit and installs PX4's build dependencies.
set -euo pipefail

PX4_REPO="https://github.com/alireza787b/PX4-Autopilot-Me.git"
PX4_BRANCH="px4xplane-sitl"
PX4_COMMIT="ca38a86fe84b1830311187a7a39e6a277be69c16"
PX4_DIR="${PX4_DIR:-$HOME/PX4-Autopilot-Me}"

if [[ -d "$PX4_DIR/.git" ]]; then
    echo "Using existing PX4 checkout: $PX4_DIR"
else
    git clone --branch "$PX4_BRANCH" "$PX4_REPO" "$PX4_DIR"
fi

cd "$PX4_DIR"

if [[ "$(git rev-parse HEAD)" != "$PX4_COMMIT" ]]; then
    if [[ -n "$(git status --porcelain --untracked-files=no)" ]]; then
        echo "ERROR: $PX4_DIR has local changes. Commit or stash them, or set PX4_DIR to a new folder." >&2
        exit 1
    fi
    git fetch origin "$PX4_BRANCH"
    git checkout --detach "$PX4_COMMIT"
fi

git submodule update --init --recursive

# --no-nuttx skips the toolchain for real flight-controller hardware; simulation does not need it.
bash ./Tools/setup/ubuntu.sh --no-nuttx

cat <<EOF

PX4 setup finished (commit ${PX4_COMMIT:0:7} in $PX4_DIR).
Next:
  1. In Windows PowerShell run:  wsl --shutdown
  2. Reopen Ubuntu and follow "Connect and fly" in the README.
EOF
