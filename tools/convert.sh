#!/bin/sh
# Usage: tools/convert.sh <uisfx>/packages/uisfx/sounds   (run from repo root; needs ffmpeg with libvorbis)
S=$1
while IFS='	' read -r set cue name; do
  pack=${set#fs-}
  ffmpeg -v error -y -i "$S/$pack/$cue.ogg" -c:a libvorbis -q:a 4 "$set/stereo/$name.oga"
done < tools/map.tsv
: > fs-arcade/stereo/expander-toggle-off.disabled   # arcade switches off the inherited collapse sound
