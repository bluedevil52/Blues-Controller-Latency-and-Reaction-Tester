# Blue's Controller Latency and Reaction Tester

Reaction Lab is a standalone Windows app for comparing reaction times across controllers, keyboards and mice. Benchmarks run offline and results stay on the PC.

## Download for Windows

1. Download the Windows x64 ZIP from the [latest GitHub release](https://github.com/bluedevil52/Blues-Controller-Latency-and-Reaction-Tester/releases/latest).
2. Extract the ZIP.
3. Open **BluesControllerLatencyAndReactionTester.exe**.

## Run a benchmark

Name the benchmark, choose 1–200 scored trials and pick an input device. The input indicator confirms that your device responds. Start the benchmark, wait for green and press any supported button or key. Early presses and timeouts repeat the trial.

Each completed run appears in the local leaderboard. Select a row for the average, median, fastest trial, variation and individual times. Use the trash icon to move a result out of the leaderboard and **Undo trash** to restore it.

Scores include your reaction time and delays from input, software and the display. Use the same display and settings when comparing devices. See the [user guide](START%20HERE.md) for timing and device support.

## Local files

The results folder is `%LOCALAPPDATA%\LatencyTester\results`. Open it from the leaderboard. Preferences live in `settings.cfg` next to the results folder. New results keep the benchmark name you enter, timing and comparison settings, and device model information.

On the first launch after upgrading from the original build, the app copies any older results and trashed results into the LocalAppData folder. The original files stay available.

## Build from source

Open `project.godot` in the standard Godot 4.7.2 editor and press **F5**. See the [Godot 4.7.2 download](https://godotengine.org/download/archive/4.7.2-stable/) and the [code guide](CODE_GUIDE.md).

With the matching Windows export templates installed, run the PowerShell script below using the path to your Godot executable. Each build goes into a new folder under `release`.

```powershell
.\scripts\build-windows.ps1 -GodotPath 'C:\path\to\Godot_v4.7.2-stable_win64.exe'
```

## Development checks

Run these commands from the project folder with Godot on your PATH, or substitute the full executable path.

```text
godot --headless --path . --script res://tests/test_runner.gd
godot --headless --path . --script res://tests/storage_qa.gd
godot --path . --script res://tests/ui_interaction_qa.gd
godot --path . --script res://tests/input_indicator_qa.gd
godot --path . --script res://tests/capture_preview.gd
```

The tests use simulated inputs and write fixtures in ignored folders under `tests`. The UI interaction test opens a window and moves the pointer.

## Credits

Built with Godot. See [third-party notices](THIRD_PARTY_NOTICES.txt) for the engine and its dependencies. The age reference is documented in the [user guide](START%20HERE.md).
