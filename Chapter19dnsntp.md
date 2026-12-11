# Chapter 19 - DNS and NTP

```
dig redhat.com
```

```
dig -x 209.132.183.105
```

```
host redhat.com
```

```
host -v 52.200.142.250
```

```
nslookup redhat.com 8.8.8.8
```

```
nslookup 52.200.142.250
```

```
getent hosts redhat.com
```

```
getent hosts 34.235.198.240
```

---

## Exercise 19-1: Configure NTP Client

Perform this exercise on server10 as user1 with sudo where required. In this exercise, you will: 

- Install the Chrony software package if it is not already installed 
- Activate the Chrony service using the default configuration file 
- Validate the binding and operation

```
[testpass@rh10tn1000-vbox ~] ssh user1@server11. 
```

##### 1. Install the Chrony package using the dnf command:

```
sudo dnf -y install chrony
```

The software is already installed on the system.

##### 2. Ensure that preconfigured public time server entries are present in the /etc/chrony.conf file:

```
grep -E 'pool|server' /etc/chrony.conf | grep -v ^#
```

There is a single pool entry set in the file by default. This pool name is backed by multiple NTP servers behind the scenes.

##### 3. Start the Chrony service and set it to autostart at reboots:

```
sudo systemctl --now enable chrony
```

##### 4. Examine the operational status of the Chrony service

```
systemctl status chronyd --no-pager -l
```

The service has started successfully, and it is set for autostart.

##### 5. Inspect the binding status using the sources subcommand with chronyc:

```
chronyc sources
```

The output typically displays information across eight columns. Columns 1 to 4—M, S, Name/IP address, and Stratum—illustrate the mode, state, hostname/IP, and stratum level of the source. The ^ means the source is a server and the  implies current association with the source. 

Columns 5 to 8—Poll, Reach, LastRx, and Last sample—display the polling rate (6 means 64 seconds), reachability register (377 indicates a valid response was received), how long ago the last sample was received, and the offset between the local clock and the source at the last measurement. Check out the manual pages for the chronyc command and search for the section ‘sources’ for additional details. 

The time source, vps-yul1.orleans.ddnss.de, at the bottom in the output indicates that server10 is currently synchronized with that server. This association is identified with an asterisk character () beside the time server name.

##### 6. Display the clock performance using the tracking subcommand:

```
chronyc tracking
```

Rows 1 and 2 in the above output identify the current source of time (Reference ID) and the stratum level it is configured at (Stratum). Row 3 shows the reference time at which the last measurement from the time source was processed (Ref time). Row 4 displays the local time offset from the NTP time (System time). Row 5 depicts the last reported offset from the NTP server (Last offset). Row 6 shows the clock frequency adjustments (in parts per million) used to compensate for drift (Frequency). The rest of the rows show additional information. Check out the manual pages for the chronyc command and search for the section “tracking” for additional details.

EXAM TIP: You will not have access to the outside network during the exam. You must point your system to an NTP server available on the exam network. Comment out the default server and pool directives and add a single directive “server <hostname>” to the file. Replace <hostname> with the NTP server name or its IP address as provided.

## BOOK Date and Time Commands

```
timedatectl
```

```
timedatectl set-ntp false
```

```
timedatectl
```

```
timedatectl set-time 2026-02-28
```

```
timedatectl
```

```
timedatectl set-time "2026-03-18 23:20"
```

```
timedatectl
```

```
timedatectl set-ntp true
```

```
date
```

```
date --set "2026-02-11 8:00"
```