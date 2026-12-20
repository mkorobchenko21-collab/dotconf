#!/usr/bin/env bash
set -euo pipefail

readonly YTM_URL="https://music.youtube.com"
readonly TITLE_MAX=17
readonly ARTIST_MAX=12
readonly SEP=$'\x1f'

active_player=""

playerctl -a -F metadata \
    --format "{{playerName}}${SEP}{{status}}${SEP}{{xesam:url}}${SEP}{{xesam:artist}}${SEP}{{xesam:title}}${SEP}{{xesam:album}}" 2>/dev/null |
    while IFS="$SEP" read -r player status url artist title album; do
        if [[ "$status" != "Playing" || "$url" != "${YTM_URL}"* || -z "$artist" || -z "$title" ]]; then
            if [[ -n "$active_player" && (-z "$player" || "$player" == "$active_player") ]]; then
                active_player=""
                printf '{"text":""}\n'
            fi
            continue
        fi

        active_player="$player"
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
    done
