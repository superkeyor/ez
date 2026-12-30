# ez
MATLAB: everything a user needs is in `ez.m`, one file. How to install, test and publish: `README.md`.

## Map
- `ez.m`: a `classdef` with static methods in blocks by topic (`%% Topic`), then local functions in sections (`%% ez.export`), then code of other authors. `grep -n '%% ' ez.m` lists all of them.
- `tests/test_AREA.m`: text, files, tables, figures, system. `run_tests.m` runs them, each test in its own empty folder.
- `scripts/help.py` writes the list of functions at the top of `ez.m`: never edit that list.
- `vendor/findjobj`: downloaded by `ez.findjobj` from GitHub, so it must stay at this path.

## Rules
- `ez.m` must work alone: no other files, no jars, no toolboxes. It must work in R2022a and in the newest release.
- The first help line of a method is `name(arguments)  What it does`, because the list is made from it. Then a blank `%` line, arguments and result, `Options:`, `Notes:`, `Example:` (required) and `See also ez.x`. A blank line ends the help: comments about the code come after it. After a change: `python3 scripts/help.py`.
- Names of functions and arguments are the same as in the sister packages for Python and R.
- No Java: R2025a and newer have no Java windows. What still needs it asks `hasjavadesktop()` first.
- A method and a function of MATLAB may have the same name (`ls`, `cd`): inside `ez.m`, `cd(x)` is the one of MATLAB and `ez.cd(x)` is ours.
- For a bug, the new test must fail first.
- `publish.sh`, and `ez.updateself()` in this folder on macOS, commit and push: do not run them unasked.

## Test
- R2022a is in the VM `vmm`: copy with `testkit put`, then `testkit run vmm --plain "cd ez/tests && /Applications/MATLAB_R2022a.app/bin/matlab -batch run_tests"`. `-batch` has no windows and skips `wintop` and `findjobj`; for those, leave out `--plain` and use `-nodesktop -r "run_tests figures system; exit"`.
- The newest release: https://matlab.mathworks.com, or GitHub Actions.
- Octave has no tables and no `exportgraphics`, so it skips those tests.
