# mini-screen-recorder

Minimal macOS menu bar screen recorder. Records screen region and exports to MP4, WebP, and GIF.

## Requirements

- macOS
- [SwiftBar](https://github.com/swiftbar/SwiftBar)
- ffmpeg

## Install

```bash
curl -fsSL https://raw.githubusercontent.com/hanxiao/mini-screen-recorder/main/install.sh | bash
```

Or manually:

```bash
brew install --cask swiftbar
brew install ffmpeg
curl -o ~/Library/Application\ Support/SwiftBar/Plugins/screen-recorder.1d.sh \
  https://raw.githubusercontent.com/hanxiao/mini-screen-recorder/main/screen-recorder.1d.sh
chmod +x ~/Library/Application\ Support/SwiftBar/Plugins/screen-recorder.1d.sh
open -a SwiftBar
```

## Usage

1. Click 🎬 in menu bar
2. Select "Record Screen Region"
3. Choose region, click Record
4. Click Stop when done
5. Files saved to `~/Desktop/MMDDYY-HHMMSS.{mp4,webp,gif}`

## License

MIT
