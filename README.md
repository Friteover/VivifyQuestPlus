# Vivify Quest

[![Status](https://img.shields.io/badge/status-work_in_progress-orange)](https://github.com)
[![Target Version](https://img.shields.io/badge/Beat%20Saber-1.40.8_7379-blue)](https://github.com)

A Quest port of the `Vivify` mod for Beat Saber. This repository contains the Quest build of Vivify with support for custom JSON event-driven effects, asset loading, secondary cameras, material animations, and post-processing overlays.

## 🚀 Features

- Quest-targeted Beat Saber mod
- Custom JSON event handling for Vivify events
- Asset bundle loading from map folders
- Material and animator property animation support
- Secondary camera and render texture handling
- Global shader property control and blit effects

## 🎯 Target Version

- Beat Saber: `1.40.8_7379`

## ⚠️ Status

- Prototype / experimental
- Known crash risk remains
- Known issue: restarting from the pause menu may crash the game

## 🧰 Prerequisites

- `qpm` installed and configured
- Android NDK installed and `ANDROID_NDK_HOME` or `CMAKE_ANDROID_NDK` set
- Quest-compatible build environment
- Beat Saber SDK / Unity SDK matching the target game version

## 🛠️ Build Instructions

Run the following commands from the project root:

```powershell
qpm restore
qpm s build
qpm s qmod
```

## 📁 Repository Layout

- `CMakeLists.txt` – build configuration
- `src/` – main source code
- `include/` – shared headers and definitions
- `mod.template.json` – template used to generate `mod.json`

## ✅ What’s Improved in This Port

- Improved asset loading logic for Quest maps
- Enhanced event parsing and runtime handling
- Quest-specific rendering and camera flow

## 🔧 Recommended Improvements

- More robust JSON parsing and validation
- Better missing asset detection and fallback handling
- Cleaner error handling for runtime failures
- Additional logging and debug output for unsupported events

## 🤝 Contributing

Contributions are welcome. If you want to help:

1. Fork the repository
2. Create a feature branch
3. Submit a pull request with a clear description

Please include test cases for any stability fixes or new features.

## 📌 Notes

- This is a Quest port and may not expose all PC mod functionality.
- Use this repository for development and testing only.

## 📬 Feedback

If you find crashes or unsupported event behavior, please report them with reproduction steps.

