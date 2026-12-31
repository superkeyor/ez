#!/usr/bin/env bash

usage() {
    cat <<'HELP'
Test ez.m, update the list of functions and the version in it, commit everything and push.

Usage:
    bash publish.sh [--no-test] [MESSAGE]
    MESSAGE       The commit message. Default: update
    --no-test     Publish without the tests, for an urgent fix
    -h, --help    Show this help and exit

Notes:
    1. If a test fails, nothing is committed or pushed.
    2. The tests need MATLAB on this computer. Without it, only GitHub tests, after the push.
    3. GitHub tests every push: https://github.com/superkeyor/ez/actions
    4. If nothing changed, it does nothing.
    5. The version is the date, eg, 2026.12.30, then 2026.12.30.1 for the second one on that day.

Example:
    bash publish.sh 'Add ez.sedit'
HELP
}

test=1
case "${1:-}" in
    -h|--help) usage; exit 0 ;;
    --no-test) test=; shift ;;
esac
case "${1:-}" in
    -*) usage >&2; exit 2 ;;
esac

set -e -o pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"
python3 -B scripts/help.py
if [[ -z "$(git status --short)" ]]; then
    echo "Tree is clean, no need to do anything, exiting..."
    exit
fi

if [[ -n $test ]]; then
    matlab=$(command -v matlab || true)
    if [[ -z $matlab ]]; then
        # the newest one, if there are several
        for each in /Applications/MATLAB_R*.app/bin/matlab; do
            if [[ -x $each ]]; then matlab=$each; fi
        done
    fi
    if [[ -n $matlab ]]; then
        "$matlab" -batch "cd tests; run_tests" ||
            { echo "Not published: a test failed, see above. To publish anyway: bash publish.sh --no-test"; exit 1; }
    else
        echo "Not tested here, because there is no MATLAB on this computer. GitHub tests after the push."
    fi
fi

# after the tests, so that a failed one leaves the version alone
# counted from the last commit, not from the file, so that running this again does not skip a number
version_line="^\( *result = '\)\([0-9.]*\)\(';  % written by publish.sh\)$"
last=$(git show HEAD:ez.m | sed -n "s/$version_line/\2/p")
version=$(date +%Y.%m.%d)
case "$last" in
    "$version") version=$version.1 ;;
    "$version".*) version=$version.$((${last##*.} + 1)) ;;
esac
sed -i.bak "s/$version_line/\1$version\3/" ez.m
rm ez.m.bak
grep -q "^ *result = '$version';  % written by publish.sh$" ez.m ||
    { echo "Not published: ez.m has no line for the version, see ez.version"; exit 1; }
echo "Version $version"

git add -A
git commit -m "${1:-update}"
git push origin master
