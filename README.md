# ez

Easy commands for MATLAB: files, text, tables, figures and dialogs, similar to the [Python](https://github.com/superkeyor/ez.py) package. Everything is in one file, `ez.m`.

## Install

Copy [`ez.m`](ez.m) to a folder in the search path of MATLAB. Nothing else in this repository is needed.

`ez.updateself()` replaces it with the newest version later, and `ez.version()` shows which one you have.

It works in R2022a and newer, on macOS, Windows and Linux. Much of it also works in Octave, but not tables or `ez.export`.

## Use

```matlab
ez.ls('*.csv', '~/Downloads')
ez.export('Fig.pdf', 'append', 'bookmark')
ez.savex(T, 'results.xlsx')
```

`help ez` lists all functions, and `help ez.export` shows the help of one function, here `ez.export`.

| Function | Also needs |
|---|---|
| `ez.ps2pdf` | [Ghostscript](https://ghostscript.com/releases/gsdnld.html) |
| `ez.findj` | R2024b or older, and internet the first time: it downloads `vendor/findjobj` |
| `ez.sedit` | macOS and Sublime Text |

`vendor/findjobj` is [FindJObj](https://www.mathworks.com/matlabcentral/fileexchange/14317) by Yair Altman, with its license. To update it, replace `findjobj.m` there.

## Test and publish

In MATLAB: `cd tests; run_tests`, or one area, such as `run_tests figures`.

`bash publish.sh`, or on macOS `ez.updateself()` in this folder, runs the tests if MATLAB is on this computer, updates the list of functions and the version (the date) in `ez.m`, commits everything and pushes. GitHub then runs the tests on Linux, macOS and Windows, in R2022a and the newest MATLAB, and in Octave.
