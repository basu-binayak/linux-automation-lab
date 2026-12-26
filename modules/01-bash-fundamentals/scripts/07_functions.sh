#! /usr/bin/env bash

# Take two numbers as input from the line and print its sum



add() {
 local a=$1
 local b=$2

 echo $(( a+b ))
}

result=$(add $1 $2)
echo "Result : $result"
