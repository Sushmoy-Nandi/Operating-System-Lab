# ============================================
# FCFS Scheduling WITH Arrival Time
# ============================================

n = int(input("Enter number of processes: "))

arrival_time = []
burst_time = []

print("Enter arrival time and burst time:")
for i in range(n):
    at = int(input(f"P{i+1} Arrival Time: "))
    bt = int(input(f"P{i+1} Burst Time  : "))
    arrival_time.append(at)
    burst_time.append(bt)

# --- Sort by Arrival Time (FCFS order) ---
processes = sorted(zip(arrival_time, burst_time, range(1, n+1)))
# zip combines → [(at, bt, pid), (at, bt, pid), ...]
# sorted by arrival time automatically

waiting_time    = [0] * n
turnaround_time = [0] * n
completion_time = [0] * n

# --- Calculate Completion Time ---
for i in range(n):
    at, bt, pid = processes[i]
    if i == 0:
        # First process: starts exactly at its arrival time
        completion_time[i] = at + bt
    else:
        prev_at, prev_bt, prev_pid = processes[i-1]
        # CPU free time = when previous process finished
        cpu_free = completion_time[i-1]

        if cpu_free >= at:
            # CPU is busy, process waits
            completion_time[i] = cpu_free + bt
        else:
            # CPU is idle, process starts immediately on arrival
            completion_time[i] = at + bt

# --- Calculate WT and TAT ---
for i in range(n):
    at, bt, pid = processes[i]
    turnaround_time[i] = completion_time[i] - at   # TAT = CT - AT
    waiting_time[i]    = turnaround_time[i] - bt   # WT  = TAT - BT

# --- Display Results ---
print(f"\n{'Process':<10}{'Arrival':<10}{'Burst':<10}{'Completion':<13}{'Waiting':<10}{'Turnaround'}")
print("-" * 65)
for i in range(n):
    at, bt, pid = processes[i]
    print(f"P{pid:<9}{at:<10}{bt:<10}{completion_time[i]:<13}{waiting_time[i]:<10}{turnaround_time[i]}")

# --- Averages ---
avg_wt  = sum(waiting_time)  / n
avg_tat = sum(turnaround_time) / n
print("-" * 65)
print(f"\nAverage Waiting Time    : {avg_wt:.2f}")
print(f"Average Turnaround Time : {avg_tat:.2f}")