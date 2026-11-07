#!/bin/bash 

#this will display the total usage of disk
#this will display the available space of the disk 
#this will display the used space of the disk
total=$(free -h | awk 'NR==2 {print $2}')
available=$(free -h | awk 'NR==2 {print $3}')
free=$(free -h |awk 'NR==2 {print $4}')

echo "=====MEMORY USAGE REPORT======"
echo "Total Memory usage : $total"
echo "Available Memory usage : $available"
echo "free memory usage : $free"

