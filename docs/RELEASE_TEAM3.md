# QOwnNotes Team 24.12.7+team3

Ubuntu 20.04 amd64 course-project delivery based on QOwnNotes 24.12.7.

- Includes character, word and line statistics, reading-time settings, Meeting/To-do/Journal templates and the English team interface.
- Fixes template names incorrectly receiving a timestamp when the root folder contains the same name as a note being created in a subfolder.
- Preserves upstream attribution and third-party license files.

## Validation

- Build/rebuild on Ubuntu 20.04.4 with Qt 5.12.8 and GCC 9.4.
- Guided and direct GUI acceptance on the Ubuntu VM, including counts, settings persistence, template duplicates, edited-note persistence and the subfolder regression.
- Upgrade, removal and reinstallation on the VM. All 40 recorded files/links remained unchanged during the package lifecycle check.
- Installed launcher opens the English application with the team icon.
- Fresh Ubuntu 20.04 container without GCC/G++/qmake: dependency installation, ldd, offscreen startup with English defaults, removal and reinstallation passed. Interactive desktop checks use the VM results.

## Package

File: `qownnotes-team_24.12.7+team3_amd64.deb`  
Size: 4,434,860 bytes  
SHA256: `120f35f8bd7300052a207310da99052bc66fc98559ae057d09bd6218fe5d16f8`

```bash
sudo apt install ./qownnotes-team_24.12.7+team3_amd64.deb
```

The package conflicts with/replaces upstream `qownnotes`. Review APT's plan before installation. The window/About version remains the upstream version 24.12.7. This delivery does not claim compatibility with every Linux distribution, tray integration on every desktop or a formal typing-latency benchmark.
