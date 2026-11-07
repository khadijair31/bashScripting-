#!/bin/bash

echo "EVEN and odd number checker"

echo "Enter the number:"
read number 

if 
	[ $(( num % 2 )) -eq 0];

then 
	echo "$num ,You've choosen an even number"

else
	echo "$num ,you've choosen an odd number"

fi
