#!/bin/bash
echo "There are $# arguments specified at the command line"
echo "The arguments supplied are: $*"
echo "The first argument is: $1"
echo "The Process ID of the script is: $$"
shift
echo "The new first arguments after the first shift is: $1"
shift
echo "The new first arguments after the second shift is: $1"
