# Screen Capture

Take screenshots using Niri's built-in screenshot command, with area, full screen and active window modes.

## Screenshot

![Bar pill and menu](Screenshot.png)

## Features

- Capture selected area
- Capture full screen
- Capture active window
- Save path presets (Pictures, Desktop, Documents, Downloads) with custom directory picker
- Auto-copy to clipboard toggle
- Chinese / English UI
- All settings persist across sessions

## Requirements

- niri Wayland compositor (uses `niri msg action screenshot`)

## Installation

From the DMS plugin browser (Settings → Plugins → Browse), or manually:

```bash
git clone https://github.com/crowforkotlin/dms-screen-capture ~/.config/DankMaterialShell/plugins/ScreenCapture
```

Then enable it in Settings → Plugins and add the widget to your bar layout in Settings → Bar.

## License

MIT
