#!/usr/bin/env bash
# Usage: launcher.sh [ra|cnc|d2k] [OpenRA arguments]
# The game comes from the first argument, then OPENRA_MOD, then a menu.
case "$1" in
    ra|cnc|d2k) MOD=$1; shift ;;
    *) MOD=$OPENRA_MOD ;;
esac

case "$MOD" in
    ra|cnc|d2k) ;;
    *)
        MOD=$(GSK_RENDERER=cairo zenity --list --title "OpenRA" --text "Choose a game" \
            --width 420 --height 320 --hide-header --print-column 1 --hide-column 1 \
            --column id --column Game \
            ra "Red Alert" cnc "Tiberian Dawn" d2k "Dune 2000" 2> /dev/null)
        ;;
esac
[ -n "$MOD" ] || exit 0

# System information isn't sent to OpenRA unless you turn it on in the game settings
ARGS=("Debug.SystemInformationVersionPrompt=999" "Debug.SendSystemInformation=False" "$@")

if [ -f /opt/VirtualGL/bin/vglrun ] && [ -n "${KASM_EGL_CARD}" ] && [ -n "${KASM_RENDERD}" ] && [ -O "${KASM_RENDERD}" ] && [ -O "${KASM_EGL_CARD}" ]; then
    echo "Starting OpenRA ($MOD) with GPU acceleration on EGL device ${KASM_EGL_CARD}"
    exec vglrun -d "${KASM_EGL_CARD}" "/opt/openra/$MOD/AppRun" "${ARGS[@]}"
fi
echo "Starting OpenRA ($MOD) with software rendering"
exec "/opt/openra/$MOD/AppRun" "${ARGS[@]}"
