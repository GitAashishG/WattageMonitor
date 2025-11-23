# Wattage Monitor ⚡️

A simple, lightweight macOS Menu Bar application that displays the current charging wattage of your laptop.

![Wattage Monitor Screenshot](screenshot.png)


## Features

- **Real-time Updates**: Instantly updates when you plug or unplug your charger using native system events.
- **Efficient**: Uses `ioreg` for low-overhead polling.
- **Customizable**:
  - **Polling Frequency**: Choose between 1s, 5s, 10s, or 30s.
  - **Launch at Login**: Automatically starts when you log in.
  - **Smart Visibility**: Option to hide the menu item when running on battery.
- **Native**: Built with Swift and AppKit.

## Download

**[Download WattageMonitor.zip](dist/WattageMonitor.zip)**

Just unzip and drag `WattageMonitor.app` to your Applications folder.

## Installation (Build from Source)

### Build from Source

1.  Clone the repository:
    ```bash
    git clone https://github.com/yourusername/WattageMonitor.git
    cd WattageMonitor
    ```

2.  Build and Package:
    Run the included script to compile the app and create a `.app` bundle with the icon.
    ```bash
    ./bundle_app.sh
    ```

3.  Install:
    Move the created `WattageMonitor.app` to your Applications folder.
    ```bash
    mv WattageMonitor.app /Applications/
    ```

4.  Run:
    Open `WattageMonitor` from your Applications folder.

## Usage

- **Click the menu item** (e.g., "87W") to access settings.
- **Update Frequency**: Change how often the app checks for wattage changes (in addition to event-based updates).
- **Launch at Login**: Toggle to enable/disable autostart.
- **Show Only When Charging**: Toggle to hide the indicator when unplugged.

## Requirements

- macOS 10.15 or later.

## License

MIT License. See [LICENSE](LICENSE) for details.
