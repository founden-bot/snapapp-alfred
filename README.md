# SnapApp for Alfred

An [Alfred](https://www.alfredapp.com/) workflow for [SnapApp](https://snapapp.im/?utm_source=github&utm_medium=readme&utm_campaign=alfred), the snipping tool for Mac: snip part of the screen and mark it up with arrows, shapes, text and highlights, then copy it.

## Download

[SnapApp.alfredworkflow](https://github.com/founden-bot/snapapp-alfred/releases/latest/download/SnapApp.alfredworkflow): double-click it to add it to Alfred (Alfred 5 with the Powerpack).

## What it does

| Keyword | Action |
| --- | --- |
| `snip` | Capture Area: SnapApp freezes the screen, you drag over an area, and it opens in SnapApp's editor. |
| `snaplatest` | Annotate Latest Screenshot: opens the newest screenshot from your macOS screenshot folder. |
| `snapclip` | Annotate Clipboard Image: opens the image you copied. |

File Action **Open in SnapApp**: select images in Alfred's file navigation and open them in SnapApp.

## Requirements

SnapApp, free on the [Mac App Store](https://apps.apple.com/app/id6817683799?mt=12&pt=129133584&ct=github-alfred). The direct download from snapapp.im and the Setapp edition work too. Capturing and annotating are free; SnapApp Pro adds blur, redaction, numbered steps and copying text out of images.

## Privacy

The workflow is a handful of short shell scripts you can read in [`workflow/`](workflow). It finds SnapApp with Spotlight, opens SnapApp's `snapapp://capture` address or the chosen image with SnapApp, and does nothing else: no network access, no telemetry, no auto-updater, no compiled binaries.

## License

MIT, see [LICENSE](LICENSE). SnapApp itself is a separate app with its own terms.
