#!/usr/bin/env python3
"""Generate every theme file from palette.json and templates/.

Each file in templates/ is written to the same path in the repository root.
In a template, {{pink}} is a color from "colors" in the palette, and
{{terminal.red}} is one from "terminal". Append two hex digits for alpha where
the app supports it, as in {{pink}}40.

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
HEX = re.compile(r"#[0-9A-Fa-f]{6}")
TOKEN = re.compile(r"\{\{([\w.]+)\}\}")


def load_palette():
    palette = json.loads((ROOT / "palette.json").read_text(encoding="utf-8"))
    values = dict(palette["colors"])
    for name, value in palette["terminal"].items():
        # A terminal color is either a hex value or the name of a color.
        values[f"terminal.{name}"] = palette["colors"].get(value, value)
    for name, value in values.items():
        if not HEX.fullmatch(value):
            sys.exit(f"palette.json: {name}: {value!r} is not a color")
    return values


def render(path, palette):
    template = path.read_text(encoding="utf-8")
    source = path.relative_to(ROOT).as_posix()
    if stray := HEX.search(template):
        sys.exit(f"{source}: {stray[0]} should be a palette color")
    if unknown := set(TOKEN.findall(template)) - palette.keys():
        sys.exit(f"{source}: not in palette.json: {', '.join(sorted(unknown))}")
    return TOKEN.sub(lambda match: palette[match[1]], template)


def main():
    check = "--check" in sys.argv[1:]
    palette = load_palette()
    templates = sorted(
        p for p in TEMPLATES.rglob("*") if p.is_file() and p.name != ".DS_Store"
    )
    rendered = {p.relative_to(TEMPLATES): render(p, palette) for p in templates}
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
