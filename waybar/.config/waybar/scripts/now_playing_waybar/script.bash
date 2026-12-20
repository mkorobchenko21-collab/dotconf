#!/usr/bin/env bash
set -euo pipefail

readonly YTM_URL="https://music.youtube.com"
readonly TITLE_MAX=17
readonly ARTIST_MAX=12

player=$(playerctl -l 2>/dev/null | head -n 1 || true)
[ -n "$player" ] || exit 0

status=$(playerctl -p "$player" status 2>/dev/null) || exit 0
url=$(playerctl -p "$player" metadata --format '{{xesam:url}}' 2>/dev/null) || exit 0

if [[ "$status" != "Playing" || "$url" != "${YTM_URL}"* ]]; then
    exit 0
fi

artist=$(playerctl -p "$player" metadata --format '{{xesam:artist}}' 2>/dev/null) || exit 0
title=$(playerctl -p "$player" metadata --format '{{xesam:title}}' 2>/dev/null) || exit 0
album=$(playerctl -p "$player" metadata --format '{{xesam:album}}' 2>/dev/null) || true
[ -n "$artist" ] && [ -n "$title" ] || exit 0

((${#title} <= TITLE_MAX)) && title_preview=${title} || title_preview="${title:0:TITLE_MAX}..."
((${#artist} <= ARTIST_MAX)) && artist_preview=${artist} || artist_preview="${artist:0:ARTIST_MAX}..."

jq -cn \
    --arg text "  ${title_preview} - ${artist_preview}" \
    --arg artist "$artist" \
    --arg album "$album" \
    --arg title "$title" \
    '{
        text: $text,
        tooltip: (
            "<span alpha='\''72%'\''>󰠃 Artist</span> <span alpha='\''96%'\''>\($artist | @html)</span>\n" +
            "<span alpha='\''72%'\''>󰀥 Album</span> <span alpha='\''96%'\''>\($album | @html)</span>\n" +
            "<span alpha='\''72%'\''> Song</span> <span alpha='\''96%'\''>\($title | @html)</span>"
        )
    }'
