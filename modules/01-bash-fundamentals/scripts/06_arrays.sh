#! /usr/bin/env bash

read -ra arr -p "Enter number seperated by spaces: "

sum=0
for n in "${arr[@]}"; do
 # Note that : "${arr[@]}" Expands every element safely (even if empty).
 if [[ ! "$n" =~ ^-?[0-9]+$ ]]; then
  echo "Invalid Input"
  exit 1
 fi
 (( sum+=n ))
done

echo "Sum : $sum"

