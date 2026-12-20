# Files

> **SlateOS is a fork of [Raye Linux](https://github.com/Raye-Linux) 2.0.** This repository comes from [Raye-Linux/files](https://github.com/Raye-Linux/files), renamed and restyled for SlateOS (grey accent, SlateOS logo). Raye Linux's copyright notices and licences are kept as they were; SlateOS's own changes are under the same licences.

The file explorer of SlateOS, package `slate-files`. It is a fork of
KDE's Dolphin: the views, selection, file jobs, panels and plugins stay
Dolphin's, and Slate redraws what is around them: the title row and tabs,
the address row, the command bar, the navigation pane, the status bar and
the menus.

- `src/slate/` everything Slate adds
- `tests/slate/` its tests
- `slate-changes/` one file per change to Dolphin's own files, with the
  reason. Read these before moving to a newer Dolphin.
- `UPSTREAM` which Dolphin release this is based on

## Build

    cmake -S . -B build -G Ninja
    cmake --build build

## Test

    ctest --test-dir build -L slate --output-on-failure

To build the package: `dpkg-buildpackage -b -us -uc`.

## License

GPL-2.0-or-later like Dolphin (`COPYING`); other licenses used by some
files are in `LICENSES/`.

## Links

- Website: https://slateinside.com
- Discord: https://www.slateinside.com/discord (questions, bug reports, news)
