# Practicing Basic UNIX Commands

This experiment creates a text file, compares it with a backup and checks how the contents change after appending a line. All practice files stay in a temporary directory.

## Run on Linux

From the repository root, run the two commands below. The first prints the commands and their output. The second checks the results in a fresh directory.

```sh
sh src/commands.sh
sh src/components/test.sh
```

With npm installed, the same commands are available as `npm start` and `npm test`. No packages need to be installed.

## Observations

| Task | Commands | Result of the recorded run |
| --- | --- | --- |
| Inspect the session | `uname -s`, `date`, `whoami`, `who`, `pwd` | Linux reported the current user. There were no login sessions listed by `who`. |
| Prepare files | `mkdir`, `cd`, `touch`, `ls -l`, `cat`, `echo` | The empty file had zero bytes. Redirection wrote four lines. |
| Compare files | `cp`, `mv`, `cmp`, `diff` | The files initially matched. After the append, `diff` printed `4a5` and the new fifth line. |
| Inspect text | `grep -n`, `head`, `tail`, `wc` | UNIX appeared on lines 1 and 3. The file contained 5 lines, 10 words and 74 bytes. |
| Process text | `sort`, `uniq -c`, `cut` | The line “CPU scheduling” occurred twice. Two lines began with UNIX. |
| Clean up | `rm`, `cd ..`, `rmdir`, `ls -A` | Removing the files left the directory empty so that `rmdir` succeeded. |

## Evidence

[Terminal output](output/run.txt) · [Ten local checks](output/tests.txt) · [Output images](output/)

The PNGs render the recorded command output. The username, time, working directory and login list depend on the machine. Open `public/index.html` locally for the full record.
