#!/bin/bash

LOG_DIR="$HOME/Documents/Mini_Projects/Linux_and_Command_Line_Mastery/logs"
TARGET_DIR="$HOME/Documents/Mini_Projects/Linux_and_Command_Line_Mastery/artifacts"

mkdir -p "$LOG_DIR" "$TARGET_DIR"

for i in 1 2 3; do
    if [ ! -d "$TARGET_DIR/subdir_$i" ]; then
        mkdir -p "$TARGET_DIR/subdir_$i"
        echo "$(date): created subdir_$i" >> "$LOG_DIR/create.log"
    else
        echo "$(date): subdir_$i already exists" >> "$LOG_DIR/create.log"
    fi
done

echo "Done. Log at $LOG_DIR/create.log"
