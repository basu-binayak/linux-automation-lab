#! /bin/bash

# Print a multiplication tables for n numbers 

read -p "Enter a single digit number :" num

if [[ ! "$num" =~ ^[0-9]$ ]]; then
  echo "invalid input"
  exit 1
fi

for (( i=1; i<=num; i++ )); do
 for j in {1..10}; do
  printf "%4d" "$((i*j))"
 done
 printf "\n"
done
