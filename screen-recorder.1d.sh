#!/bin/bash

# SwiftBar Screen Region Recorder
# Click to record, auto-converts to GIF/MP4/WebP

SELF="$(realpath "$0")"
OUTPUT_DIR="$HOME/Desktop"

notify() {
    osascript -e "display notification \"$1\" with title \"Screen Recorder\""
}

# If called with "record" argument, do the actual recording
if [ "$1" = "record" ]; then
    OUTPUT_NAME="$(date +%m%d%y-%H%M%S)"
    SCREENSHOT_DIR="$HOME/Desktop"

    MARKER="/tmp/.record_marker_$$"
    touch "$MARKER"
    sleep 1

    open -a "Screenshot"

    # Wait for recording to complete
    while true; do
        sleep 2
        NEW_FILE=$(find "$SCREENSHOT_DIR" -maxdepth 1 -name "*.mov" -newer "$MARKER" -type f 2>/dev/null | head -1)

        if [ -n "$NEW_FILE" ] && [ -f "$NEW_FILE" ]; then
            SIZE1=$(stat -f%z "$NEW_FILE" 2>/dev/null || echo 0)
            sleep 1
            SIZE2=$(stat -f%z "$NEW_FILE" 2>/dev/null || echo 0)

            if [ "$SIZE1" = "$SIZE2" ] && [ "$SIZE1" -gt 0 ]; then
                break
            fi
        fi
    done

    rm -f "$MARKER"

    notify "Converting to MP4, WebP, GIF..."

    TEMP_INPUT="/tmp/recording_input_$$.mov"
    cp "$NEW_FILE" "$TEMP_INPUT"

    WIDTH=$(ffprobe -v error -select_streams v:0 -show_entries stream=width -of csv=p=0 "$TEMP_INPUT" 2>/dev/null)
    GIF_WIDTH=$((WIDTH > 800 ? 800 : WIDTH))

    ffmpeg -y -i "$TEMP_INPUT" -c:v libx264 -preset medium -crf 23 -c:a aac -b:a 128k -movflags +faststart "${OUTPUT_DIR}/${OUTPUT_NAME}.mp4" 2>/dev/null
    ffmpeg -y -i "$TEMP_INPUT" -vcodec libwebp -lossless 0 -q:v 75 -loop 0 -an -vf "scale=${GIF_WIDTH}:-1" "${OUTPUT_DIR}/${OUTPUT_NAME}.webp" 2>/dev/null

    PALETTE="/tmp/palette_$$.png"
    ffmpeg -y -i "$TEMP_INPUT" -vf "fps=15,scale=${GIF_WIDTH}:-1:flags=lanczos,palettegen=stats_mode=diff" "$PALETTE" 2>/dev/null
    ffmpeg -y -i "$TEMP_INPUT" -i "$PALETTE" -lavfi "fps=15,scale=${GIF_WIDTH}:-1:flags=lanczos[x];[x][1:v]paletteuse=dither=bayer:bayer_scale=5:diff_mode=rectangle" "${OUTPUT_DIR}/${OUTPUT_NAME}.gif" 2>/dev/null

    rm -f "$TEMP_INPUT" "$PALETTE" "$NEW_FILE"

    # Reveal files in Finder and notify
    open -R "${OUTPUT_DIR}/${OUTPUT_NAME}.gif"
    osascript -e "display notification \"Saved ${OUTPUT_NAME}.mp4, .webp, .gif\" with title \"Screen Recorder\" sound name \"Glass\""
    exit 0
fi

# SwiftBar menu output
echo "🎬"
echo "---"
echo "Record Screen Region | bash='$SELF' param1=record terminal=false"
echo "---"
echo "Output: ~/Desktop | disabled=true"
echo "Open Output Folder | bash=open param1='$OUTPUT_DIR' terminal=false"
