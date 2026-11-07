#!/bin/bash

#first we will get all the info and store it in var 

usage=$(df / | awk 'NR==2 {print $5}')
total=$(df -h / | awk 'NR==2 {print $2}')  
available=$(df -h | awk 'NR==2 {print $4}')

echo "=====Disk Usage monitor======"
echo "Total disk space : $total"
echo "Used disk space : $usage"
echo "Available space : $available"

if ["$usage" -ge 80]; then
	echo "Alert, system exceeding limit usage is more than 80%"
else
	echo "System usage is within limits"

fi 
