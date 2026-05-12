# ============================================
# SJF (Shortest Job First) CPU Scheduling
# ============================================
# Processes are executed in order of SHORTEST burst time first.
# No arrival time — all processes arrive at time 0.

# --- Input ---
n = int(input("Enter number of processes: "))

burst_time = []
pid = []

for i in range(n):
    bt = int(input(f"Enter burst time for P{i+1}: "))
    burst_time.append(bt)
    pid.append(i + 1)          # pid = [1, 2, 3, ...]

# --- Sort by Burst Time (SJF) ---
# zip combines burst_time and pid together so they stay linked when sorting
# Example: [(4,1), (2,2), (3,3)] → sorted → [(2,2), (3,3), (4,1)]

combined = list(zip(burst_time, pid))   # pair each bt with its pid
combined.sort()                          # sort by burst time (smallest first)

# Unpack back into separate lists
burst_time = [x[0] for x in combined]
pid        = [x[1] for x in combined]

# --- Calculate Waiting Time ---
# Same formula as FCFS but now sorted by burst time
# wt[0] = 0
# wt[i] = wt[i-1] + bt[i-1]

waiting_time = [0] * n
for i in range(1, n):
    waiting_time[i] = waiting_time[i-1] + burst_time[i-1]

# --- Calculate Turnaround Time ---
# tat[i] = wt[i] + bt[i]

turnaround_time = [0] * n
for i in range(n):
    turnaround_time[i] = waiting_time[i] + burst_time[i]

# --- Display Results ---
print(f"\n{'Process':<10}{'Burst Time':<15}{'Waiting Time':<15}{'Turnaround Time'}")
print("-" * 55)
for i in range(n):
    print(f"P{pid[i]:<9}{burst_time[i]:<15}{waiting_time[i]:<15}{turnaround_time[i]}")

# --- Averages ---
avg_wt  = sum(waiting_time)    / n
avg_tat = sum(turnaround_time) / n
print("-" * 55)
print(f"\nAverage Waiting Time    : {avg_wt:.2f}")
print(f"Average Turnaround Time : {avg_tat:.2f}")