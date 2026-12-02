# Piccolo

<p align="center">
  <img src="https://raw.githubusercontent.com/Azakidev/Piccolo/refs/heads/main/dist/ss/logo.png" />
</p>

Piccolo is a color picker built with GTK4 and Libadwaita using the components
from my other project, [Brush](https://github.com/Azakidev/Brush).

I made this in one day, 12/05/2026, because I got annoyed at gcolor3.
That said gcolor3 was a very big inspiration for the color wheel found in Brush
and in this project.

<p align="center">
  <img src="https://raw.githubusercontent.com/Azakidev/Piccolo/refs/heads/main/dist/ss/1.png" />
</p>

## Features
- You can pick colors(!!!)
- You can select a color
- You can copy colors as any CSS color function or a hex code
- Very neat UI

## CLI Options
- `-p`, `--pick`: Pick a color upon launch.
- `-x`, `--hex <HEX>`: Set a hex color upon launch (with or without a leading `#`, e.g. `piccolo --hex "#ff00aa"` or `piccolo --hex ff00aa`).

## Credits
Originally created by **FatDawlf** ([Azakidev/Piccolo](https://github.com/Azakidev/Piccolo), [fatdawlf.art](https://fatdawlf.art)). This fork just adds the `--hex` flag.
