#!/usr/bin/env python3
"""Generate every theme file from palettes/ and templates/.

Each template is rendered once per palette, to the same path in the repository
root, with NAME in the file name replaced by the palette's file name.

In a template, {{pink}} is a color from "colors" in the palette,
{{terminal.red}} is one from "terminal", and {{theme.label}} is a setting from
"theme". Append two hex digits for alpha where the app supports it, as in
{{pink}}40.

Usage:
    python3 scripts/build.py          write the files
    python3 scripts/build.py --check  exit 1 if any file is out of date
"""

import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
TEMPLATES = ROOT / "templates"
PALETTES = ROOT / "palettes"
HEX = re.compile(r"#[0-9A-Fa-f]{6}")
TOKEN = re.compile(r"\{\{([\w.]+)\}\}")


def load_palette(path):
    palette = json.loads(path.read_text(encoding="utf-8"))
    colors = palette["colors"]
    values = dict(colors)
    # A terminal color is either a hex value or the name of a color.
    for name, value in palette["terminal"].items():
        values[f"terminal.{name}"] = colors.get(value, value)
    for name, value in values.items():
        if not HEX.fullmatch(value):
            sys.exit(f"palettes/{path.name}: {name}: {value!r} is not a color")
    # A theme setting can also name a color. Other values are used as they are.
    for name, value in palette["theme"].items():
        values[f"theme.{name}"] = colors.get(value, value)
    values["theme.name"] = path.stem
    return values


def render(template, palette):
    text = template.read_text(encoding="utf-8")
    source = template.relative_to(ROOT).as_posix()
    if stray := HEX.search(text):
        sys.exit(f"{source}: {stray[0]} should be a palette color")
    if unknown := set(TOKEN.findall(text)) - palette.keys():
        name = palette["theme.name"]
        sys.exit(f"{source}: not in {name}.json: {', '.join(sorted(unknown))}")
    return TOKEN.sub(lambda match: palette[match[1]], text)


def main():
    check = "--check" in sys.argv[1:]
    palettes = [load_palette(p) for p in sorted(PALETTES.glob("*.json"))]
    templates = sorted(
        p for p in TEMPLATES.rglob("*") if p.is_file() and p.name != ".DS_Store"
    )
    rendered = {}
    for palette in palettes:
        for template in templates:
            name = template.name.replace("NAME", palette["theme.name"])
            path = template.relative_to(TEMPLATES).with_name(name)
            if path in rendered:
                sys.exit(f"templates/{path}: file name must contain NAME")
            rendered[path] = render(template, palette)

    stale = []
    for name, content in rendered.items():
        path = ROOT / name
        if path.exists() and path.read_text(encoding="utf-8") == content:
            continue
        stale.append(name.as_posix())
        if not check:
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(content, encoding="utf-8")
            print(f"wrote {name.as_posix()}")

    if check and stale:
        print("out of date: " + ", ".join(stale), file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
