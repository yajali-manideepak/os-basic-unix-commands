#!/bin/sh
set -eu
temp=$(mktemp -d)
trap 'rm -rf -- "$temp"' EXIT
printf 'unchanged\n' > "$temp/keep"
TMPDIR="$temp" sh src/commands.sh > "$temp/log"

check() {
  grep -Eq "$1" "$temp/log" || { echo "FAIL $2"; exit 1; }
  echo "PASS $2"
}

check '^/.*' 'Print the working directory'
check '^backup.txt$' 'Rename the copy'
check '^The copy is identical\.$' 'Compare files before appending'
check '^4a5$' 'Detect the added fifth line'
check '^1:UNIX files$' 'Find the first matching line'
check '^3:UNIX processes$' 'Find the second matching line'
check '^ *5 +10 +74 +notes.txt$' 'Count five lines, ten words and 74 bytes'
check '^ +2 CPU scheduling$' 'Count two copies of the same line'
check '^ +2 UNIX$' 'Extract and count the first word'
test "$(cat "$temp/keep")" = unchanged
test "$(ls -A "$temp")" = "$(printf 'keep\nlog')"
echo 'PASS Clean up the practice directory only'
