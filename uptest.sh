#!/bin/bash

SITIOS="${1:-sites.txt}"
[ -f .env ] && source .env
BOT_TOKEN="${BOT_TOKEN:?Variable BOT_TOKEN no definida}"
CHAT_ID="${CHAT_ID:?Variable CHAT_ID no definida}"

[ ! -f "$SITIOS" ] && echo "Error: No se encuentra $SITIOS" && exit 1

TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")
HUBO_ERROR=0

while IFS= read -r URL || [ -n "$URL" ]; do
    [[ -z "$URL" || "$URL" =~ ^# ]] && continue

    STATUS=$(curl -s -o /dev/null -w "%{http_code}" --connect-timeout 15 --max-time 30 -L "$URL")

    if [[ "$STATUS" != "200" ]]; then
        HUBO_ERROR=1
        [ "$STATUS" = "000" ] && MOTIVO="timeout o no responde" || MOTIVO="código $STATUS"
        MESSAGE="⚠️  Atención: $URL - $MOTIVO"
        echo "$MESSAGE"
        curl -s -o /dev/null \
            --data-urlencode "chat_id=${CHAT_ID}" \
            --data-urlencode "text=${MESSAGE}" \
            --data-urlencode "parse_mode=HTML" \
            "https://api.telegram.org/bot${BOT_TOKEN}/sendMessage"
    else
        echo "[$TIMESTAMP] ✅ Todo bien: $URL respondió $STATUS"
    fi
done < "$SITIOS"

exit $HUBO_ERROR
