#!/bin/bash
# The script name is sys_info.sh
# The script is written Asghar Ghori on February 6, 2023
# The script should be located in under /usr/local/bin
# The script shows basic system information
echo "Display Basic System Information"
echo "================================"
echo
echo "The hostname,hardware, and OS information is:"
/usr/bin/hostnamectl
echo
echo "The following users are currently logged in:"
/usr/bin/who
