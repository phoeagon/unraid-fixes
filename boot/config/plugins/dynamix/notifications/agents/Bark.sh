#!/bin/bash
############
PUSHURL="https://api.day.app/ZDGhN3TFojxgqsBSa2ktem/"
GROUP="Unraid"
SOUND="none"
TITLE="$EVENT\n$SUBJECT\n$TIMESTAMP"
MESSAGE="$EVENT\n$SUBJECT\n$TIMESTAMP\n$DESCRIPTION\n$IMPORTANCE\n$CONTENT\n$LINK"

############
# Markdown newline style for message content
TITLE=$(echo -e "$TITLE")
MESSAGE=$(echo -e "$MESSAGE")
[[ -n "${GROUP}" && "${GROUP}" == "none" ]] && GROUP=""
[[ -n "${SOUND}" && "${SOUND}" == "none" ]] && SOUND=""
#curl -X "POST" "$PUSHURL" \
#-H 'Content-Type: application/json; charset=utf-8' \
#-d "{\"body\": \"$MESSAGE\", \"title\": \"$TITLE\", \"sound\": \"$SOUND\", \"group\": \"$GROUP\"}" 2>&1
payload=$(jq -n \
  --arg body "$MESSAGE" \
  --arg title "$TITLE" \
  --arg sound "$SOUND" \
  --arg group "$GROUP" \
  '{body:$body, title:$title, sound:$sound, group:$group}')

curl -s -X POST "$PUSHURL" \
  -H 'Content-Type: application/json; charset=utf-8' \
  -d "$payload" 2>&1
