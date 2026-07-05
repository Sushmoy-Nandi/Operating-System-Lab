# Shell Scripting & Advanced Task Automation Viva Guide

This viva preparation guide covers the practical concepts, commands, and logic behind the scripts generated in the [Shell_Problem](file:///e:/Operating%20System%20Lab/Shell_Problem) directory, spanning basic syntax, regular expressions, networking, process monitoring, system administration, and advanced automation tasks.

---

## Table of Contents
1. [Core Command Cheat Sheet](#core-command-cheat-sheet)
2. [10 Basic Viva Questions & Answers](#10-basic-viva-questions--answers)
3. [10 Advanced Viva Questions & Answers](#10-advanced-viva-questions--answers)
4. [Lab Exam & Code-Specific Examiner Questions](#lab-exam--code-specific-examiner-questions)

---

## Core Command Cheat Sheet

During the viva, examiners will ask what specific utilities do in your scripts. Here is a quick reference table:

| Command / Utility | Purpose in Scripts | Example Usage in Directory |
| :--- | :--- | :--- |
| `grep` | Search text files using pattern matching | [task01_search_pattern.sh](file:///e:/Operating%20System%20Lab/Shell_Problem/task01_search_pattern.sh) |
| `sed` | Stream editor to search and replace text in-place | [task02_replace_pattern.sh](file:///e:/Operating%20System%20Lab/Shell_Problem/task02_replace_pattern.sh) |
| `diff` | Compare contents of two files | [task06_compare_files.sh](file:///e:/Operating%20System%20Lab/Shell_Problem/task06_compare_files.sh) |
| `ping` | Check availability of a host/network | [task13_check_host.sh](file:///e:/Operating%20System%20Lab/Shell_Problem/task13_check_host.sh) |
| `nc` (Netcat) | Test if network ports are open or accessible | [task14_test_port.sh](file:///e:/Operating%20System%20Lab/Shell_Problem/task14_test_port.sh) |
| `pgrep` / `pkill` | Find PIDs or terminate processes by name | [task17_check_process.sh](file:///e:/Operating%20System%20Lab/Shell_Problem/task17_check_process.sh) |
| `ps` | List active processes and usage stats (CPU/Mem) | [task22_top_cpu.sh](file:///e:/Operating%20System%20Lab/Shell_Problem/task22_top_cpu.sh) |
| `free` | Display system RAM and swap usage | [task29_mem_usage.sh](file:///e:/Operating%20System%20Lab/Shell_Problem/task29_mem_usage.sh) |
| `df` | Report file system disk space usage | [task30_disk_usage.sh](file:///e:/Operating%20System%20Lab/Shell_Problem/task30_disk_usage.sh) |
| `find` | Locate files in directory trees based on rules | [task35_count_files.sh](file:///e:/Operating%20System%20Lab/Shell_Problem/task35_count_files.sh) |
| `tar` | Archive and compress directory contents | [task36_backup.sh](file:///e:/Operating%20System%20Lab/Shell_Problem/task36_backup.sh) |
| `mpstat` / `sar` | Monitor system resource usage (CPU/network traffic) | [task40_cpu_mem_usage.sh](file:///e:/Operating%20System%20Lab/Shell_Problem/task40_cpu_mem_usage.sh) |
| `wget` | Retrieve/download files from URL addresses | [task43_download_urls.sh](file:///e:/Operating%20System%20Lab/Shell_Problem/task43_download_urls.sh) |

---

## 10 Basic Viva Questions & Answers

#### Q1: What is the difference between `grep` and `sed`?
**Answer**: 
- `grep` (Global Regular Expression Print) is used for **searching** text/patterns inside files.
- `sed` (Stream Editor) is used for **modifying, replacing, or deleting** text streams inside files.

#### Q2: How do you pass multiple inputs to a script at once (command-line arguments)? How does the script access them?
**Answer**: Arguments are passed by writing them after the script name (e.g., `./script.sh arg1 arg2`). Inside the script, they are accessed using special positional variables: `$1` for the first argument, `$2` for the second, and `$@` to retrieve all arguments.

#### Q3: What is the difference between writing output to a file using `>` and `>>`?
**Answer**:
- `>` (Redirect and Overwrite): Overwrites the destination file's contents if it already exists.
- `>>` (Redirect and Append): Appends the output to the end of the destination file without deleting its existing contents.

#### Q4: How do you verify if a network service or website is reachable via a Bash script?
**Answer**: We use the `ping` utility with specific limit flags.
Example:
```bash
if ping -c 1 -W 2 google.com > /dev/null; then
    echo "Reachable"
fi
```
Here, `-c 1` sends only 1 packet, and `-W 2` sets a 2-second timeout window.

#### Q5: What does `sudo` do, and why is it used in file and process management scripts?
**Answer**: `sudo` (superuser do) executes commands with root/administrator privileges. It is required for operations such as changing file ownership (`chown`), changing critical system permissions, configuring network adapters, or starting/stopping system-wide services (`systemctl`).

#### Q6: How do you check if a background process is running under Bash?
**Answer**: By using `pgrep process_name` or searching through the process table using `ps aux | grep process_name`. `pgrep` is preferred in scripts because it returns only process IDs (PIDs) and has a clean exit status code.

#### Q7: What are the flags `-z` and `-v` used for in `nc` (Netcat) port testing?
**Answer**: 
- `-z`: Tells Netcat to run in zero-I/O mode (scans for open ports without sending data).
- `-v`: Verbose mode (displays diagnostic connection details).

#### Q8: Explain what `df -h` and `free -h` commands do. What does `-h` signify?
**Answer**:
- `df -h`: Displays disk space usage of all mounted file systems.
- `free -h`: Displays RAM and swap memory usage (total, used, and free).
- `-h`: Human-readable format (displays sizes in GB, MB, KB rather than raw byte counts).

#### Q9: How do you delete a file only if it exists?
**Answer**: By combining a conditional file check `-f` with the `rm` command:
```bash
if [ -f "$file" ]; then
    rm "$file"
fi
```

#### Q10: What does `uptime` tell you?
**Answer**: It shows how long the system has been running, the number of active users, and the system load averages for the past 1, 5, and 15 minutes.

---

## 10 Advanced Viva Questions & Answers

#### Q11: Explain how we perform floating-point comparisons in Bash scripts since Bash only supports integers.
**Answer**: We pipe the comparison to `bc -l` (Basic Calculator with math library). The expression returns `1` for true and `0` for false, which we then evaluate inside an integer comparison context.
Example:
```bash
if (( $(echo "$cpu > 80.0" | bc -l) )); then
    # Actions if true
fi
```

#### Q12: How does Process Monitoring work in production? Explain how a script can restart a crashed process.
**Answer**: We run a monitoring script as a background daemon (often using a `while true` loop). The script regularly checks the process state using `pgrep` or system check commands. If `pgrep` returns a non-zero exit status (process not running), the script triggers a service start command:
```bash
if ! pgrep "cron" > /dev/null; then
    systemctl start cron
fi
```

#### Q13: What is "Brace Expansion" and "Parameter Expansion" in string/file handling?
**Answer**:
- **Brace Expansion**: Generates arbitrary strings/patterns (e.g. `touch file_{1..3}.txt` creates `file_1.txt`, `file_2.txt`, `file_3.txt`).
- **Parameter Expansion**: Manipulates variable text directly (e.g., `${file##*.}` extracts the file extension by stripping the longest match from the beginning).

#### Q14: Explain the difference between `kill -9` and `kill -15` signals.
**Answer**:
- `kill -15` (SIGTERM): The default termination signal. It requests the process to exit cleanly, allowing it to save its state, release resources, and close open files.
- `kill -9` (SIGKILL): A force-kill signal. It cannot be caught, ignored, or blocked by the process. The kernel terminates the process immediately, which may cause data corruption.

#### Q15: How do you write a script that runs at regular intervals? Explain options like Cron vs. Loop.
**Answer**:
1. **Loop**: A loop script runs continuously using `sleep` (e.g., `while true; do cmd; sleep 10; done`). It is easy to write but consumes a constant process slot.
2. **Cron Job**: A system scheduler daemon. We add an entry to the crontab file (e.g., `*/5 * * * * /path/to/script.sh` runs every 5 minutes). This is more efficient because it only launches the script when needed.

#### Q16: How do you append directories to your shell's `PATH` variable? Why is this necessary?
**Answer**: We export the updated path: `export PATH=$PATH:/new/directory/path`. This is necessary so the shell can locate and run custom scripts or executables without needing to specify their full absolute paths.

#### Q17: What does the command `ps -eo pid,%cpu --sort=-%cpu` mean?
**Answer**:
- `-e`: Selects all processes.
- `-o pid,%cpu`: Restricts the output columns to Process ID (PID) and CPU usage percentage.
- `--sort=-%cpu`: Sorts the process entries in descending order of CPU usage (the `-` prefix means descending).

#### Q18: What is a "Trap" in shell scripting? Give a practical use case.
**Answer**: `trap` is a built-in shell command used to intercept signals (like SIGINT, SIGTERM, or EXIT) during execution. A key use case is cleaning up temporary folders or lockfiles before exiting:
```bash
trap "rm -rf /tmp/scratch_dir; exit" SIGINT SIGTERM EXIT
```

#### Q19: Explain the logic of extracting file extensions to organize a directory (`task44_organize_files.sh`).
**Answer**: We extract the extension using parameter expansion: `ext="${file##*.}"`. 
- If `ext` is identical to `file` (i.e. no dot was found), we assign it to a fallback directory `no_extension`.
- We then use `mkdir -p "$ext"` to create the directory if it does not exist, and move the file: `mv "$file" "$ext/"`.

#### Q20: Explain the command `df / | grep / | awk '{ print $5 }' | sed 's/%//g'`.
**Answer**:
1. `df /`: Gets disk usage stats for the root file system.
2. `grep /`: Filters the line containing the filesystem info (ignoring headers).
3. `awk '{ print $5 }'`: Extracts the 5th column, which is the Use% value (e.g., `45%`).
4. `sed 's/%//g'`: Strips out the percentage sign `%` leaving a raw integer (`45`), which can then be used in numerical comparisons inside the script.

---

## Lab Exam & Code-Specific Examiner Questions

When demonstrating your scripts, the examiner may ask:

#### Q1: In your pattern replacement script ([task02_replace_pattern.sh](file:///e:/Operating%20System%20Lab/Shell_Problem/task02_replace_pattern.sh)), what does the `-i` flag do in `sed -i "s/$old/$new/g"`? What happens if you omit it?
**Answer**: The `-i` flag stands for **in-place**. It instructs `sed` to modify the source file directly. If you omit it, `sed` will only print the updated file contents to standard output (stdout), and the original file contents will remain unchanged.

#### Q2: In your file contents printer ([task03_print_contents.sh](file:///e:/Operating%20System%20Lab/Shell_Problem/task03_print_contents.sh)), what is `"$@"`?
**Answer**: `"$@"` represents all command-line arguments passed to the script, expanded as separate quoted arguments. This ensures that filenames containing space characters are treated as a single argument instead of being split into separate words.

#### Q3: In your file comparison script ([task06_compare_files.sh](file:///e:/Operating%20System%20Lab/Shell_Problem/task06_compare_files.sh)), why is `diff` redirected to `/dev/null`?
**Answer**: We write `diff "$file1" "$file2" > /dev/null` because we only care about the **exit status code** (`$?`) of the `diff` command ($0$ for identical, non-zero for different) to drive our `if-else` statement. We do not want to clutter the console with the actual differences.

#### Q4: In your process monitoring script ([task17_check_process.sh](file:///e:/Operating%20System%20Lab/Shell_Problem/task17_check_process.sh)), what does `pgrep "$proc" | xargs` do?
**Answer**: `pgrep` prints matched process IDs on separate lines. Piping to `xargs` gathers all these IDs and displays them as a single space-separated line, which makes the terminal printout cleaner.

#### Q5: In your process termination scripts ([task25_kill_high_cpu.sh](file:///e:/Operating%20System%20Lab/Shell_Problem/task25_kill_high_cpu.sh)), what is the function of the `--no-headers` option in `ps`?
**Answer**: The `--no-headers` option tells `ps` to suppress column titles (like `PID`, `%CPU`). This prevents the `read pid cpu` loop from attempting to process the header strings as numbers, which would cause runtime comparison errors.

#### Q6: In your directory organizer script ([task44_organize_files.sh](file:///e:/Operating%20System%20Lab/Shell_Problem/task44_organize_files.sh)), why do we use `cd "$dir" || exit` instead of just `cd "$dir"`?
**Answer**: This is a critical safety check. If the directory path is invalid, `cd` will fail. If we did not append `|| exit`, the script would proceed to execute the file-moving logic in the current working directory, potentially organizing and moving the script files themselves or other unintended workspace files.
