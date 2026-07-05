# Operating System Lab Viva Preparation Guide

This comprehensive guide is designed to help you ace your Operating System (OS) Lab Viva. It covers all the C/Python source code and Bash scripts present in this laboratory repository, detailed code explanations, 10 basic and 10 advanced questions for each topic, and specific questions examiners frequently ask during practical evaluations.

---

## Table of Contents
1. [Core Lab Code Explanations](#1-core-lab-code-explanations)
   - [CPU Scheduling Algorithms (C & Python)](#cpu-scheduling-algorithms-c--python)
   - [Bash Scripting Practicals](#bash-scripting-practicals)
2. [Topic 1: CPU Scheduling Algorithms - Viva Questions](#topic-1-cpu-scheduling-algorithms---viva-questions)
   - [Basic Viva Questions (1-10)](#basic-viva-questions-1-10)
   - [Advanced Viva Questions (11-20)](#advanced-viva-questions-11-20)
   - [Lab Exam & Code-Specific Examiner Questions](#lab-exam--code-specific-examiner-questions)
3. [Topic 2: Bash Scripting - Viva Questions](#topic-2-bash-scripting---viva-questions)
   - [Basic Viva Questions (1-10)](#basic-viva-questions-1-10-1)
   - [Advanced Viva Questions (11-20)](#advanced-viva-questions-11-20-1)
   - [Lab Exam & Code-Specific Examiner Questions](#lab-exam--code-specific-examiner-questions-1)

---

## 1. Core Lab Code Explanations

### CPU Scheduling Algorithms (C & Python)

We have five scheduling implementations in the laboratory repository:
1. **FCFS (First Come First Serve) without Arrival Time** (`FCFS.c` / `FCFS.py`)
2. **FCFS with Arrival Time** (`arival_time_FCFS.c` / `arival_time_FCFS.py`)
3. **SJF (Shortest Job First) Non-Preemptive** (`SJF_non_preemptive.c` / `SJF_non_preemptive.py`)
4. **Priority Scheduling Non-Preemptive** (`Priority_Scheduling.c`)
5. **Round Robin (RR) Scheduling** (`Round_Robin.c`)

#### A. FCFS without Arrival Time (`FCFS.c` / `FCFS.py`)
- **Logic**: Assumes all processes arrive at time $t = 0$. Processes execute sequentially based on their indices (P1, then P2, then P3).
- **Calculation**:
  - Waiting Time for first process: `wt[0] = 0`
  - Waiting Time for subsequent processes: `wt[i] = wt[i-1] + bt[i-1]` (cumulative sum of previous burst times).
  - Turnaround Time: `tat[i] = wt[i] + bt[i]`

#### B. FCFS with Arrival Time (`arival_time_FCFS.c` / `arival_time_FCFS.py`)
- **Logic**: Processes arrive at different times.
- **Sorting**: The code sorts processes based on their Arrival Time (`at`) using Bubble Sort (C) or `sorted(zip(...))` (Python) to establish execution order.
- **Calculation**:
  - Completion Time (`ct`):
    - For the first sorted process: `ct[0] = at[0] + bt[0]`
    - For process `i`:
      - If CPU is busy (`ct[i-1] >= at[i]`), it starts immediately after `i-1` finishes: `ct[i] = ct[i-1] + bt[i]`
      - If CPU is idle (`ct[i-1] < at[i]`), it starts when it arrives: `ct[i] = at[i] + bt[i]`
  - Turnaround Time (`tat`): `tat[i] = ct[i] - at[i]`
  - Waiting Time (`wt`): `wt[i] = tat[i] - bt[i]`

#### C. SJF Non-Preemptive (`SJF_non_preemptive.c` / `SJF_non_preemptive.py`)
- **Logic**: Non-preemptive scheduling where the process with the shortest burst time executes next. Assumes arrival time $t = 0$.
- **Sorting**: Sorts all processes in ascending order of their Burst Time (`bt`).
- **Calculation**: After sorting, calculates waiting time and turnaround time identically to the FCFS model.

#### D. Priority Scheduling Non-Preemptive (`Priority_Scheduling.c`)
- **Logic**: Processes are assigned priority integers. The process with the highest priority executes first. Assumes arrival time $t = 0$.
- **Sorting**: Sorts processes in ascending order of priority value (where a **lower integer value indicates higher priority**, e.g., priority $1 >$ priority $2$).
- **Calculation**: After sorting, wait and turnaround times are computed sequentially.

#### E. Round Robin Scheduling (`Round_Robin.c`)
- **Logic**: Preemptive scheduling designed for time-sharing systems. Each process is allocated a fixed slice of time called a **Time Quantum** (`tq`).
- **Data Structures**: Uses a remaining burst time array `rem[i]` initialized to `bt[i]`.
- **Iteration**:
  - Loops repeatedly through all processes.
  - If a process has `rem[i] > 0`:
    - If `rem[i] > tq`, CPU runs it for `tq`, increments elapsed `time` by `tq`, and decrements `rem[i]` by `tq`.
    - If `rem[i] <= tq`, CPU runs it for its remaining duration `rem[i]`, increments elapsed `time` by `rem[i]`, sets `rem[i] = 0`, and calculates its waiting time: `wt[i] = time - bt[i]`.
  - Terminates when all processes have `rem[i] == 0`.

---

### Bash Scripting Practicals

1. **Calculator** (`calculator.sh`): Reads variables `a`, `op`, `b`, and performs integer operations. Handles division-by-zero checks.
2. **Sort Array** (`sort_array.sh`): Implements Bubble Sort in Bash to sort a static array `arr=(5 3 8 1 9 2)` using double parentheses nested loop constructs.
3. **Fahrenheit to Celsius** (`fahrenheit_to_celsius.sh`) & **Celsius to Fahrenheit** (`Celsius_to_Fahrenheit` in PDF): Solves real-number arithmetic by piping expressions to the Basic Calculator (`bc`) utility with specified decimal scale (`scale=2`).
4. **Check File/Directory Type** (`check_file.sh`): Uses flags `-e` (exists), `-f` (regular file), and `-d` (directory) within conditional checks.
5. **Prime Check** (`prime_number.sh`): Tests primality by checking factors from $2$ to $n-1$ using modulo arithmetic `$((n % i))`.
6. **Factorial** (`factorial.sh`): Computes factorial using a `for` loop multiplying cumulative values from $1$ to $n$.
7. **Reverse String** (`reverse_string.sh`): Extracts character slices `${str:i:1}` backwards from `length-1` down to `0`.
8. **Palindrome Check** (`palindrome.sh`): Reverses the string and performs string comparison `[ "$str" = "$reversed" ]`.
9. **Array Max/Min** (`largest_smallest.sh`): Finds boundary values by comparing elements sequentially against tracker variables initialized to `${arr[0]}`.
10. **Vowel Counter** (`count_vowels.sh`): Iterates through string indices and matches characters against character patterns (a, e, i, o, u).
11. **Check File Permissions** (`check_file_permission.sh`): Checks if file exists, then verifies permissions using `-r` (readable), `-w` (writable), and `-x` (executable) flags.
12. **Fibonacci Series** (PDF program 12): Uses loop variables to print sequence terms side-by-side using `echo -n "$a "`.

---

## 2. Topic 1: CPU Scheduling Algorithms - Viva Questions

### Basic Viva Questions (1-10)

#### Q1: What is CPU Scheduling and why is it necessary?
**Answer**: CPU Scheduling is the process by which the operating system decides which process in the ready queue gets access to the CPU for execution. It is necessary to make the system efficient, fast, and fair by maximizing CPU utilization and keeping the CPU as busy as possible.

#### Q2: Explain the differences between Arrival Time, Burst Time, Waiting Time, and Turnaround Time.
**Answer**:
- **Arrival Time (AT)**: The time at which a process enters the ready queue.
- **Burst Time (BT)**: The time required by a process for execution on the CPU.
- **Completion Time (CT)**: The time at which a process completes its execution.
- **Turnaround Time (TAT)**: The total time spent by a process in the system. Formula: $\text{TAT} = \text{CT} - \text{AT}$.
- **Waiting Time (WT)**: The total time a process waits in the ready queue. Formula: $\text{WT} = \text{TAT} - \text{BT}$.

#### Q3: What is the main difference between Preemptive and Non-Preemptive Scheduling?
**Answer**:
- **Preemptive**: The OS can interrupt a running process and assign the CPU to another process (e.g., Round Robin, Shortest Remaining Time First).
- **Non-Preemptive**: Once a process gets the CPU, it holds it until it completes or voluntarily blocks/yields (e.g., FCFS, basic SJF, basic Priority).

#### Q4: What is the "Convoy Effect" in FCFS scheduling?
**Answer**: The convoy effect occurs when a process with a large burst time occupies the CPU, forcing smaller processes with short burst times to wait a long time in the queue. This leads to poor CPU utilization and high average waiting times.

#### Q5: Why is SJF (Shortest Job First) considered optimal?
**Answer**: SJF is optimal because it yields the lowest average waiting time for a given set of processes. By running the shortest processes first, it rapidly clears processes from the ready queue, minimizing cumulative waiting duration.

#### Q6: What is "Starvation" in CPU scheduling?
**Answer**: Starvation (or resource deprivation) is a situation where a process is ready to run but waits indefinitely because other processes are continually given priority (e.g., low-priority processes in Priority Scheduling or long jobs in SJF).

#### Q7: How can Starvation be resolved in Priority Scheduling?
**Answer**: Starvation can be resolved using **Aging**. Aging is a technique that gradually increases the priority of processes that have been waiting in the queue for a long time, guaranteeing they will eventually become the highest-priority process and execute.

#### Q8: What is Round Robin Scheduling, and where is it used?
**Answer**: Round Robin (RR) is a preemptive scheduling algorithm that assigns each process a small, fixed time unit called a **Time Quantum** in a circular queue. It is widely used in time-sharing and multi-user operating systems to ensure fast response times.

#### Q9: What happens in Round Robin if the Time Quantum is extremely large or extremely small?
**Answer**:
- If it is **extremely large**, RR behaves exactly like **FCFS (First Come First Serve)**.
- If it is **extremely small**, it leads to **thrashing/high overhead** due to frequent context switching, which wastes CPU cycles on saving and loading process states.

#### Q10: What is a Gantt Chart?
**Answer**: A Gantt chart is a visual horizontal bar chart that represents the timeline of CPU execution. It shows which process executed at what time, indicating start times, execution intervals, and completion times.

---

### Advanced Viva Questions (11-20)

#### Q11: How is the next CPU burst time predicted in Shortest Job First (SJF) scheduling?
**Answer**: Since the future burst time cannot be known in advance, it is predicted using **exponential smoothing (weighted average)** of historical burst times:
$$\tau_{n+1} = \alpha t_n + (1 - \alpha)\tau_n$$
where $t_n$ is the actual burst time of the $n$-th run, $\tau_n$ is the previously predicted value, and $\alpha$ ($0 \le \alpha \le 1$) is a weighting parameter.

#### Q12: Explain Multilevel Feedback Queue (MLFQ) scheduling.
**Answer**: MLFQ divides the ready queue into multiple queues with different priorities and different scheduling algorithms (e.g., high priority queue uses Round Robin with small quantum, low priority queue uses FCFS). Processes can move between queues: I/O-bound processes move to higher-priority queues, and CPU-bound processes sink to lower-priority queues. This dynamically optimizes responsiveness.

#### Q13: What is "Priority Inversion", and how is it resolved?
**Answer**: Priority Inversion occurs when a high-priority process is blocked waiting for a resource held by a low-priority process, while a medium-priority process preempts the low-priority process, indirectly delaying the high-priority process. It is resolved using **Priority Inheritance Protocol**, where the low-priority process temporarily inherits the high priority of the blocked process until it releases the resource.

#### Q14: How does thread scheduling differ from process scheduling?
**Answer**:
- **User-level threads**: The OS kernel is unaware of them; the user-space runtime thread library schedules them inside the process allocation (Many-to-One / Many-to-Many models).
- **Kernel-level threads**: Scheduled directly by the OS kernel (One-to-One model). Thread context switching is faster than process context switching because threads share the same virtual address space.

#### Q15: What is Context Switching, and what values are saved during it?
**Answer**: Context switching is the mechanism of saving the state (context) of a running process so that it can be paused, and restoring the state of another process to resume execution. Saved data includes Program Counter (PC), CPU registers, stack pointers, and memory management information (page tables) inside the **Process Control Block (PCB)**.

#### Q16: Contrast Rate Monotonic (RM) and Earliest Deadline First (EDF) scheduling in real-time systems.
**Answer**:
- **RM**: A static-priority, preemptive algorithm where priority is inversely proportional to the period of the task (shorter period = higher priority).
- **EDF**: A dynamic-priority algorithm where priority is assigned based on deadlines (closer deadline = higher priority). EDF can achieve up to 100% CPU utilization, whereas RM is theoretically bounded at approximately 69% utilization.

#### Q17: What is Processor Affinity in Multiprocessor Scheduling?
**Answer**: Processor affinity is the tendency of a process to run on the same CPU core it was previously executing on. This avoids the high overhead of migrating cache content (invalidating cache lines and reloading them on a new CPU core).

#### Q18: What is the difference between Symmetric Multiprocessing (SMP) and Asymmetric Multiprocessing (AMP)?
**Answer**:
- **SMP**: Each processor runs its own scheduler, and they share common memory and queues. Load balancing is required to distribute tasks.
- **AMP**: One master processor controls scheduling and I/O tasks, while worker processors run user application code. It avoids complex synchronization but creates a single point of failure and potential bottleneck.

#### Q19: Explain the difference between Hard Real-Time and Soft Real-Time systems.
**Answer**:
- **Hard Real-Time**: Missing a deadline constitutes a total system failure (e.g., pacemaker, vehicle braking systems).
- **Soft Real-Time**: Deadlines are important, but missing a deadline occasionally is tolerable, resulting in degraded quality of service rather than catastrophic failure (e.g., video streaming).

#### Q20: What is the role of the Dispatcher? How does it differ from the Scheduler?
**Answer**:
- **Scheduler**: Selects a process from the ready queue to run (makes the decision).
- **Dispatcher**: The module that actually gives control of the CPU to the selected process (performs context switching, switches to user mode, and jumps to the proper location in the program). The time it takes is called **Dispatch Latency**.

---

### Lab Exam & Code-Specific Examiner Questions

When you present your scheduling codes, the examiner may ask:

#### Q1: In your `arival_time_FCFS.c` (or Python equivalent), how do you handle CPU idle states? Explain the code block.
**Answer**: Look at lines 55-61 of [arival_time_FCFS.c](file:///e:/Operating%20System%20Lab/arival_time_FCFS.c#L55-L61). If `ct[i-1] < at[i]`, it means the previous process finished *before* the current process arrived. The CPU stays idle. The completion time of the current process must be calculated from its arrival time: `ct[i] = at[i] + bt[i]`, rather than just adding to the previous completion time.

#### Q2: What sorting algorithm did you use to sort processes by arrival time/priority/burst time, and what are its drawbacks?
**Answer**: I used **Bubble Sort** (see [sortByBurstTime](file:///e:/Operating%20System%20Lab/SJF_non_preemptive.c#L3-L20) in `SJF_non_preemptive.c`). Its drawback is its time complexity of $\mathcal{O}(n^2)$, which is inefficient for large datasets. In a production OS, scheduling decisions must happen in $\mathcal{O}(1)$ or $\mathcal{O}(\log n)$ time using heaps or multi-level queues.

#### Q3: If two processes have the same arrival time in FCFS or same priority in Priority Scheduling, how does your code decide which runs first?
**Answer**: In my bubble sort implementation, the comparison operator is strictly greater than `>`. Therefore, if two processes have equal arrival times or priorities, their relative order is preserved. They execute in the order they were entered (maintaining stability).

#### Q4: Why is `wt[0] = 0` set manually in FCFS, SJF, and Priority codes? Is it always correct?
**Answer**: It is set to `0` because we assume the first process does not have to wait. It is only correct if the process arrives at time $t = 0$. If there is an arrival time, `wt[0]` might not be $0$ if the process arrived after the CPU started running other tasks, though it executes immediately upon its arrival if the queue was empty.

#### Q5: In your Round Robin code (`Round_Robin.c`), how is the Waiting Time (`wt`) calculated without an arrival time? Explain the math.
**Answer**: Look at [Round_Robin.c line 41](file:///e:/Operating%20System%20Lab/Round_Robin.c#L41): `wt[i] = time - bt[i]`. Because there is no arrival time (all processes arrive at $t = 0$), a process's total turnaround time is equal to the exact clock time when it finishes (`time`). The waiting time is simply its total completion time minus the actual execution duration (Burst Time): $\text{WT} = \text{Completion Time} - \text{Burst Time}$.

#### Q6: In your Round Robin code, why do we need a separate `rem` array? Can we not just decrement `bt`?
**Answer**: We need `rem` to track the remaining CPU burst time. We must keep the original `bt` array intact because it is needed at the end of the program to calculate the waiting time (`wt[i] = time - bt[i]`) and display results.

---

## 3. Topic 2: Bash Scripting - Viva Questions

### Basic Viva Questions (1-10)

#### Q1: What is a Shell, and what is Bash?
**Answer**: A **Shell** is a command-line interpreter that acts as an interface between the user and the operating system kernel. **Bash** (Bourne Again Shell) is a popular Unix shell and command language that is a free and enhanced version of the original Bourne shell (`sh`).

#### Q2: What is the significance of `#!/bin/bash` at the very beginning of a script?
**Answer**: This line is called the **Shebang**. It tells the operating system's loader to execute the script using the interpreter path specified after it (in this case, the Bash interpreter located in `/bin/bash`).

#### Q3: Why can't we put spaces around the assignment operator `=` when defining variables in Bash?
**Answer**: If you add spaces (e.g., `x = 10`), Bash will interpret the variable name `x` as a command name and `=` and `10` as arguments to that command, resulting in a "command not found" error.

#### Q4: What is the difference between double quotes `" "` and single quotes `' '`?
**Answer**:
- **Double quotes** `" "` allow variable substitution (e.g., `"$var"`) and command substitution (e.g., `"$(date)"`).
- **Single quotes** `' '` treat all characters literally; no expansions occur.

#### Q5: How do you read user input in a Bash script?
**Answer**: We use the `read` command.
- Standard: `read variable_name`
- With a prompt inline: `read -p "Enter prompt text: " variable_name`

#### Q6: How do you perform integer arithmetic in Bash? Give examples.
**Answer**: Using double parentheses `$((...))`.
Example:
```bash
sum=$((a + b))
product=$((a * b))
```

#### Q7: How do you perform floating-point/decimal arithmetic in Bash?
**Answer**: Bash does not natively support floating-point arithmetic. We must pipe the mathematical string to an external calculator utility, such as `bc` (Basic Calculator).
Example:
```bash
c=$(echo "scale=2; ($f - 32) * 5 / 9" | bc)
```

#### Q8: What are the file checking flags `-e`, `-f`, and `-d` in Bash?
**Answer**:
- `-e file`: True if the file or directory exists.
- `-f file`: True if the file exists and is a regular file (not a directory or device).
- `-d file`: True if the path exists and is a directory.

#### Q9: What are the comparison operators for integers in Bash conditional blocks?
**Answer**: We use flags:
- `-eq` (Equal to)
- `-ne` (Not equal to)
- `-gt` (Greater than)
- `-ge` (Greater than or equal to)
- `-lt` (Less than)
- `-le` (Less than or equal to)

#### Q10: How do you access elements and the size of an array in Bash?
**Answer**:
- Access all elements: `${arr[@]}` or `${arr[*]}`
- Access specific element: `${arr[index]}`
- Get array length: `${#arr[@]}`

---

### Advanced Viva Questions (11-20)

#### Q11: What is the difference between `[ ]` and `[[ ]]` in Bash test constructs?
**Answer**:
- `[ ]` (POSIX standard test command): Rigid; requires escaping of parentheses and logical operators, and strings with spaces can break unless quoted.
- `[[ ]]` (Extended Bash keyword): Safer, supports regular expression matching (`=~`), glob pattern matching, and native logical operators `&&` and `||` without escaping.

#### Q12: Explain the special parameters: `$#`, `$@`, `$*`, `$?`, and `$$`.
**Answer**:
- `$#`: Number of command-line arguments passed to the script.
- `$@`: All command-line arguments treated as separate quoted strings.
- `$*`: All command-line arguments concatenated into a single string.
- `$?`: The exit status of the last executed command ($0$ for success, non-zero for failure).
- `$$`: Process ID (PID) of the current shell.

#### Q13: What is the difference between Command Substitution and Process Substitution?
**Answer**:
- **Command Substitution (`$(command)` or `` `command` ``)**: Captures the output of a command and assigns it to a variable or passes it inline.
- **Process Substitution (`<(command)` or `>(command)`)**: Allows a command's input or output to refer to a temporary file descriptor, enabling commands that only accept files to read from or write to processes.

#### Q14: Explain the difference between standard environment variables (exports) and local variables.
**Answer**:
- **Local variables**: Confined to the shell process or function in which they are defined.
- **Environment variables (`export var=val`)**: Inherited by child processes and commands launched from that shell context.

#### Q15: What is a Subshell, and how is it spawned?
**Answer**: A subshell is a child instance of the shell process. It is spawned when commands are grouped in parentheses `(command1; command2)` or when running background tasks with `&`. Variables modified inside a subshell do not affect the parent shell.

#### Q16: How do you handle runtime errors or script termination signals?
**Answer**: We use the `trap` command. It allows a script to catch Linux signals (like SIGINT, SIGTERM, or EXIT) and execute clean-up code before quitting.
Example:
```bash
trap "echo 'Script interrupted!'; rm -f temp_file; exit 1" SIGINT
```

#### Q17: What are File Descriptors? Explain `2>&1` and `/dev/null`.
**Answer**: File descriptors are integer indexes representing open files (0: stdin, 1: stdout, 2: stderr).
- `2>&1`: Redirects Standard Error (2) to the same location as Standard Output (1).
- `/dev/null`: A special virtual device file (the "bit bucket") that discards all data written to it. Redirecting outputs here silences command messages.

#### Q18: What is Parameter Expansion? Show an example.
**Answer**: Parameter expansion is the mechanism of accessing or transforming variable values using braces.
Examples:
- `${var:-default}`: Returns `default` if `var` is unset.
- `${var:pos:len}`: Slices string from position `pos` for length `len`.
- `${var//pattern/replace}`: Replaces all occurrences of `pattern` with `replace`.

#### Q19: What is "Word Splitting" in Bash? How does the IFS variable affect it?
**Answer**: Word splitting is the process where Bash splits string expansions into individual arguments. It is governed by **IFS (Internal Field Separator)**. By default, IFS contains space, tab, and newline characters. If a string has spaces and is not quoted, Bash splits it into multiple elements.

#### Q20: Explain the difference between `exec command` and running a command normally.
**Answer**: Running a command normally forks a child process. Using `exec command` replaces the current shell process with the command process directly; the PID remains the same, and the script exits as soon as the exec'd command finishes.

---

### Lab Exam & Code-Specific Examiner Questions

When you present your Bash scripts, the examiner may ask:

#### Q1: In `calculator.sh` (or the PDF code), why is `*` quoted inside `elif [ "$op" = "*" ]`? What happens if you write `elif [ $op = * ]`?
**Answer**: Look at [calculator.sh line 12](file:///e:/Operating%20System%20Lab/Shell/calculator.sh#L12). If you do not quote the asterisk `*`, Bash will perform **filename expansion (globbing)**. It will expand `*` into a list of all files in the current directory, resulting in a syntax check error inside the bracket `[ ]`. Quoting it ensures it is matched as a literal string.

#### Q2: In your array sorting script (`sort_array.sh`), what does `arr[@]` mean?
**Answer**: Look at [sort_array.sh line 25](file:///e:/Operating%20System%20Lab/Shell/sort_array.sh#L25). `arr[@]` expansion returns all the elements in the array. Putting the hash symbol in front of it like `${#arr[@]}` returns the count of elements (length of the array).

#### Q3: In `fahrenheit_to_celsius.sh`, why is `scale=2` used?
**Answer**: Look at [fahrenheit_to_celsius.sh line 4](file:///e:/Operating%20System%20Lab/Shell/fahrenheit_to_celsius.sh#L4). By default, the `bc` (Basic Calculator) command performs integer division (e.g., $5 / 9 = 0$). Specifying `scale=2` tells `bc` to compute and display numbers up to 2 decimal places.

#### Q4: In `reverse_string.sh` or `palindrome.sh`, explain how string slicing `${str:i:1}` works.
**Answer**: Look at [reverse_string.sh line 10](file:///e:/Operating%20System%20Lab/Shell/reverse_string.sh#L10). The syntax is `${variable:offset:length}`. Here, it extracts `1` character starting at index position `i`. As the loop decrements `i` from the end to the start of the string, it builds the reversed string character by character.

#### Q5: What does `exit 1` mean in your scripts? When does it execute?
**Answer**: `exit 1` terminates script execution and returns a status code of `1` (which signifies an error/failure) to the parent shell. It executes when invalid operations are detected, such as when division-by-zero is attempted or when an invalid arithmetic operator is entered in the calculator script.

#### Q6: In the Fibonacci script, why do you write `echo -n "$a "`? What does the `-n` flag do?
**Answer**: The `-n` flag suppresses the default trailing newline character appended by `echo`. This allows consecutive terms of the Fibonacci sequence to be printed side-by-side on a single line separated by spaces.
