#!/bin/bash 

echo "This program will detect the largest number among three values"
# here we are taking values and setting up for null string
echo "Enter the first value:"
read num1
if [ -z "$num1" ] ; then
       echo "Invalid choice you have not entered anything"
	exit 3
fi        

echo "Enter the second value:"
read num2
if [ -z "$num2" ] ; then 
	echo "Invalid choice you've not entered anyhting"
      	exit 3
fi

echo "Enter the third value:"
read num3
if [ -z "$num3" ] ; then 
	echo "Invalid choice you've not entered anything "
        exit 3
fi

# from here we are doing comparisions now
if 
	[ "$num1" -ge "$num2" ] && [ "$num1" -ge "$num3" ]; then
	echo "$num1 is largest"

elif 
	[ "$num2" -ge "$num1" ] && [ "$num2" -ge "$num3" ]; then
	echo "$num2 is largest"
else 
	[ "$num3" -ge "$num1" ] && [ "$num3" -ge "$num2" ]
	echo " $num3 is largest "

fi 
