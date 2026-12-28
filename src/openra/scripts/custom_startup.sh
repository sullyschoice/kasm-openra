#!/usr/bin/env bash
set -ex
START_COMMAND="/opt/openra/launcher.sh"

FORCE=$2

kasm_startup() {
    if [ -z "$DISABLE_CUSTOM_STARTUP" ] || [ -n "$FORCE" ] ; then
        echo "Entering process startup loop"
        set +x
        /usr/bin/filter_ready
        /usr/bin/desktop_ready
        while true
        do
            # Not while it is already running, e.g. from the desktop shortcut
            if ! pgrep -f "^/bin/bash /opt/openra/launcher.sh|^bash /opt/openra/launcher.sh|/OpenRA Game.Mod=" > /dev/null
            then
                set +e
                $START_COMMAND ${APP_ARGS}
                set -e
            fi
            sleep 2
        done
        set -x
    fi
}

kasm_startup
