# Shell Scripting Problem List

A structured index of all programming problems in the Shell Scripting curriculum, including variables, operators, conditionals, strings, loops, arrays, functions, and task-specific scripts, complete with clean, reference implementations for each case.

---

## Table of Contents
1. [Variables in Shell Scripting](#1-variables-in-shell-scripting)
2. [Operators in Shell Scripting](#2-operators-in-shell-scripting)
3. [Conditionals in Shell Scripting](#3-conditionals-in-shell-scripting)
4. [Strings in Shell Scripting](#4-strings-in-shell-scripting)
5. [Loops in Shell Scripting](#5-loops-in-shell-scripting)
6. [Arrays in Shell Scripting](#6-arrays-in-shell-scripting)
7. [Functions in Shell Scripting](#7-functions-in-shell-scripting)
8. [Task-Specific Bash Scripts (44 Examples)](#8-task-specific-bash-scripts-44-examples)
   - [Regular Expression Based Scripts](#regular-expression-based-scripts)
   - [File Operations with Shell Scripts](#file-operations-with-shell-scripts)
   - [File Permission Based Shell Scripts](#file-permission-based-shell-scripts)
   - [Network Connection Based Shell Scripts](#network-connection-based-shell-scripts)
   - [Process Management Based Shell Scripts](#process-management-based-shell-scripts)
   - [System Information Based Shell Scripts](#system-information-based-shell-scripts)
   - [Advanced Tasks with Shell Scripts](#advanced-tasks-with-shell-scripts)

---

## 1. Variables in Shell Scripting

### Example 1: Defining Variables in a Bash Script
```bash
#!/bin/bash
name="John Doe"
age=21
echo "Name: $name"
echo "Age: $age"
```

### Example 2: Read, Store and Display User Input using Bash Script
```bash
#!/bin/bash
echo "Enter your name:"
read user_name
echo "Logged in as: $user_name"
```

### Example 3: Read User Input with Prompt Message using Bash Script
```bash
#!/bin/bash
read -p "Enter server address: " server
echo "Connecting to $server..."
```

### Example 4: Concatenating Multiple Variables
```bash
#!/bin/bash
var1="Shell"
var2="Scripting"
combined="$var1 $var2"
echo "Subject: $combined"
```

### Example 5: Passing Values to Variables as Command Line Arguments
```bash
#!/bin/bash
filename=$1
directory=$2
echo "Searching for $filename inside $directory..."
```

### Example 6: Print Environment Variable using Bash Script
```bash
#!/bin/bash
echo "Current OS User: $USER"
echo "User Home Directory: $HOME"
echo "System PATH: $PATH"
```

---

## 2. Operators in Shell Scripting

### Example 1: Adding Two Numbers using Bash Script
```bash
#!/bin/bash
read -p "Num1: " a
read -p "Num2: " b
echo "Sum: $((a + b))"
```

### Example 2: Subtracting Two Numbers using Bash Script
```bash
#!/bin/bash
read -p "Num1: " a
read -p "Num2: " b
echo "Result: $((a - b))"
```

### Example 3: Division of Two Numbers using Bash Script
```bash
#!/bin/bash
read -p "Num1: " a
read -p "Num2: " b
if [ $b -eq 0 ]; then
    echo "Error: Division by zero"
    exit 1
fi
echo "Quotient: $((a / b))"
```

### Example 4: Calculating the Remainder of a Division using Bash Script
```bash
#!/bin/bash
read -p "Num1: " a
read -p "Num2: " b
echo "Remainder: $((a % b))"
```

### Example 5: Generating a Random Number between 1 and 50 Using Bash Script
```bash
#!/bin/bash
# RANDOM generates an integer between 0 and 32767
num=$(( (RANDOM % 50) + 1 ))
echo "Random Number: $num"
```

### Example 6: Generating a Random Number between Two Given Numbers
```bash
#!/bin/bash
read -p "Enter Min: " min
read -p "Enter Max: " max
num=$(( RANDOM % (max - min + 1) + min ))
echo "Generated: $num"
```

### Example 7: Performing Multiple Mathematical Operations in a Script
```bash
#!/bin/bash
a=10; b=5; c=2
res1=$((a + b * c))
res2=$(((a + b) * c))
echo "a + b * c = $res1"
echo "(a + b) * c = $res2"
```

### Example 8: Performs a Bitwise Operation Based on User Input
```bash
#!/bin/bash
read -p "Num1: " a
read -p "Num2: " b
echo "AND: $((a & b))"
echo "OR:  $((a | b))"
echo "XOR: $((a ^ b))"
```

---

## 3. Conditionals in Shell Scripting

### Example 1: Check if a Number is an Even or Odd
```bash
#!/bin/bash
read -p "Number: " n
if [ $((n % 2)) -eq 0 ]; then
    echo "$n is Even"
else
    echo "$n is Odd"
fi
```

### Example 2: Perform an Arithmetic Operation Based on User Input
```bash
#!/bin/bash
read -p "Enter a: " a
read -p "Enter b: " b
read -p "Enter operator (+,-,*,/): " op
case $op in
    +) echo "Result: $((a+b))";;
    -) echo "Result: $((a-b))";;
    \*) echo "Result: $((a*b))";;
    /) echo "Result: $((a/b))";;
    *) echo "Invalid operator";;
esac
```

### Example 3: Performs a Logical Operation Based on User Input
```bash
#!/bin/bash
read -p "Enter Age: " age
read -p "Has ID Card? (y/n): " id
if [ $age -ge 18 ] && [ "$id" = "y" ]; then
    echo "Access Approved"
else
    echo "Access Denied"
fi
```

### Example 4: Check if a Given Input is a Valid Email ID
```bash
#!/bin/bash
read -p "Email: " email
regex="^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,4}$"
if [[ $email =~ $regex ]]; then
    echo "Valid Email Format"
else
    echo "Invalid Email Format"
fi
```

### Example 5: Check if a Given Input is a Valid URL
```bash
#!/bin/bash
read -p "URL: " url
regex="^(https?://)?([a-zA-Z0-9.-]+)\.([a-zA-Z]{2,6})(/[a-zA-Z0-9._%+-]*)*$"
if [[ $url =~ $regex ]]; then
    echo "Valid URL Format"
else
    echo "Invalid URL Format"
fi
```

### Example 6: Check if a Given Number is Positive or Negative
```bash
#!/bin/bash
read -p "Number: " n
if [ $n -gt 0 ]; then
    echo "Positive"
elif [ $n -lt 0 ]; then
    echo "Negative"
else
    echo "Zero"
fi
```

### Example 7: Check if a File is Writable
```bash
#!/bin/bash
read -p "File Path: " f
if [ -w "$f" ]; then
    echo "$f is writable"
else
    echo "$f is not writable"
fi
```

### Example 8: Check if a File Exists or Not
```bash
#!/bin/bash
read -p "File Path: " f
if [ -e "$f" ]; then
    echo "File exists"
else
    echo "File does not exist"
fi
```

### Example 9: Check if a Directory Exists or Not
```bash
#!/bin/bash
read -p "Directory Path: " d
if [ -d "$d" ]; then
    echo "Directory exists"
else
    echo "Directory does not exist"
fi
```

---

## 4. Strings in Shell Scripting

### Example 1: Find the Length of a String
```bash
#!/bin/bash
read -p "String: " s
echo "Length: ${#s}"
```

### Example 2: Check if Two Strings are Equal
```bash
#!/bin/bash
read -p "Str1: " s1
read -p "Str2: " s2
if [ "$s1" = "$s2" ]; then
    echo "Strings match"
else
    echo "Strings mismatch"
fi
```

### Example 3: Convert All Uppercase Letters in a String to Lowercase
```bash
#!/bin/bash
read -p "String: " s
# Use parameter expansion for lowercase conversion
echo "Lowercase: ${s,,}"
```

### Example 4: Remove All Whitespace from a String
```bash
#!/bin/bash
read -p "String: " s
# Replace all spaces with nothing
echo "${s//[[:space:]]/}"
```

### Example 5: Reverse a String
```bash
#!/bin/bash
read -p "String: " s
echo "$s" | rev
```

### Example 6: Reverse a Sentence
```bash
#!/bin/bash
read -p "Sentence: " s
# Print words in reverse order using awk
echo "$s" | awk '{for(i=NF;i>1;i--) printf "%s ",$i; print $1}'
```

### Example 7: Capitalize the First Letter of a Word
```bash
#!/bin/bash
read -p "Word: " w
# Capitalize first letter using parameter expansion
echo "${w^}"
```

### Example 8: Replace a Word in a Sentence
```bash
#!/bin/bash
read -p "Sentence: " s
read -p "Replace: " old
read -p "With: " new
echo "${s//$old/$new}"
```

---

## 5. Loops in Shell Scripting

### Example 1: Print Numbers from 5 to 124
```bash
#!/bin/bash
for ((i=5; i<=124; i++)); do
    echo -n "$i "
done
echo ""
```

### Example 2: Print Even Numbers from 1 to 10
```bash
#!/bin/bash
for ((i=2; i<=10; i+=2)); do
    echo "$i"
done
```

### Example 3: Print the Multiplication Table of a Number
```bash
#!/bin/bash
read -p "Table of: " n
for ((i=1; i<=10; i++)); do
    echo "$n x $i = $((n * i))"
done
```

### Example 4: Calculate the Sum of Digits of a Given Number
```bash
#!/bin/bash
read -p "Number: " n
sum=0
temp=$n
while [ $temp -gt 0 ]; do
    digit=$((temp % 10))
    sum=$((sum + digit))
    temp=$((temp / 10))
done
echo "Sum of digits of $n is: $sum"
```

### Example 5: Calculate the Factorial of a Number
```bash
#!/bin/bash
read -p "Number: " n
fact=1
for ((i=1; i<=n; i++)); do
    fact=$((fact * i))
done
echo "Factorial: $fact"
```

### Example 6: Calculate the Sum of the First "n" Numbers
```bash
#!/bin/bash
read -p "n: " n
sum=0
for ((i=1; i<=n; i++)); do
    sum=$((sum + i))
done
echo "Sum: $sum"
```

---

## 6. Arrays in Shell Scripting

### Example 1: Loop through Array Elements
```bash
#!/bin/bash
arr=(10 20 30 40 50)
for el in "${arr[@]}"; do
    echo "Element: $el"
done
```

### Example 2: Find the Smallest and Largest Elements in an Array
```bash
#!/bin/bash
arr=(5 3 8 1 9 2)
max=${arr[0]}
min=${arr[0]}
for el in "${arr[@]}"; do
    if [ $el -gt $max ]; then max=$el; fi
    if [ $el -lt $min ]; then min=$el; fi
done
echo "Max: $max, Min: $min"
```

### Example 3: Sort an Array of Integers in Ascending Order
```bash
#!/bin/bash
arr=(5 3 8 1 9 2)
n=${#arr[@]}
for ((i=0; i<n; i++)); do
    for ((j=0; j<n-i-1; j++)); do
        if [ ${arr[j]} -gt ${arr[j+1]} ]; then
            temp=${arr[j]}
            arr[j]=${arr[j+1]}
            arr[j+1]=$temp
        fi
    done
done
echo "Sorted array: ${arr[@]}"
```

### Example 4: Remove an Element from an Array
```bash
#!/bin/bash
arr=(10 20 30 40 50)
# Remove index 2 (element 30)
unset 'arr[2]'
# Re-index the array to fill the gap
arr=("${arr[@]}")
echo "After removal: ${arr[@]}"
```

### Example 5: Inserting an Element into an Array
```bash
#!/bin/bash
arr=(10 20 40 50)
# Insert 30 at index 2
arr=( "${arr[@]:0:2}" 30 "${arr[@]:2}" )
echo "After insertion: ${arr[@]}"
```

### Example 6: Slicing an Array using Bash Script
```bash
#!/bin/bash
arr=(10 20 30 40 50 60)
# Slice elements from index 1 to 4 (length 4)
slice=("${arr[@]:1:4}")
echo "Sliced Array: ${slice[@]}"
```

### Example 7: Calculate the Average of an Array of Numbers
```bash
#!/bin/bash
arr=(10 25 35 40)
sum=0
for el in "${arr[@]}"; do
    sum=$((sum + el))
done
avg=$(echo "scale=2; $sum / ${#arr[@]}" | bc)
echo "Average: $avg"
```

### Example 8: Find the Length of an Array
```bash
#!/bin/bash
arr=(10 20 30 40 50)
echo "Length of Array: ${#arr[@]}"
```

---

## 7. Functions in Shell Scripting

### Example 1: Check if a String is a Palindrome
```bash
#!/bin/bash
is_palindrome() {
    local s=$1
    local rev=$(echo "$s" | rev)
    if [ "$s" = "$rev" ]; then
        echo "$s is a palindrome"
    else
        echo "$s is not a palindrome"
    fi
}
is_palindrome "madam"
```

### Example 2: Check if a Number is Prime
```bash
#!/bin/bash
check_prime() {
    local n=$1
    if [ $n -lt 2 ]; then echo "Not Prime"; return; fi
    for ((i=2; i*i<=n; i++)); do
        if [ $((n % i)) -eq 0 ]; then
            echo "Not Prime"
            return
        fi
    done
    echo "Prime"
}
check_prime 29
```

### Example 3: Convert Fahrenheit to Celsius
```bash
#!/bin/bash
f_to_c() {
    local f=$1
    local c=$(echo "scale=2; ($f - 32) * 5 / 9" | bc)
    echo "$c"
}
temp_c=$(f_to_c 98.6)
echo "Fahrenheit 98.6 to Celsius: $temp_c"
```

### Example 4: Calculate the Area of a Rectangle
```bash
#!/bin/bash
calc_rect_area() {
    local len=$1
    local width=$2
    echo $((len * width))
}
area=$(calc_rect_area 10 5)
echo "Rectangle Area: $area"
```

### Example 5: Calculate the Area of a Circle
```bash
#!/bin/bash
calc_circle_area() {
    local r=$1
    # area = pi * r^2
    echo "scale=4; 3.14159 * $r * $r" | bc
}
area=$(calc_circle_area 5)
echo "Circle Area: $area"
```

### Example 6: Grading System
```bash
#!/bin/bash
grade_system() {
    local score=$1
    if [ $score -ge 80 ]; then echo "A+";
    elif [ $score -ge 70 ]; then echo "A";
    elif [ $score -ge 60 ]; then echo "B";
    elif [ $score -ge 50 ]; then echo "C";
    else echo "F"; fi
}
grade=$(grade_system 75)
echo "Grade: $grade"
```

---

## 8. Task-Specific Bash Scripts (44 Examples)

### Regular Expression Based Scripts

#### 1. Search for a Pattern inside a File
```bash
#!/bin/bash
read -p "Enter Pattern: " pattern
read -p "Enter File: " file
if grep -q "$pattern" "$file"; then
    echo "Pattern found!"
    grep -n "$pattern" "$file"
else
    echo "Pattern not found."
fi
```

#### 2. Replace a Pattern in a File
```bash
#!/bin/bash
read -p "Old Pattern: " old
read -p "New Pattern: " new
read -p "File: " file
# Modifies file in-place
sed -i "s/$old/$new/g" "$file"
echo "Replacement completed."
```

---

### File Operations with Shell Scripts

#### 3. Take Multiple Filenames and Prints their Contents
```bash
#!/bin/bash
for file in "$@"; do
    if [ -f "$file" ]; then
        echo "=== Content of $file ==="
        cat "$file"
        echo ""
    else
        echo "$file is not a valid file."
    fi
done
```

#### 4. Copy a File to a New Location
```bash
#!/bin/bash
src=$1
dest=$2
if [ -f "$src" ]; then
    cp "$src" "$dest"
    echo "Copied successfully to $dest"
else
    echo "Source file $src not found"
fi
```

#### 5. Create a New File and Write Text Inside
```bash
#!/bin/bash
read -p "Enter File Name: " filename
read -p "Enter Text: " text
echo "$text" > "$filename"
echo "File created successfully."
```

#### 6. Compare the Contents of Two Given Files
```bash
#!/bin/bash
file1=$1
file2=$2
if diff "$file1" "$file2" > /dev/null; then
    echo "Files are identical."
else
    echo "Files differ."
fi
```

#### 7. Delete a Given File If It Exists
```bash
#!/bin/bash
read -p "File to delete: " file
if [ -f "$file" ]; then
    rm "$file"
    echo "$file deleted."
else
    echo "File not found."
fi
```

#### 8. Renames a File from Script
```bash
#!/bin/bash
read -p "Current name: " old
read -p "New name: " new
if [ -f "$old" ]; then
    mv "$old" "$new"
    echo "Renamed to $new"
else
    echo "$old does not exist."
fi
```

---

### File Permission Based Shell Scripts

#### 9. Check the Permissions of a file
```bash
#!/bin/bash
read -p "Enter File: " file
if [ -e "$file" ]; then
    ls -l "$file"
else
    echo "File not found."
fi
```

#### 10. Sets the Permissions of a Directory for the Owner
```bash
#!/bin/bash
read -p "Enter Directory: " dir
# Sets read, write, execute permissions for owner only (rwx------)
chmod 700 "$dir"
echo "Permissions set to 700 for $dir"
```

#### 11. Change the File Owner
```bash
#!/bin/bash
read -p "File: " file
read -p "New Owner: " owner
sudo chown "$owner" "$file"
echo "Owner of $file changed to $owner."
```

#### 12. Change the Overall Permissions of a File
```bash
#!/bin/bash
read -p "File: " file
read -p "Permission Mode (e.g. 755): " mode
chmod "$mode" "$file"
echo "Permissions changed."
```

---

### Network Connection Based Shell Scripts

#### 13. Check a Remote Host for its Availability
```bash
#!/bin/bash
host="google.com"
# Sends 1 ping packet with 2 second timeout
if ping -c 1 -W 2 "$host" > /dev/null; then
    echo "$host is reachable"
else
    echo "$host is offline"
fi
```

#### 14. Test if a Remote Port is Open
```bash
#!/bin/bash
read -p "Host: " host
read -p "Port: " port
if nc -z -v -w5 "$host" "$port" > /dev/null 2>&1; then
    echo "Port $port is open on $host"
else
    echo "Port $port is closed"
fi
```

#### 15. Checking Network Connectivity
```bash
#!/bin/bash
if ping -c 1 8.8.8.8 > /dev/null; then
    echo "Internet status: Connected"
else
    echo "Internet status: Disconnected"
fi
```

#### 16. Automating Network Configuration
```bash
#!/bin/bash
# Assign static IP to interface (requires root permissions)
interface="eth0"
ip="192.168.1.50/24"
gateway="192.168.1.1"
sudo ip addr add "$ip" dev "$interface"
sudo ip link set "$interface" up
sudo ip route add default via "$gateway"
echo "Network configuration configured for $interface."
```

#### 17. Process Management: Check if a Process is running
```bash
#!/bin/bash
read -p "Process Name: " proc
if pgrep "$proc" > /dev/null; then
    echo "$proc is running (PID: $(pgrep "$proc" | xargs))"
else
    echo "$proc is not running."
fi
```

---

### Process Management Based Shell Scripts

#### 18. Start a Process if It's Not Already Running
```bash
#!/bin/bash
proc="nginx"
if ! pgrep "$proc" > /dev/null; then
    sudo systemctl start "$proc"
    echo "$proc started."
else
    echo "$proc is already running."
fi
```

#### 19. Stop a Running Process
```bash
#!/bin/bash
read -p "Process to stop: " proc
if pkill "$proc"; then
    echo "$proc stopped successfully."
else
    echo "Could not stop $proc (process might not be running)."
fi
```

#### 20. Restart a Running process
```bash
#!/bin/bash
read -p "Service to restart: " service
sudo systemctl restart "$service"
echo "$service restarted."
```

#### 21. Monitor a Process and Restart It If Crashes
```bash
#!/bin/bash
proc="cron"
while true; do
    if ! pgrep "$proc" > /dev/null; then
        echo "$proc crashed! Restarting..."
        sudo systemctl start "$proc"
    fi
    sleep 5
done
```

#### 22. Display the Top 10 CPU-Consuming Processes
```bash
#!/bin/bash
ps -eo pid,ppid,cmd,%cpu --sort=-%cpu | head -n 11
```

#### 23. Display the Top 10 Memory-Consuming Processes
```bash
#!/bin/bash
ps -eo pid,ppid,cmd,%mem --sort=-%mem | head -n 11
```

#### 24. Kill Processes of a Specific User
```bash
#!/bin/bash
read -p "User name: " target_user
sudo pkill -u "$target_user"
echo "All processes belonging to user $target_user terminated."
```

#### 25. Kill All Processes that are Consuming More Than a Certain Amount of CPU
```bash
#!/bin/bash
threshold=80.0
# Reads PID and CPU percentage of processes
ps -eo pid,%cpu --no-headers | while read pid cpu; do
    # Perform floating point check using bc
    if (( $(echo "$cpu > $threshold" | bc -l) )); then
        echo "Killing PID $pid (CPU usage: $cpu%)"
        kill -9 "$pid"
    fi
done
```

#### 26. Kill All Processes that are Consuming More Than a Certain Amount of Memory
```bash
#!/bin/bash
threshold=70.0
ps -eo pid,%mem --no-headers | while read pid mem; do
    if (( $(echo "$mem > $threshold" | bc -l) )); then
        echo "Killing PID $pid (Memory usage: $mem%)"
        kill -9 "$pid"
    fi
done
```

---

### System Information Based Shell Scripts

#### 27. Check the Number of Logged-in Users
```bash
#!/bin/bash
users_count=$(who | wc -l)
echo "Number of users currently logged in: $users_count"
```

#### 28. Check the Operating System Information
```bash
#!/bin/bash
echo "=== OS Details ==="
uname -a
if [ -f /etc/os-release ]; then
    cat /etc/os-release | grep "PRETTY_NAME"
fi
```

#### 29. Check the System’s Memory Usage
```bash
#!/bin/bash
free -h
```

#### 30. Check the System’s Disk Usage
```bash
#!/bin/bash
df -h
```

#### 31. Check the System’s Network Information
```bash
#!/bin/bash
ip addr show
```

#### 32. Check the Uptime
```bash
#!/bin/bash
uptime
```

#### 33. Check the System Load Average
```bash
#!/bin/bash
echo "Load Average: $(uptime | awk -F'load average:' '{ print $2 }')"
```

#### 34. Check the System Architecture
```bash
#!/bin/bash
echo "CPU Architecture: $(uname -m)"
```

#### 35. Count the Number of Files in the System
```bash
#!/bin/bash
read -p "Enter directory to scan: " dir
file_count=$(find "$dir" -type f | wc -l)
echo "Total files in $dir: $file_count"
```

---

### Advanced Tasks with Shell Scripts

#### 36. Automated Backup
```bash
#!/bin/bash
src="/home/user/documents"
dest="/backup"
backup_name="backup_$(date +%Y%m%d_%H%M%S).tar.gz"

tar -czf "$dest/$backup_name" "$src"
echo "Backup of $src completed successfully at $dest/$backup_name"
```

#### 37. Generate Alert if Disk Space Usage Goes Over a Threshold
```bash
#!/bin/bash
threshold=90
# Check root partition usage
usage=$(df / | grep / | awk '{ print $5 }' | sed 's/%//g')
if [ "$usage" -gt "$threshold" ]; then
    echo "ALERT: Disk usage is critical at ${usage}%" | mail -s "Disk Alert" admin@example.com
fi
```

#### 38. Create a New User and Add to Sudo Group
```bash
#!/bin/bash
read -p "Enter new username: " username
sudo useradd -m "$username"
sudo passwd "$username"
sudo usermod -aG sudo "$username"
echo "User $username created and added to sudo group."
```

#### 39. Monitor Network traffic
```bash
#!/bin/bash
interface="eth0"
echo "Monitoring traffic on interface $interface (Press CTRL+C to stop)..."
sar -n DEV 1 | grep "$interface"
```

#### 40. Monitor CPU and Memory Usage
```bash
#!/bin/bash
while true; do
    clear
    echo "=== CPU & Memory Monitor ==="
    mpstat 1 1 | tail -n 1 | awk '{print "CPU Usage: " 100 - $NF "%"}'
    free -m | awk 'NR==2{printf "Memory Usage: %s/%sMB (%.2f%%)\n", $3,$2,$3*100/$2 }'
    sleep 2
done
```

#### 41. Creating a Script and Adding It to PATH
```bash
#!/bin/bash
script_name=$1
# Copy script to /usr/local/bin to make it globally accessible
if [ -f "$script_name" ]; then
    sudo cp "$script_name" /usr/local/bin/
    sudo chmod +x "/usr/local/bin/$script_name"
    echo "$script_name is now in your PATH."
else
    echo "Script file not found."
fi
```

#### 42. Running a Command at Regular Intervals
```bash
#!/bin/bash
read -p "Enter command to run: " cmd
read -p "Interval in seconds: " interval
while true; do
    eval "$cmd"
    sleep "$interval"
done
```

#### 43. Downloading Files from a List of URLs
```bash
#!/bin/bash
url_list="urls.txt"
if [ -f "$url_list" ]; then
    while read -r url; do
        if [ ! -z "$url" ]; then
            echo "Downloading $url..."
            wget -q "$url"
        fi
    done < "$url_list"
    echo "All downloads completed."
else
    echo "URL list file not found."
fi
```

#### 44. Organizes Files in a Directory Based on Their File Types
```bash
#!/bin/bash
read -p "Directory to organize: " dir
if [ -d "$dir" ]; then
    cd "$dir" || exit
    for file in *; do
        if [ -f "$file" ]; then
            # Extract extension
            ext="${file##*.}"
            if [ "$ext" = "$file" ]; then
                ext="no_extension"
            fi
            mkdir -p "$ext"
            mv "$file" "$ext/"
        fi
    done
    echo "Directory organized successfully."
else
    echo "Invalid directory."
fi
```
