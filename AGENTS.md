# Agent guide

The Double Diamond is one pedal in a range of open-hardware guitar pedals from Perspective Amplification. This repository holds the design and content for this pedal only; overall web content belongs to a separate project.

Conventions shared by all the pedal repositories are in the [hardware repository standard](https://github.com/perspective-amplification/standards/blob/main/hardware-repo-standard.md). The rules below are the essential ones and apply even if that document cannot be read.

## Layout

- `hardware/DoubleDiamond.eprj` - EasyEDA project (schematic and PCB)
- `mechanical/Legend.dxf` - enclosure legend
- `mechanical/Drilling Template DD.scad` - OpenSCAD drilling template; the STL is generated from it and not committed
- `docs/reference/` - index of third-party documents
- `assets/` - exported images (SVG, PNG)

## Rules

- Treat `*.eprj2`, `*.eprj`, `*.schematic`, `*.dxf` and `*.scad` as design sources. Do not edit them unless explicitly asked; `.eprj2` files are SQLite databases, so open them read-only.
- Do not hand-edit exported schematic SVGs; re-export them from the design source.
- Do not invent component values, measurements or behaviour. Check the design files, and say when something is unverified.
- If documentation schematics are added, compare them with the PCB project before quoting values, and record mismatches in `docs/design/README.md`.
- Do not commit third-party datasheets, manuals or service documents. Keep them ignored and list them in `docs/reference/README.md`.
- Use relative links, and keep images in `assets/`.
- Write in British English.
- The licence is CERN-OHL-S v2. Keep `LICENSE` unmodified and preserve copyright notices. Check the licence of any third-party material before adding it.
- Commit or push only when asked.
