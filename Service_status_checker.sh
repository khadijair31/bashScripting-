#!/bin/bash 

#THIS script will check the status for apche ,nginx and SSH.

echo "======This script is to check status of packages====="

#check for SSHI
if systemctl is-active --quiet ssh; then
	echo "ssh :active"
else
	echo "ssh:inactive"
fi
#check for Apache 
if systemctl is-active --quiet apache; then
	echo "apache: active"
else
	echo "apache: inactive"
fi 
#check for ngnix
if systemctl is-active --quiet nginx; then
       echo "nginx: active"
else 
 	echo "nginx:inactive"
fi


