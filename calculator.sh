#!/bin/bash 

echo "WELCOME TO OUR CALCULATOR"
echo "Enter the first number:"
read num1

echo " Enter the second number"
read num2

echo "choose  an operation"
echo "1.addition"
echo "2.multiplication"
echo "3.division"
echo "4.subtraction"
read choice 

case $choice in
	1)
		result=$((num1+num2))
		echo "addition = $result"
		;;

	2)	result=$((num1-num2))
		echo "subtraction = $result"
		;;

	3)	result=$((num1*num2))
		echo "multiplication = $result"
		;;

	4)	if 
			[ $num2 -eq 0 ] ;
		then 
			echo "division by zero is not allowed"
		else
			result=$((num1/num2))
			echo "division =$result"
		fi

		;;

*) 
		echo "Invalid chhoice please choose a correct number"

esac

