# Bash Scripting Practice

Beginner-friendly solutions for OS lab exam practice.

---

## Table of Contents
1. [Calculator (using if-else)](#1-calculator-using-if-else)
2. [Sort an Array in Ascending Order](#2-sort-an-array-in-ascending-order)
3. [Fahrenheit to Celsius](#3-fahrenheit-to-celsius)
4. [Check if a File Exists (and its type)](#4-check-if-a-file-exists-and-its-type)
5. [Check if a Number is Prime](#5-check-if-a-number-is-prime)
6. [Factorial of a Number](#6-factorial-of-a-number)
7. [Reverse a String (without using rev)](#7-reverse-a-string-without-using-rev)
8. [Check if a String is a Palindrome](#8-check-if-a-string-is-a-palindrome)
9. [Find Largest and Smallest Number in an Array](#9-find-largest-and-smallest-number-in-an-array)
10. [Count Vowels in a String](#10-count-vowels-in-a-string)
11. [Check File Permissions (read, write, execute)](#11-check-file-permissions-read-write-execute)
12. [Fibonacci Series up to n Terms](#12-fibonacci-series-up-to-n-terms)
13. [Celsius to Fahrenheit](#13-celsius-to-fahrenheit)
14. [Quick Tips for the Exam](#quick-tips-for-the-exam)

---

## 1. Calculator (using if-else)

```bash
#!/bin/bash

echo "Enter first number:"
read a

echo "Enter operator (+, -, *, /):"
read op

echo "Enter second number:"
read b

if [ "$op" = "+" ]; then
    result=$((a + b))
elif [ "$op" = "-" ]; then
    result=$((a - b))
elif [ "$op" = "*" ]; then
    result=$((a * b))
elif [ "$op" = "/" ]; then
    if [ "$b" -eq 0 ]; then
        echo "Error: cannot divide by zero"
        exit 1
    fi
    result=$((a / b))
else
    echo "Invalid operator"
    exit 1
fi

echo "Result = $result"
```

---

## 2. Sort an Array in Ascending Order

```bash
#!/bin/bash

arr=(5 3 8 1 9 2)
n=6

# Bubble sort: repeatedly compare neighbors and swap if out of order
for ((i=0; i<n; i++))
do
    for ((j=0; j<n-1; j++))
    do
        if [ ${arr[j]} -gt ${arr[j+1]} ]; then
            # swap
            temp=${arr[j]}
            arr[j]=${arr[j+1]}
            arr[j+1]=$temp
        fi
    done
done

echo "Sorted array:"
echo "${arr[@]}"
```

---

## 3. Fahrenheit to Celsius

```bash
#!/bin/bash

echo "Enter temperature in Fahrenheit:"
read f

c=$(echo "scale=2; ($f - 32) * 5 / 9" | bc)

echo "Temperature in Celsius = $c"
```

---

## 4. Check if a File Exists (and its type)

```bash
#!/bin/bash

echo "Enter file path:"
read file

if [ -e "$file" ]; then
    if [ -f "$file" ]; then
        echo "It is a regular file."
    elif [ -d "$file" ]; then
        echo "It is a directory."
    else
        echo "It exists but is some other type."
    fi
else
    echo "File does not exist."
fi
```

---

## 5. Check if a Number is Prime

```bash
#!/bin/bash

echo "Enter a number:"
read n

is_prime=1    # assume it's prime first (1 = true, 0 = false)

if [ "$n" -lt 2 ]; then
    is_prime=0
else
    for ((i=2; i<n; i++))
    do
        if [ $((n % i)) -eq 0 ]; then
            is_prime=0
            break
        fi
    done
fi

if [ "$is_prime" -eq 1 ]; then
    echo "$n is prime"
else
    echo "$n is not prime"
fi
```

---

## 6. Factorial of a Number

```bash
#!/bin/bash

echo "Enter a number:"
read n

fact=1

for ((i=1; i<=n; i++))
do
    fact=$((fact * i))
done

echo "Factorial of $n = $fact"
```

---

## 7. Reverse a String (without using rev)

```bash
#!/bin/bash

echo "Enter a string:"
read str

length=${#str}
reversed=""

# go from last character to first
for ((i=length-1; i>=0; i--))
do
    reversed="$reversed${str:i:1}"
done

echo "Reversed string: $reversed"
```

---

## 8. Check if a String is a Palindrome

```bash
#!/bin/bash

echo "Enter a string:"
read str

length=${#str}
reversed=""

for ((i=length-1; i>=0; i--))
do
    reversed="$reversed${str:i:1}"
done

if [ "$str" = "$reversed" ]; then
    echo "$str is a palindrome"
else
    echo "$str is not a palindrome"
fi
```

---

## 9. Find Largest and Smallest Number in an Array

```bash
#!/bin/bash

arr=(5 3 8 1 9 2)
n=6

max=${arr[0]}
min=${arr[0]}

for ((i=1; i<n; i++))
do
    if [ ${arr[i]} -gt $max ]; then
        max=${arr[i]}
    fi
    
    if [ ${arr[i]} -lt $min ]; then
        min=${arr[i]}
    fi
done

echo "Largest number: $max"
echo "Smallest number: $min"
```

---

## 10. Count Vowels in a String

```bash
#!/bin/bash

echo "Enter a string:"
read str

length=${#str}
count=0

for ((i=0; i<length; i++))
do
    ch=${str:i:1}
    if [ "$ch" = "a" ] || [ "$ch" = "e" ] || [ "$ch" = "i" ] || [ "$ch" = "o" ] || [ "$ch" = "u" ]; then
        count=$((count + 1))
    fi
done

echo "Number of vowels: $count"
```

---

## 11. Check File Permissions (read, write, execute)

```bash
#!/bin/bash

echo "Enter file path:"
read file

if [ -e "$file" ]; then
    if [ -r "$file" ]; then
        echo "Read permission: yes"
    else
        echo "Read permission: no"
    fi
    
    if [ -w "$file" ]; then
        echo "Write permission: yes"
    else
        echo "Write permission: no"
    fi
    
    if [ -x "$file" ]; then
        echo "Execute permission: yes"
    else
        echo "Execute permission: no"
    fi
else
    echo "File does not exist."
fi
```

---

## 12. Fibonacci Series up to n Terms

```bash
#!/bin/bash

echo "Enter number of terms:"
read n

a=0
b=1

echo "Fibonacci series:"
for ((i=1; i<=n; i++))
do
    echo -n "$a "
    next=$((a + b))
    a=$b
    b=$next
done
echo ""
```

---

## 13. Celsius to Fahrenheit

```bash
#!/bin/bash

echo "Enter temperature in Celsius:"
read c

f=$(echo "scale=2; ($c * 9 / 5) + 32" | bc)

echo "Temperature in Fahrenheit = $f"
```

---

## Quick Tips for the Exam

* `read -p "Enter a number: " n` lets you combine the prompt and input into a single line.
* `$((...))` is used for whole-number (integer) math. It cannot handle decimals.
* For decimal math (like temperature conversion), pipe the expression into `bc`, e.g. `echo "scale=2; (5+3)/2" | bc`.
* `${str:i:1}` extracts a single character from a string starting at position `i` (0-indexed).
* `${#str}` gives the length of a string.
* `${#arr[@]}` gives the number of elements in an array.
* Always add `#!/bin/bash` as the first line of every script.
* Use `[ -e file ]` to check existence, `-f` for regular file, `-d` for directory, and `-r/-w/-x` for permissions.
