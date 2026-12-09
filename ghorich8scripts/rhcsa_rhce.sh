#!/bin/bash
if [ "$1" = RHCSA ]
then
	echo "EX200"
elif [ "$1" = RHCE]
then
	echo "EX294"
else 
	echo "usage: Acceptable values are RHCSA and RHCE (all uppercase)"
fi

