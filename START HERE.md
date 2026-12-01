# Reaction Lab

Extract the Windows x64 ZIP and open **BluesControllerLatencyAndReactionTester.exe**. The app runs offline.

## Run a benchmark

1. Enter a benchmark name, such as **USB controller**, and choose 1–200 scored trials.
2. Select a controller, keyboard or mouse. Press an input and check that the indicator lights up.
3. Select **Start benchmark**. Release all inputs, wait for green and press a button or key.
4. The leaderboard selects the saved run. Use the arrows to see other results or trial times.

Controllers accept gamepad buttons, D-pad directions and stick clicks. Analog triggers count above 50% and release at 20%. Stick movement is ignored. Keyboard mode accepts any key except Escape. Mouse mode accepts physical buttons and excludes scrolling. Keyboard and mouse devices that send the same type of events share a mode.

A press on red or a ten-second timeout repeats the trial. Escape, switching away or disconnecting the selected controller cancels an unfinished benchmark. Once the final trial is scored, the app saves the run even if you leave during feedback. If the save fails, keep the app open and select **Retry save**.

## Find and manage results

The leaderboard ranks completed runs by average reaction time. Select a result to see its average, median, fastest trial and standard deviation. The arrows show up to five results and ten trial times per page. Hover over a shortened name for its full text.

**Open results folder** opens `%LOCALAPPDATA%\LatencyTester\results`. Each completed run has its own JSON file. New results contain the benchmark name, times, device model information and comparison settings. Keyboard trials record the input type.

A row's trash icon moves its file to `results/trash`. **Undo trash** restores the last result moved in the current session. To restore an earlier one, move its JSON file back into `results`.

The app remembers your trial count, fullscreen and VSync choices in `%LOCALAPPDATA%\LatencyTester\settings.cfg`. On first launch after the original version, results under `%APPDATA%\Godot\app_userdata\Latency Tester\results` are copied into the current folder. The original files stay available.

## Compare reaction times

A reaction score includes human response and delays from input, software and display. The timer runs from the beginning of the green frame's draw to the input event using Godot's monotonic clock. Physical display onset and controller latency require separate measurement.

For comparisons, use the same monitor, refresh rate, button and VSync setting. Alternate devices and use similar trial counts. Variation (SD) describes how far trial times typically spread from the average. The JSON includes frame interval statistics during the benchmark for context.

Godot uses SDL gamepad input on Windows. Supported devices include XInput controllers, and some USB devices use keyboard or mouse mode. Available vendor and product IDs appear below the controller selector. [Godot controller documentation](https://docs.godotengine.org/en/stable/tutorials/inputs/controllers_gamepads_joysticks.html)

## Visual reaction averages by age

The reference panel shows published group averages from a visual keyboard task with a different test setup. The study reported 243.1 ms for ages 18–25, 283.9 ms for ages 45–60 and 296.1 ms for ages 61–80, with 50 participants per group. [Deary, Liewald and Nissan (2011), Table 1](https://doi.org/10.3758/s13428-010-0024-1)

## Credits

Reaction Lab uses Godot Engine. See `THIRD_PARTY_NOTICES.txt` in the download for license and dependency notices.
