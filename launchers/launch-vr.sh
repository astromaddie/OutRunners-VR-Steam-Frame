#!/usr/bin/env bash
set -euo pipefail
umask 077
here=$(cd -- "$(dirname -- "$0")" && pwd -P)
cd "$here"
export ORUNNERS_VR_DATA_DIR="$HOME/.local/share/OutRunnersVR"
export SDL_VIDEODRIVER=x11
mkdir -p "$ORUNNERS_VR_DATA_DIR"
if [[ -s ../outrunners.assets ]]; then
    exec ./OutRunners --vr --assets "$here/../outrunners.assets" "$@"
fi
[[ -s ../orunners.zip ]] || { echo "Can't find orunners.zip" >&2; exit 2; }
cache="$ORUNNERS_VR_DATA_DIR/assets"
if [[ ! -d "$cache" || ! -f "$cache/.ready" || ../orunners.zip -nt "$cache/.ready" ]]; then
    ./OutRunners --prepare --game "$here/../orunners.zip"
    touch "$cache/.ready"
fi
exec ./OutRunners --vr --assets "$cache" "$@"
