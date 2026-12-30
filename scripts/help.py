#!/usr/bin/env python3
"""Write the list of functions at the top of ez.m.

Usage:
    python3 scripts/help.py [--check]
    --check       Change nothing; exit with 1 if the list is out of date
    -h, --help    Show this help and exit

Notes:
    1. The list comes from the topics (%% lines) and the first help line of each function,
       which is: name(arguments)  What it does
    2. It also stops if a function has no such line or no example, if a name is there twice,
       or if "See also" names a function that does not exist.

Example:
    python3 scripts/help.py
"""
import itertools
import re
import sys
from pathlib import Path

EZ = Path(__file__).resolve().parent.parent / "ez.m"
START, END = "    % <functions: written by scripts/help.py>\n", "    % </functions>\n"


def functions(text):
    """The topics and their functions: [(topic, [first help line])]."""
    topics, seen, related = [], set(), {}
    lines = text[text.index(END):text.index("\nend\n")].split("\n")
    for number, line in enumerate(lines):
        if line.startswith("    %% "):
            topics.append((line[7:].strip(), []))
        found = re.match(r" {8}function (?:.*?= *)?(\w+)", line)
        if not found:
            continue
        name = found[1]
        comments = itertools.takewhile(lambda each: each.strip().startswith("%"), lines[number + 1:])
        doc = [comment.strip()[1:].removeprefix(" ") for comment in comments]
        summary = doc[0] if doc else ""
        if not re.match(rf"(\[.*?\] = )?{name}\(.*?\)  \S", summary):
            sys.exit(f"The help of {name} must start with: {name}(arguments)  What it does")
        if "Example:" not in doc:
            sys.exit(f"The help of {name} has no line Example:")
        related[name] = re.findall(r"\bez\.(\w+)", " ".join(each for each in doc if each.startswith("See also")))
        if name in seen:
            sys.exit(f"{name} is there twice")
        seen.add(name)
        topics[-1][1].append(summary)
    for name, others in related.items():
        if missing := set(others) - seen:
            sys.exit(f"See also of {name} names what does not exist: {', '.join(sorted(missing))}")
    return topics


def main():
    args = sys.argv[1:]
    if args in (["-h"], ["--help"]):
        print(__doc__.strip())
        return
    if args not in ([], ["--check"]):
        sys.exit(f"Unknown arguments: {' '.join(args)}\n\n{__doc__.strip()}")
    text = EZ.read_text(encoding="utf-8")
    listing = "".join(
        f"    % {topic}\n" + "".join(f"    %     {line}\n" for line in lines) + "    %\n"
        for topic, lines in functions(text)
    )
    before, rest = text.split(START)
    new = before + START + listing + END + rest.split(END, 1)[1]
    if new == text:
        print("The list in ez.m is up to date")
    elif args:
        sys.exit("The list in ez.m is out of date. Run: python3 scripts/help.py")
    else:
        EZ.write_text(new, encoding="utf-8", newline="\n")
        print("The list in ez.m is updated")


if __name__ == "__main__":
    main()
