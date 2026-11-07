#!/bin/bash

echo "This script is for user creation"
if [ "$EUID" -ne 0 ]; then
    echo "Please run this script as root or with sudo."
    exit 1
fi
#Taking users details

echo "Please enter the username:"
read username
read -s -p  "Please enter the passsword:" password
 echo
 echo "Enter the groupname:"
read groupname
#check if group exist or if not create one
if ! getent group "$groupname" > /dev/null; 
then 
 	groupadd "$groupname" 
	echo "$groupname is successfully created"
fi

#add user to the group

	useradd -m -g "$groupname" "$username"
#checkfor user created 

  	if [ $? -eq 0 ]; then 
	echo "$username:$password" | chpasswd
#Now lets check if user is created successfully 
echo "---------------------------"
echo "user created successfully"
echo "Username : $username"
echo "groupname : $groupname"

else 
	echo "User creation failed ,buhahahaha"

fi


