#! /usr/bin/env bash

read -r -p "Enter a string : " s

length=${#s}
reversed=""
vowels=0
cleaned=""

# character by character manipulation
for (( i=0; i<length; i++ )); do
 ch=${s:i:1}

 # build reversed string by prepending each character
 reversed="${ch}${reversed}"

 if [[ "$ch" =~ [aeiouAEIOU] ]]; then
  (( vowels++ ))
 fi

 # Keep only alphanumeric characters and toggle case
 if [[ "$ch" =~ [a-z] ]]; then
  cleaned+=${ch^}
 elif [[ "$ch" =~ [A-Z] ]]; then
  cleaned+=${ch,}
 elif [[ "$ch" =~ [0-9] ]]; then
  cleaned+="${ch}"
 fi
done

echo "Length:    $length"
echo "Reversed:  $reversed"
echo "Vowels:    $vowels"
echo "Swapped:   $cleaned"


