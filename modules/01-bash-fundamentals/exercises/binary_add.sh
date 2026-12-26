#! /usr/bin/env bash

# Take two binary numbers and print their addition
# I will do a bit by bit addition 

read -r a
read -r b

if [[ ! "$a" =~ ^[01]+$ || ! "$b" =~ ^[01]+$ ]]; then
 echo "invalid Input"
 exit 1
fi

i=${#a}
j=${#b}
carry=0
result=""


