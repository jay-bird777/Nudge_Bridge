#!/bin/bash
NAME="$1"
TITLE="$2"
BODY="$3"
BTN1="$4"
ACT1="$5"
BTN2="$6"

OUT="$HOME/${NAME}.json"

cat <<JSON > "$OUT"
{
  "preset": "preset2",
  "title": "$TITLE",
  "message": "$BODY",
  "button1text": "$BTN1",
  "button1action": "$ACT1",
  "button2text": "$BTN2"
}
JSON

echo "Generated $OUT"
