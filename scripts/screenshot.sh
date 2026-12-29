#!/usr/bin/env bash
set -euo pipefail

case "${1:-}" in
    quick)
        # Select a region and copy it to clipboard
        geometry="$(slurp)" || exit 0
        grim -g "$geometry" - | wl-copy --type image/png
        ;;

    full)
        # Capture entire screen and open Satty
        grim -t ppm - | satty --filename -
        ;;

    *)
        echo "Usage: $(basename "$0") {quick|full}" >&2
        exit 1
        ;;
esac
