# Chapter 9 Process Mgmt Job Scheduling

```
ps -ef
```

```
ps -o comm,pid,ppid,user
```

```
ps -C sshd
```

```
top
```

```
pidof rsyslogd
```

```
pgrep rsyslogd
```

```
ps -U user1
```

```
ps -G root
```

```
nice
```

```
ps -efl
```

---

## Exercise 9-1: Start Processes at Non-Default Priorities

Perform this exercise on server1 as user1 with sudo where required. You will need two terminal sessions to perform this exercise. Call them Terminal 1 and Terminal 2. In this exercise, you will: 

- Launch the top program three times and observe how the ps command reports the priority and niceness values 
- Execute the program the first time at the default priority, the second time at a lower priority, and the third time at a higher priority 
- Control which priority to run the program at by specifying a niceness value with the nice command 
- Verify the new niceness and priority after each execution of the top session

**All exercises performed on** `RHEL10-VM1`

`Terminal 1`

```
[testpass@rh10tp1000-vbox ~]$ ssh user1@server1
Password: testpass
```

Open a 2nd terminal and log into server1

```
[testpass@rh10tp1000-vbox ~]$ ssh user1@server1
Password: testpass
```

##### 1. Run the top command at the default priority/niceness in Terminal 1:

```
top
```

##### 2. Check the priority and niceness for the top command in Terminal 2 using the ps command:

```
ps -efl | grep top
```

The command reports the values as 80 and 0, which are the defaults.

##### 3. Terminate the top session in Terminal 1 by pressing q and relaunch

```
nice -n 2 top
```

##### 4. Check the priority and niceness for the top command in Terminal 2 using the ps command:

```
ps -efl | grep top
```

The command reports the new values as 82 and 2.

##### 5. Terminate the top session in Terminal 1 by pressing q and relaunch it at a higher priority (lower niceness) with a nice value of -10. Use sudo for root privileges.

```
sudo nice -n -10 top
```

##### 6. Check the priority and niceness for the top command in Terminal 2 using the ps command:

```
ps -efl | grep top
```

As you can see, the process is running at a higher priority (70) with a nice value of -10. Terminate the top session by pressing q.

**Note:** Stay logged in to `RHEL10-VM1`.

---

## Controlling Processes with Signals

```
kill -l
```

```
sudo pkill crond
```

```
sudo kill $(pidof crond)
```

```
sudo pkill -9 crond
```

```
sudo pkill -s SIGKILL crond
```

```
sudo kill -9 $(pgrep crond)
```

```
sudo killall -9 crond
```

---

## at and cron

```
sudo cat /var/log/cron
```

```
at -f ~/.bash_profile now + 2 hours
```

---

## Exercise 9-2: Submit, View, List, and Erase an at Job

Perform this exercise on server1 as user1. In this exercise, you will

- Submit an at job to run the date command at 11:30 p.m. on March 31, 2026, and have the output and any error messages generated redirected to the /tmp/date.out file. 
- List the submitted job 
- Exhibit the job’s content for verification 
- Remove the job

##### 1. Run the at command and specify the correct execution time and date for the job. Type the entire command at the first at> prompt and press Enter. Press Ctrl+d at the second at> prompt to complete the job submission and return to the shell prompt.

```
at 11:30pm 4/30/26
```

At the `at>` prompt, enter:

```
date &> /tmp/date.out
```

Then press:

```
Ctrl+d
```

The system assigned job ID 2 to it, and the output also pinpoints the job’s execution time.

##### 2. List the job file created in the /var/spool/at directory:

```
sudo ls -l /var/spool/at
```

List queued `at` jobs:

##### 3. List the spooled job with the at (or atq) command:

```
at -l
```

##### 4. Display the content of this file with the at command and specify the job ID:

```
at -c <TYPEATJOBNUMBER>
```

Delete the scheduled `at` job:

##### 5. Remove the spooled job with the at command by specifying its job ID. You can also run atrm 2 to delete it.

```
at -d <TYPEATJOBNUMBER>
```

This should erase the job file from the /var/spool/at directory. You can confirm the deletion by running atq or at -l.

**Note:** Stay logged in to `RHEL10-VM1`.

---

## Exercise 9-3: Add, List, and Erase a Cron Job

Perform this exercise on server1 as user1 with sudo where required. For this exercise, assume that all users are currently denied access to cron. In this exercise, you will: 

- Submit a cron job as user1 to echo “Hello, this is a cron test.”
- Schedule this command to execute at every fifth minute past the hour between 10:00 a.m. and 11:00 a.m. on the fifth and twentieth of every month 
- Redirect the output to the /tmp/hello.out file 
- List the cron entry 
- Remove the job

##### 1. Create or edit the /etc/cron.allow file and add user1 to it:

```
sudo vim /etc/cron.allow
i
```

```
user1
<esc>
:wq
```

##### 2. Open the crontable and append the following schedule to it. Save the file when done and exit out of the editor.

```
crontab -e
i
```

In insert mode, add:

```
*/5 10-11 5,20 * * echo "Hello, this is a cron test." > /tmp/hello.out
```

Then save and quit:

```
<esc>
:wq
```

##### 3. Check for the presence of a new file by the name user1 under the /var/spool/cron directory:

```
sudo ls -l /var/spool/cron
```

##### 4. Check for the presence of a new file by the name user1 under the /var/spool/cron directory:

```
crontab -l
```

##### 5. Remove the crontable and confirm the deletion:

```
crontab -r
crontab -l
exit
```

Note that the command crontab -r removes the entire crontab file. To delete only specific jobs, use crontab -e to edit the file and remove the corresponding lines.