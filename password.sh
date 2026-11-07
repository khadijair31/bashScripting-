#!/bin/bash 

echo "Please enter your password"

read -s password
echo
if [ ${#password} -ge 8 ] && [[ "$password" =~ [^a-zA-Z0-9] ]]; then 
	echo "your password is strong"

else 
	echo "your password is weak"
	echo "please use Special charachter"
	echo "length must be 8 character"
fi 
