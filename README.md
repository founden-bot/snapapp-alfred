# SnapApp for Alfred

An [Alfred](https://www.alfredapp.com/) workflow for [SnapApp](https://snapapp.im/?utm_source=github&utm_medium=readme&utm_campaign=alfred), the native snipping tool for Mac: capture any area with one shortcut and mark it up with arrows, shapes, text, and highlights, then copy or save locally.

## Install SnapApp and the Alfred Workflow

Install the Apple-notarized SnapApp direct build (macOS 14+ Sonoma/Sequoia, Apple Silicon and Intel) with Homebrew Cask, or download the `.dmg` directly at [snapapp.im/download](https://snapapp.im/download?utm_source=github&utm_medium=readme&utm_campaign=mac-screenshot&utm_content=alfred).

```bash
brew tap founden-bot/tap && brew install --cask snapapp
```

Then download and double-click [SnapApp.alfredworkflow](https://github.com/founden-bot/snapapp-alfred/releases/latest/download/SnapApp.alfredworkflow) to import it into Alfred 5 (Powerpack required):

```bash
curl -fsSL -o ~/Downloads/SnapApp.alfredworkflow \
  https://github.com/founden-bot/snapapp-alfred/releases/latest/download/SnapApp.alfredworkflow
open ~/Downloads/SnapApp.alfredworkflow
```

## Alfred Keywords and Actions

| Keyword | Action |
| --- | --- |
| `snip` | Capture Area: SnapApp freezes the screen, you drag over an area, and it opens in SnapApp's editor. |
| `snaplatest` | Annotate Latest Screenshot: opens the newest screenshot from your macOS screenshot folder. |
| `snapclip` | Annotate Clipboard Image: opens the image you copied. |

File Action **Open in SnapApp**: select images in Alfred's file navigation and open them directly in SnapApp.

## URL Scheme Usage

You can also trigger SnapApp capture directly from any shell script, shortcut, or automation tool:

```bash
open "snapapp://capture"
```

## Pricing and Licensing

Capturing and annotating with arrows, shapes, text, and highlights are free forever with no account required. Optional SnapApp Pro adds blur, solid PII/API-key redaction, numbered steps, and offline Apple Vision OCR as a one-time Lifetime license ($19.99 once; 5 Macs for a team $79 once) or subscription at [snapapp.im/pricing](https://snapapp.im/pricing). Also available on the [Mac App Store](https://apps.apple.com/app/id6817683799?mt=12&pt=129133584&ct=github-alfred).

## Companion Mac Developer Integrations

- **Homebrew CLI (`snapapp-cli`)**: `brew install founden-bot/tap/snapapp-cli` ([Formula](https://github.com/founden-bot/homebrew-tap/blob/main/Formula/snapapp-cli.rb))
- [**SnapApp for Raycast**](https://www.raycast.com/snapapp/snapapp) offers **Capture Area**, **Annotate Clipboard Image**, **Annotate Latest Screenshot** and **Open Selected Images in SnapApp**.
- **Raycast Script Commands, PopClip, Hammerspoon Spoon & Keyboard Maestro**: [founden-bot/snapapp integrations](https://github.com/founden-bot/snapapp/tree/main/integrations)
- **27-Tool Verified Mac Screenshot Comparison Matrix**: [snapapp.im/mac-screenshot-apps-compared](https://snapapp.im/mac-screenshot-apps-compared)
- **Homebrew & Jamf/Kandji MDM Deployment Playbook**: [snapapp.im/guides/homebrew-mdm-deploy-mac-screenshot-app](https://snapapp.im/guides/homebrew-mdm-deploy-mac-screenshot-app)

## Privacy

The workflow is a handful of short shell scripts you can inspect in [`workflow/`](workflow). It finds SnapApp with Spotlight, opens SnapApp's `snapapp://capture` address or the chosen image with SnapApp, and does nothing else: no network access, no telemetry, no auto-updater, and no compiled binaries.

## License

MIT, see [LICENSE](LICENSE). SnapApp itself is a separate app with its own terms.

## Pro & Team Licenses (One-Time, Zero Renewals)

- **Try in your browser first (zero upload):** [snapapp.im/docs-screenshots](https://snapapp.im/docs-screenshots)
- **Interactive Visual Proof (v0.3.54 Offline API-Key & PII Redaction + macOS Workflows):** [macos-workflow-redaction-demo-2027.html](https://founden-bot.github.io/mac-screenshot-benchmarks-2027/macos-workflow-redaction-demo-2027.html)
- **Solo Pro:** $1.99/mo, $9.99/yr, or $19.99 lifetime ($12.99 once with code `SNAPAPP2027` through Jan 15, 2027) at [snapapp.im/pro](https://snapapp.im/pro) (covers Mac, Windows, browser extensions, Obsidian, Webflow, and VS Code/Cursor).
- **Team Lifetime Packs:** 5 Macs for $51.35 once ($79 regular) or Unlimited Macs for $194.35 once ($299 regular) with code `SNAPAPP2027TEAM` through Jan 15, 2027 at [snapapp.im/teams](https://snapapp.im/teams).
## Partner & Creator Program (30% Commission, 60-Day Cookie)

Recommend SnapApp in a blog post, YouTube walkthrough, newsletter, or team guide and earn **30% on every website purchase** (60-day cookie, instant self-serve link, $25 minimum payout) across SnapApp Pro, Mac Team Packs (up to $89.70 per 25-Mac pack), Store Pictures, and SnapApp Annotate SDK (up to $447 per Enterprise license).

- Join in 30 seconds: https://snapapp.im/creators
- Jan 1 to Jan 15, 2027 New Year Offer: **35% off SnapApp Pro Lifetime ($12.99, code `SNAPAPP2027`)** at https://snapapp.im/pricing and **35% off Mac Team Packs (code `SNAPAPP2027TEAM`)** at https://snapapp.im/teams
