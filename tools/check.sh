#!/bin/sh
# Checks index.theme directories, names, vorbis validity. Run from repo root.
rc=0
for t in fs-*/; do t=${t%/}
  for d in $(sed -n 's/^Directories=//p' $t/index.theme | tr ',' ' '); do [ -d $t/$d ] || { echo "no dir $t/$d"; rc=1; }; done
  for f in $t/stereo/*; do b=${f##*/}
    echo "$b" | grep -Eq '^[a-z0-9_.-]+$' || { echo "bad name $b"; rc=1; }
    case $b in *.oga) ffprobe -v error -select_streams a -show_entries stream=codec_name -of csv=p=0 $f | grep -qx vorbis || { echo "not vorbis $f"; rc=1; } ;;
      *.disabled) [ -s $f ] && { echo "disabled not empty $f"; rc=1; } ;; *) echo "unexpected $f"; rc=1 ;; esac
  done
done; du -sb --exclude=.git .; echo "rc=$rc"; exit $rc
