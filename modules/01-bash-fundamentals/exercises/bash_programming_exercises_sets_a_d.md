# Bash Programming Exercises — Solutions (Sets A–D)

A complete set of Bash scripts solving all 30 problems across basic programming, conditionals, loops, arrays, and functions.

> **Note:** Programs involving floating-point arithmetic use `bc` (standard on most Linux systems). Run any script with `bash script.sh` or `chmod +x script.sh && ./script.sh`.

---

## Exercise Set A — Basic Programming

### 1. Print your name, course, and university
```bash
#!/usr/bin/env bash

name="Your Name"
course="B.Tech in Computer Science"
university="Your University"

echo "Name:       $name"
echo "Course:     $course"
echo "University: $university"
```

### 2. Read two numbers and calculate their sum, difference, product, and quotient
```bash
#!/usr/bin/env bash

read -r -p "Enter first number: " a
read -r -p "Enter second number: " b

echo "Sum:        $((a + b))"
echo "Difference: $((a - b))"
echo "Product:    $((a * b))"

if (( b == 0 )); then
  echo "Quotient:   Undefined (division by zero)"
else
  quotient=$(echo "scale=2; $a / $b" | bc)
  echo "Quotient:   $quotient"
fi
```

### 3. Calculate the area and circumference of a circle
```bash
#!/usr/bin/env bash

read -r -p "Enter radius: " r
pi=3.14159

area=$(echo "scale=2; $pi * $r * $r" | bc)
circumference=$(echo "scale=2; 2 * $pi * $r" | bc)

echo "Area:          $area"
echo "Circumference: $circumference"
```

### 4. Convert Celsius to Fahrenheit
```bash
#!/usr/bin/env bash

read -r -p "Enter temperature in Celsius: " c

f=$(echo "scale=2; ($c * 9 / 5) + 32" | bc)
echo "$c °C = $f °F"
```

### 5. Swap two variables
```bash
#!/usr/bin/env bash

read -r -p "Enter a: " a
read -r -p "Enter b: " b

echo "Before swap: a=$a, b=$b"

temp="$a"
a="$b"
b="$temp"

echo "After swap:  a=$a, b=$b"
```

---

## Exercise Set B — Conditional Statements

### 6. Check whether a number is positive, negative, or zero
```bash
#!/usr/bin/env bash

read -r -p "Enter a number: " n

if (( n > 0 )); then
  echo "$n is positive"
elif (( n < 0 )); then
  echo "$n is negative"
else
  echo "The number is zero"
fi
```

### 7. Check whether a number is even or odd
```bash
#!/usr/bin/env bash

read -r -p "Enter an integer: " n

if (( n % 2 == 0 )); then
  echo "$n is even"
else
  echo "$n is odd"
fi
```

### 8. Find the largest among three numbers
```bash
#!/usr/bin/env bash

read -r -p "Enter three numbers separated by spaces: " a b c

if (( a >= b && a >= c )); then
  largest=$a
elif (( b >= a && b >= c )); then
  largest=$b
else
  largest=$c
fi

echo "Largest: $largest"
```

### 9. Check whether a year is a leap year
```bash
#!/usr/bin/env bash

read -r -p "Enter a year: " y

if (( (y % 4 == 0 && y % 100 != 0) || (y % 400 == 0) )); then
  echo "$y is a leap year"
else
  echo "$y is not a leap year"
fi
```

### 10. Build a simple calculator using `case`
```bash
#!/usr/bin/env bash

read -r -p "Enter first number: " a
read -r -p "Enter operator (+, -, *, /): " op
read -r -p "Enter second number: " b

case "$op" in
  +) echo "Result: $((a + b))" ;;
  -) echo "Result: $((a - b))" ;;
  \*) echo "Result: $((a * b))" ;;
  /)
    if (( b == 0 )); then
      echo "Error: division by zero"
    else
      echo "Result: $(echo "scale=2; $a / $b" | bc)"
    fi
    ;;
  *) echo "Invalid operator" ;;
esac
```

---

## Exercise Set C — Loops and Mathematical Problems

### 11. Print numbers from 1 to N
```bash
#!/usr/bin/env bash

read -r -p "Enter N: " n

for ((i = 1; i <= n; i++)); do
  echo "$i"
done
```

### 12. Calculate the sum of the first N natural numbers
```bash
#!/usr/bin/env bash

read -r -p "Enter N: " n

sum=0
for ((i = 1; i <= n; i++)); do
  ((sum += i))
done

echo "Sum of first $n natural numbers: $sum"
```

### 13. Calculate factorial of a number
```bash
#!/usr/bin/env bash

read -r -p "Enter a non-negative integer: " n

if (( n < 0 )); then
  echo "Factorial is not defined for negative numbers"
  exit 1
fi

fact=1
for ((i = 2; i <= n; i++)); do
  ((fact *= i))
done

echo "$n! = $fact"
```

### 14. Generate the Fibonacci sequence
```bash
#!/usr/bin/env bash

read -r -p "Enter number of terms: " n

a=0
b=1
for ((i = 0; i < n; i++)); do
  printf "%d " "$a"
  next=$((a + b))
  a=$b
  b=$next
done
printf "\n"
```

### 15. Check whether a number is prime
```bash
#!/usr/bin/env bash

read -r -p "Enter an integer: " n

if (( n < 2 )); then
  echo "$n is not prime"
  exit 0
fi

is_prime=1
for ((i = 2; i * i <= n; i++)); do
  if (( n % i == 0 )); then
    is_prime=0
    break
  fi
done

if (( is_prime )); then
  echo "$n is prime"
else
  echo "$n is not prime"
fi
```

### 16. Find the GCD of two numbers
```bash
#!/usr/bin/env bash

read -r -p "Enter two positive integers: " a b

x=${a#-}
y=${b#-}

while (( y != 0 )); do
  temp=$y
  y=$((x % y))
  x=$temp
done

echo "GCD($a, $b) = $x"
```

### 17. Reverse the digits of a number
```bash
#!/usr/bin/env bash

read -r -p "Enter an integer: " n

sign=""
if (( n < 0 )); then
  sign="-"
  n=$(( -n ))
fi

rev=0
while (( n > 0 )); do
  digit=$((n % 10))
  rev=$((rev * 10 + digit))
  n=$((n / 10))
done

echo "Reversed: ${sign}${rev}"
```

### 18. Check whether a number is a palindrome
```bash
#!/usr/bin/env bash

read -r -p "Enter a non-negative integer: " n

original=$n
rev=0
while (( n > 0 )); do
  rev=$((rev * 10 + n % 10))
  n=$((n / 10))
done

if (( original == rev )); then
  echo "$original is a palindrome"
else
  echo "$original is not a palindrome"
fi
```

### 19. Print multiplication tables
```bash
#!/usr/bin/env bash

read -r -p "Enter a number for its table: " num

for ((i = 1; i <= 10; i++)); do
  printf "%d x %2d = %d\n" "$num" "$i" "$((num * i))"
done
```

### 20. Generate star patterns using nested loops
```bash
#!/usr/bin/env bash

read -r -p "Enter number of rows: " rows

echo "--- Right Triangle ---"
for ((i = 1; i <= rows; i++)); do
  for ((j = 1; j <= i; j++)); do
    printf "* "
  done
  printf "\n"
done

echo "--- Pyramid ---"
for ((i = 1; i <= rows; i++)); do
  for ((s = rows - i; s > 0; s--)); do
    printf " "
  done
  for ((j = 1; j <= 2 * i - 1; j++)); do
    printf "*"
  done
  printf "\n"
done
```

---

## Exercise Set D — Arrays and Functions

### 21. Read N integers into an array and calculate their sum
```bash
#!/usr/bin/env bash

read -r -p "Enter number of elements (N): " n
arr=()
sum=0

for ((i = 0; i < n; i++)); do
  read -r -p "Element $((i + 1)): " val
  arr+=("$val")
  ((sum += val))
done

echo "Array: ${arr[*]}"
echo "Sum:   $sum"
```

### 22. Find the minimum and maximum array elements
```bash
#!/usr/bin/env bash

read -ra arr -p "Enter integers separated by spaces: "

if (( ${#arr[@]} == 0 )); then
  echo "Array is empty"
  exit 1
fi

min=${arr[0]}
max=${arr[0]}

for x in "${arr[@]}"; do
  (( x < min )) && min=$x
  (( x > max )) && max=$x
done

echo "Minimum: $min"
echo "Maximum: $max"
```

### 23. Calculate the average of array elements
```bash
#!/usr/bin/env bash

read -ra arr -p "Enter integers separated by spaces: "

n=${#arr[@]}
if (( n == 0 )); then
  echo "Array is empty"
  exit 1
fi

sum=0
for x in "${arr[@]}"; do
  ((sum += x))
done

avg=$(echo "scale=2; $sum / $n" | bc)
echo "Average: $avg"
```

### 24. Reverse an array
```bash
#!/usr/bin/env bash

read -ra arr -p "Enter elements separated by spaces: "

rev=()
for ((i = ${#arr[@]} - 1; i >= 0; i--)); do
  rev+=("${arr[i]}")
done

echo "Original: ${arr[*]}"
echo "Reversed: ${rev[*]}"
```

### 25. Sort an array using bubble sort
```bash
#!/usr/bin/env bash

read -ra arr -p "Enter integers separated by spaces: "

n=${#arr[@]}
for ((i = 0; i < n - 1; i++)); do
  for ((j = 0; j < n - i - 1; j++)); do
    if (( arr[j] > arr[j + 1] )); then
      temp=${arr[j]}
      arr[j]=${arr[j + 1]}
      arr[j + 1]=$temp
    fi
  done
done

echo "Sorted: ${arr[*]}"
```

### 26. Find the second-largest element
```bash
#!/usr/bin/env bash

read -ra arr -p "Enter integers separated by spaces: "

if (( ${#arr[@]} < 2 )); then
  echo "Need at least two elements"
  exit 1
fi

max=""
second=""

for x in "${arr[@]}"; do
  if [[ -z "$max" ]] || (( x > max )); then
    second=$max
    max=$x
  elif (( x != max )) && { [[ -z "$second" ]] || (( x > second )); }; then
    second=$x
  fi
done

if [[ -z "$second" ]]; then
  echo "No distinct second-largest element"
else
  echo "Second largest: $second"
fi
```

### 27. Implement factorial using a function
```bash
#!/usr/bin/env bash

factorial() {
  local n=$1
  local fact=1
  for ((i = 2; i <= n; i++)); do
    ((fact *= i))
  done
  echo "$fact"
}

read -r -p "Enter a non-negative integer: " num
if (( num < 0 )); then
  echo "Factorial is not defined for negative numbers"
  exit 1
fi

echo "$num! = $(factorial "$num")"
```

### 28. Implement GCD using a function
```bash
#!/usr/bin/env bash

gcd() {
  local a=${1#-}
  local b=${2#-}
  local temp
  while (( b != 0 )); do
    temp=$b
    b=$((a % b))
    a=$temp
  done
  echo "$a"
}

read -r -p "Enter two integers: " x y
echo "GCD($x, $y) = $(gcd "$x" "$y")"
```

### 29. Write a function to check prime numbers
```bash
#!/usr/bin/env bash

is_prime() {
  local n=$1
  (( n < 2 )) && return 1
  for ((i = 2; i * i <= n; i++)); do
    (( n % i == 0 )) && return 1
  done
  return 0
}

read -r -p "Enter an integer: " num
if is_prime "$num"; then
  echo "$num is prime"
else
  echo "$num is not prime"
fi
```

### 30. Create a menu-driven mathematical utility program
```bash
#!/usr/bin/env bash

factorial() {
  local n=$1 f=1
  for ((i = 2; i <= n; i++)); do
    ((f *= i))
  done
  echo "$f"
}

gcd() {
  local a=${1#-} b=${2#-} t
  while (( b != 0 )); do
    t=$b
    b=$((a % b))
    a=$t
  done
  echo "$a"
}

is_prime() {
  local n=$1
  (( n < 2 )) && return 1
  for ((i = 2; i * i <= n; i++)); do
    (( n % i == 0 )) && return 1
  done
  return 0
}

while true; do
  echo ""
  echo "=== Mathematical Utility Menu ==="
  echo "1. Factorial"
  echo "2. GCD of two numbers"
  echo "3. Check Prime"
  echo "4. Reverse a number"
  echo "5. Exit"
  read -r -p "Choose an option [1-5]: " choice

  case "$choice" in
    1)
      read -r -p "Enter non-negative integer: " n
      echo "$n! = $(factorial "$n")"
      ;;
    2)
      read -r -p "Enter two integers: " a b
      echo "GCD($a, $b) = $(gcd "$a" "$b")"
      ;;
    3)
      read -r -p "Enter integer: " n
      if is_prime "$n"; then
        echo "$n is prime"
      else
        echo "$n is not prime"
      fi
      ;;
    4)
      read -r -p "Enter non-negative integer: " n
      rev=0
      temp=$n
      while (( temp > 0 )); do
        rev=$((rev * 10 + temp % 10))
        temp=$((temp / 10))
      done
      echo "Reversed: $rev"
      ;;
    5)
      echo "Goodbye!"
      break
      ;;
    *)
      echo "Invalid choice. Please enter 1-5."
      ;;
  esac
done
```