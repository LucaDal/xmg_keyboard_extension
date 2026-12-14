#!/usr/bin/env bash

SCRIPT_DIR="$(cd -- "$(dirname "$0")" && pwd -P)"
VENV_DIR="$SCRIPT_DIR/ste_env"
LOGFILE="$SCRIPT_DIR/app.log"

echo "SCRIPT_DIR=$SCRIPT_DIR"
echo "VENV_DIR=$VENV_DIR"
echo "LOGFILE=$LOGFILE"

cd "$SCRIPT_DIR" || exit 1

rm -f "$LOGFILE"

while true; do
    "$VENV_DIR/bin/python" "$SCRIPT_DIR/app.py"
    EXIT_CODE=$?

    if [ "$EXIT_CODE" -ne 42 ]; then
        exit "$EXIT_CODE"
    fi
done
