#!/bin/bash

read -p "Enter a choice (1-3) : " choice

case "$choice" in
1)
 echo "You have selected Python"
 ;;
2)
 echo "You have selected C++"
 ;;
3)
 echo "You have selected C"
 ;;
*)
 echo "Invalid choice"
 ;;
esac
