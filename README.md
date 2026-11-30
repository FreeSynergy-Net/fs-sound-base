# fs-sound-base

Small data repo of freedesktop-style sound themes (Sound Theme Specification) for FreeSynergy. One folder per set; sets stack through `Inherits=`.

- Sets: `fs-minimal` (base, 19 sounds, uisfx pack `minimal`), `fs-arcade` (overlay, `Inherits=fs-minimal`, 3 sounds from pack `arcade` + 1 `.disabled`).
- `fs-minimal` has no `Inherits=`: the spec says implementations add `freedesktop` automatically (and it need not be installed).
- Names: freedesktop names where one exists, otherwise `x-freesynergy-<event>` (lookup truncates at the last `-`, so `x-freesynergy-done-saved` falls back to `x-freesynergy-done`).
- `fs-arcade/stereo/expander-toggle-off.disabled` (0 bytes) switches off the inherited collapse sound.

## Source and license
- Audio: uisfx, https://github.com/romainsimon/uisfx (head `9950fe66f993a6660dab9c2651dcbcd899ffd83b`), packages `minimal` and `arcade`; CC0-1.0 (attribution appreciated, we give it). See `LICENSE-AUDIO`.
- Sounds: CC0-1.0, see `LICENSE-AUDIO` (applies to all `fs-*/stereo/*.oga`).
- `tools/` (scripts, `map.tsv`): MIT OR Apache-2.0 like fs-components, see `LICENSE-MIT` and `LICENSE-APACHE`.
- Assembled and converted with AI assistance (Claude); files converted from Opus to Vorbis, unchanged otherwise (no gain change; mono/stereo kept).
- Reproduce: `tools/convert.sh <uisfx>/packages/uisfx/sounds` (ffmpeg with libvorbis, `-q:a 4`; table in `tools/map.tsv`).

## Files
| Set | File | uisfx source | uisfx cue |
|---|---|---|---|
| fs-minimal | stereo/window-new.oga | minimal/open.ogg | open |
| fs-minimal | stereo/window-close.oga | minimal/close.ogg | close |
| fs-minimal | stereo/item-selected.oga | minimal/select.ogg | select |
| fs-minimal | stereo/button-toggle-on.oga | minimal/toggle-on.ogg | toggle-on |
| fs-minimal | stereo/button-toggle-off.oga | minimal/toggle-off.ogg | toggle-off |
| fs-minimal | stereo/expander-toggle-on.oga | minimal/expand.ogg | expand |
| fs-minimal | stereo/expander-toggle-off.oga | minimal/collapse.ogg | collapse |
| fs-minimal | stereo/drag-accept.oga | minimal/drop.ogg | drop |
| fs-minimal | stereo/drag-fail.oga | minimal/invalid-drop.ogg | invalid-drop |
| fs-minimal | stereo/window-attention-active.oga | minimal/notification.ogg | notification |
| fs-minimal | stereo/dialog-warning.oga | minimal/warning.ogg | warning |
| fs-minimal | stereo/dialog-information.oga | minimal/info.ogg | info |
| fs-minimal | stereo/dialog-error.oga | minimal/error.ogg | error |
| fs-minimal | stereo/message-new-instant.oga | minimal/receive.ogg | receive |
| fs-minimal | stereo/message-sent-instant.oga | minimal/send.ogg | send |
| fs-minimal | stereo/x-freesynergy-done.oga | minimal/success.ogg | success |
| fs-minimal | stereo/x-freesynergy-done-saved.oga | minimal/checkpoint.ogg | checkpoint |
| fs-minimal | stereo/x-freesynergy-error-blocked.oga | minimal/blocked.ogg | blocked |
| fs-minimal | stereo/x-freesynergy-move.oga | minimal/reorder.ogg | reorder |
| fs-arcade | stereo/dialog-error.oga | arcade/error.ogg | error |
| fs-arcade | stereo/message-new-instant.oga | arcade/receive.ogg | receive |
| fs-arcade | stereo/item-selected.oga | arcade/select.ogg | select |
| fs-arcade | stereo/expander-toggle-off.disabled | (none) | disables inherited sound |

## Known limits
- Loudness is not normalised between sounds (no gain change); needs a step before a real set.
- `tools/check.sh` (11 lines) is throwaway; the check will become a Rust tool (card), not extended in shell.
