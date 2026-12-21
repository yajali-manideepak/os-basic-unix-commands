#!/bin/sh
# All file operations are confined to a new temporary directory.
set -eu
export LC_ALL=C
work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT
cd "$work"

# Show the command before its output.
run() {
    printf '\n$ %s\n' "$*"
    "$@"
}

echo "System and user information"
run uname -s
run date
run whoami
run who
run pwd

echo
echo "Files and directories"
run mkdir lab
run cd lab
run touch notes.txt
run ls -l
printf '\n$ cat > notes.txt <<EOF\nUNIX files\nCPU scheduling\nUNIX processes\nEOF\n'
cat > notes.txt <<EOF
UNIX files
CPU scheduling
UNIX processes
EOF
printf '\n$ echo "CPU scheduling" >> notes.txt\n'
echo "CPU scheduling" >> notes.txt
run cat notes.txt
run cp notes.txt copy.txt
run mv copy.txt backup.txt
run ls
run cmp notes.txt backup.txt
echo 'The copy is identical.'
printf '\n$ echo "Memory management" >> notes.txt\n'
echo "Memory management" >> notes.txt
run diff backup.txt notes.txt || [ "$?" -eq 1 ]

echo
echo "Searching, counting and sorting"
run grep -n UNIX notes.txt
run head -n 2 notes.txt
run tail -n 2 notes.txt
run wc notes.txt
run sort notes.txt
printf '\n$ sort notes.txt | uniq -c\n'
sort notes.txt | uniq -c
printf "\n$ cut -d ' ' -f 1 notes.txt | sort | uniq -c\n"
cut -d ' ' -f 1 notes.txt | sort | uniq -c

echo
echo "Cleanup"
run rm backup.txt notes.txt
run cd ..
run rmdir lab
run ls -A
test ! -d lab
