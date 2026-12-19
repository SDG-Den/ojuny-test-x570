#!/usr/bin/env python3
"""Reject settings controls that lose their unit or package search.

Numeric controls must name what they count either through `unit` or through a
unit or count word in the label. A packages control must stay a literal list,
not a `++` expression, because the GUI falls back to raw when it cannot scan the
list.
"""

import argparse
import pathlib
import re
import sys

OPTION_RE = re.compile(r"@option\b(.*?)(?:\*/|$)", re.S)
WIDGET_RE = re.compile(r'widget\s*=\s*"([^"]+)"')
UNIT_RE = re.compile(r"\bunit\s*=\s*\"", re.S)
LABEL_RE = re.compile(r'label\s*=\s*"([^"]*)"')
PACKAGES_EXPR_RE = re.compile(r"=\s*[^;]*\+\+[\s\S]*?;")

UNIT_WORDS = (
    "amount",
    "attempt",
    "byte",
    "column",
    "count",
    "day",
    "delay",
    "entry",
    "factor",
    "generation",
    "height",
    "hour",
    "index",
    "interval",
    "key",
    "minute",
    "number",
    "opacity",
    "percent",
    "port",
    "proportion",
    "ratio",
    "scale",
    "second",
    "size",
    "speed",
    "tag",
    "threshold",
    "timeout",
    "window",
    "width",
    " ms",
    " px",
    " s",
    " %",
)


def option_blocks(text):
    for match in OPTION_RE.finditer(text):
        start = match.start()
        line = text.count("\n", 0, start) + 1
        yield line, match.group(1)


def assignment_after(text, offset):
    rest = text[offset:]
    match = re.search(r"^\s*[^\n]*=", rest, re.M)
    if not match:
        return ""
    start = offset + match.start()
    end = text.find(";", start)
    if end < 0:
        return text[start:]
    return text[start : end + 1]


WRAPPER_RE = re.compile(r"(lib\.mkMerge|lib\.optionalAttrs|\bmap\s|\bforEach\s)")
VALUE_WRAPPER_RE = re.compile(
    r"^[^=\n]+=\s*(lib\.mk(?:Default|Force|Override|If)\b|config\.|osConfig\.|inputs\.)"
)
DESCRIPTION_PAGES = {"09-osd.nix", "10-sounds.nix"}


def annotated_assignment(lines, index):
    cursor = index + 1
    while cursor < len(lines):
        stripped = lines[cursor].strip()
        if not stripped or stripped.startswith(("#", "/*", "*")):
            cursor += 1
            continue
        break
    chunk = []
    while cursor < len(lines):
        chunk.append(lines[cursor])
        cursor += 1
        if ";" in chunk[-1]:
            break
    return "\n".join(chunk)


def check(root):
    root = pathlib.Path(root)
    errors = []
    for path in sorted((root / "modules").rglob("*.nix")):
        text = path.read_text()
        lines = text.splitlines()
        for index, line in enumerate(lines):
            if re.search(r"(#|/\*)\s*@option\b", line):
                context = "\n".join(lines[max(0, index - 3) : index])
                if WRAPPER_RE.search(context):
                    errors.append(
                        "{}:{}: annotated option is inside a list or function-call wrapper; move it to a plain set".format(
                            path, index + 1
                        )
                    )
                assignment = annotated_assignment(lines, index)
                if VALUE_WRAPPER_RE.search(assignment):
                    errors.append(
                        "{}:{}: annotated option value starts with a wrapper or expression; keep a bare attr".format(
                            path, index + 1
                        )
                    )
        for line, body in option_blocks(text):
            widget = WIDGET_RE.search(body)
            if widget is None:
                continue
            kind = widget.group(1)
            label_match = LABEL_RE.search(body)
            label = label_match.group(1).lower() if label_match else ""
            if kind in {"spin", "slider"} and not UNIT_RE.search(body):
                if not any(word in label for word in UNIT_WORDS):
                    errors.append(
                        "{}:{}: {} control has no unit and its label does not name a unit or count: {}".format(
                            path, line, kind, label or "<no label>"
                        )
                    )
            if kind == "packages":
                offset = text.find(body) + len(body)
                assignment = assignment_after(text, offset)
                if PACKAGES_EXPR_RE.search(assignment):
                    errors.append(
                        "{}:{}: packages control is a ++ expression, not a plain list".format(
                            path, line
                        )
                    )
            if path.name in DESCRIPTION_PAGES and "description" not in body:
                errors.append(
                    "{}:{}: OSD and Sounds options need a description".format(path, line)
                )
    return errors


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--root", required=True)
    args = parser.parse_args()
    errors = check(args.root)
    if errors:
        print("\n".join(errors), file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
