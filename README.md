# TERRA-NULL // ARCHIVE TERMINAL

A small Windows PowerShell puzzle-terminal simulation for the TERRA-NULL project.

## Run locally

1. Download `terminal.ps1` and `RUN_TERRA_NULL.cmd` into the same folder.
2. Double-click `RUN_TERRA_NULL.cmd`.
3. Keys: `D` = submit the recovered archive command, `H` = reveal the next hint, `R` = refresh, `Q` = quit.

## Countdown

On first launch the program creates:

`%LOCALAPPDATA%\TERRA-NULL\NEXT_TRANSMISSION.txt`

The initial value is a 24-hour demonstration countdown. Edit that text file to set an agreed release time in local computer time:

`YYYY-MM-DD HH:MM:SS`

## Puzzle note

The displayed sequence is a fictional archive token, not a Windows command. The recovered in-game command is `OPENRECORD003`. The program only checks the submitted answer; it does not execute it.

## Safety and transparency

- No network connection is made by this script.
- It does not execute operating-system commands from the puzzle answer.
- It only creates/reads the countdown text file under the current Windows user's LocalAppData folder.
- Review `terminal.ps1` before running it.

## One-command remote launch

After these files are uploaded to the `main` branch of the public GitHub repository, the organizer can provide a PowerShell command that fetches `terminal.ps1` into memory. Players should be encouraged to inspect the raw source before running it.
