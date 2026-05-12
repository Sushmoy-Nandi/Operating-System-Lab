# ============================================
# FCFS (First Come First Serve) CPU Scheduling
# ============================================
# Processes are executed in the order they arrive.
# No preemption — once a process starts, it runs to completion.

n = int(input("Enter number of processes: "))

burst_time = []  # How long each process needs the CPU

# --- Input burst times ---
print("Enter burst times:")
for i in range(n):
    bt = int(input(f"P{i+1}: "))
    burst_time.append(bt)

# --- Calculate Waiting Time ---
# Waiting Time = time a process spends waiting in the queue before execution
# Formula: wt[i] = wt[i-1] + bt[i-1]
# (Each process waits for ALL previous processes to finish)

waiting_time = [0] * n       # First process always waits 0
for i in range(1, n):
    waiting_time[i] = waiting_time[i-1] + burst_time[i-1]

# Example: P1 waits 0, P2 waits until P1 finishes, P3 waits until P1+P2 finish

# --- Calculate Turnaround Time ---
# Turnaround Time = total time from arrival to completion
# Formula: tat[i] = wt[i] + bt[i]

turnaround_time = [0] * n
for i in range(n):
    turnaround_time[i] = waiting_time[i] + burst_time[i]

# --- Display Results ---
print(f"\n{'Process':<10}{'Burst Time':<15}{'Waiting Time':<15}{'Turnaround Time'}")
print("-" * 55)
for i in range(n):
    print(f"P{i+1:<9}{burst_time[i]:<15}{waiting_time[i]:<15}{turnaround_time[i]}")

# --- Averages ---
avg_wt  = sum(waiting_time) / n
avg_tat = sum(turnaround_time) / n
print("-" * 55)
print(f"\nAverage Waiting Time    : {avg_wt:.2f}")
print(f"Average Turnaround Time : {avg_tat:.2f}")