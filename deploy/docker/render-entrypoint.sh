#!/bin/sh
# Temporary Render startup probe. Keep stdout/stderr unbuffered.
printf '%s\n' 'OPENJARVIS_RENDER_ENTRYPOINT: entered'
printf 'OPENJARVIS_RENDER_ENTRYPOINT: argv:'
for arg in "$@"; do printf ' <%s>' "$arg"; done
printf '\n'
jarvis "$@"
status=$?
printf 'OPENJARVIS_RENDER_ENTRYPOINT: jarvis exit=%s\n' "$status"
exit "$status"
