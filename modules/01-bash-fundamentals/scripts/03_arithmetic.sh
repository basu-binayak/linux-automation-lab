#!/bin/bash

read -p "Enter first number : " num1
read -p "Enter second number : " num2

sum=$((num1+num2))

if (( num1>=num2 )); then
 diff=$((num1-num2))
else
 diff=$((num2-num1))
fi

mult=$((num1*num2))

if (( num2!=0 )); then
 div=$((num1/num2))
 rem=$((num1%num2))
else
 echo "Division by zero is not possible"
fi

echo "Sum = $sum"
echo "Absolute Difference = $diff"
echo "Multiplication = $mult"
echo "Division = $div"
echo "Remainder = $rem"
