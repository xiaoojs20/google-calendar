#!/bin/bash
set -e

CALENDAR_DIR="$HOME/.zcode/calendar"
OUTPUT_FILE="$CALENDAR_DIR/events.json"
TSV_FILE="$CALENDAR_DIR/events.tsv"

mkdir -p "$CALENDAR_DIR"

# Check gcalcli is installed
if ! command -v gcalcli &> /dev/null; then
    echo "ERROR: gcalcli not installed. Run: pip install gcalcli"
    exit 1
fi

echo "Syncing Google Calendar..."

# Export next 30 days as TSV
gcalcli agenda --tsv --details all today "30 days" > "$TSV_FILE" 2>/dev/null

# Convert TSV to JSON
python3 -c "
import csv, json
from datetime import datetime
from pathlib import Path

tsv = Path.home() / '.zcode' / 'calendar' / 'events.tsv'
events = []
try:
    with open(tsv) as f:
        for row in csv.DictReader(f, delimiter='\t'):
            events.append(row)
except Exception:
    pass

out = {
    'last_sync': datetime.now().isoformat(),
    'timezone': 'Asia/Shanghai',
    'events': events
}
print(json.dumps(out, indent=2, ensure_ascii=False))
" > "$OUTPUT_FILE"

count=$(python3 -c "import json; print(len(json.load(open('$OUTPUT_FILE'))['events']))")
echo "Synced $count events to $OUTPUT_FILE"
