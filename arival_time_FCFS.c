#include <stdio.h>

int main() {
    int n, i, j;
    
    printf("Enter number of processes: ");
    scanf("%d", &n);
    
    int pid[n], at[n], bt[n];
    int ct[n], wt[n], tat[n];
    int temp_at, temp_bt, temp_pid;
    
    // Input
    printf("\nEnter Arrival Time and Burst Time:\n");
    for(i = 0; i < n; i++) {
        pid[i] = i + 1;
        printf("P%d Arrival Time: ", i+1);
        scanf("%d", &at[i]);
        printf("P%d Burst Time  : ", i+1);
        scanf("%d", &bt[i]);
    }
    
    // ============================================
    // Sort by Arrival Time (Bubble Sort)
    // ============================================
    for(i = 0; i < n-1; i++) {
        for(j = 0; j < n-i-1; j++) {
            if(at[j] > at[j+1]) {
                // Swap arrival time
                temp_at   = at[j];
                at[j]     = at[j+1];
                at[j+1]   = temp_at;
                
                // Swap burst time
                temp_bt   = bt[j];
                bt[j]     = bt[j+1];
                bt[j+1]   = temp_bt;
                
                // Swap process id
                temp_pid  = pid[j];
                pid[j]    = pid[j+1];
                pid[j+1]  = temp_pid;
            }
        }
    }
    
    // ============================================
    // Calculate Completion Time (CT)
    // ============================================
    for(i = 0; i < n; i++) {
        if(i == 0) {
            // First process starts at its arrival time
            ct[0] = at[0] + bt[0];
        } else {
            if(ct[i-1] >= at[i]) {
                // CPU busy — process waits
                ct[i] = ct[i-1] + bt[i];
            } else {
                // CPU idle — process starts at arrival
                ct[i] = at[i] + bt[i];
            }
        }
    }
    
    // ============================================
    // Calculate TAT and WT
    // ============================================
    // TAT = CT - AT
    // WT  = TAT - BT
    
    float total_wt = 0, total_tat = 0;
    
    for(i = 0; i < n; i++) {
        tat[i] = ct[i] - at[i];
        wt[i]  = tat[i] - bt[i];
        
        total_wt  += wt[i];
        total_tat += tat[i];
    }
    
    // ============================================
    // Display Results
    // ============================================
    printf("\n-----------------------------------------------------------\n");
    printf("Process\tArrival\tBurst\tCompletion\tWT\tTAT\n");
    printf("-----------------------------------------------------------\n");
    
    for(i = 0; i < n; i++) {
        printf("P%d\t%d\t%d\t%d\t\t%d\t%d\n",
               pid[i], at[i], bt[i], ct[i], wt[i], tat[i]);
    }
    
    printf("-----------------------------------------------------------\n");
    printf("\nAverage Waiting Time    : %.2f\n", total_wt  / n);
    printf("Average Turnaround Time : %.2f\n", total_tat / n);
    
    return 0;
}