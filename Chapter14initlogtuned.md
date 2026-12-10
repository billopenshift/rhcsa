```
#
```

# Chapter 14 System Initialization, Message Logging, and System Tuning

```
cat /usr/lib/systemd/system/graphical.target
```

```
systemctl
```

```
systemctl -t socket --all
```

```
systemctl list-sockets
```

```
systemctl list-unit-files
```

```
systemctl --failed
```

```
systemctl list-dependencies
```

```
systemctl list-dependencies atd.service
```

```
systemctl status atd
```

```
systemctl disable atd
```

```
systemctl enable atd
```

```
systemctl is-enabled atd
```

```
systemctl is-active atd
```

```
systemctl stop atd; systemctl start atd
```

```
systemctl restart atd
```

```
systemctl show atd
```

```
systemctl mask atd
```

```
systemctl disable atd
```

```
systemctl unmask atd
```

```
systemctl enable atd
```

```
systemctl -t target
```

```
systemctl get-default
```

```
systemctl isolate multi-user
```

```
systemctl poweroff
```

```
systemctl reboot
```

---

## System Logging

```
cat /etc/rsyslog.conf
```

```
rsyslogd -N 1
```

```
ls -l /var/log
```

```
systemctl cat logrotate.timer
```

```
cat /etc/logrotate.conf
```

```
ls -l /etc/logrotate.d
```

```
cat /etc/logrotate.d/btmp
```

```
sudo head /var/log/boot.log
```

```
sudo tail /var/log/messages
```

```
logger -i "System rebooted by $USER"
```

```
tail -1 /var/log/messages
```

```
sudo journalctl
```

```
sudo journalctl -o verbose
```

```
sudo journalctl -b
```

```
sudo journalctl -kb0
```

```
sudo journalctl -n3
```

```
sudo journalctl /usr/sbin/crond
```

```
sudo journalctl PID=$(pgrep chronyd)
```

```
sudo journalctl _SYSTEMD_UNIT=sshd.service
```

```
sudo journalctl --since 2026-04-13 --until 2026-04-15 -p err
```

```
sudo journalctl --since today -p warning -r
```

```
sudo journalctl -f
```

---

## Exercise 14-1: Configure Persistent Storage for Journal Information

Perform this exercise on server1 as user1 with sudo where required. In this exercise, you will: 

- Enable persistent storage for the journals 
- Confirm persistent storage

```
[testpass@rh10tn1000-vbox ~]$ ssh user1@server1
Password: testpass
```

##### 1. Create a subdirectory called journal under the /var/log directory and confirm:

```
sudo mkdir /var/log/journal
```

##### 2. Restart the systemd-journald service and confirm:

Set correct ownership and permissions (**Correction in Ghori**):

```
sudo chown root:systemd-journal /var/log/journal
```

```
sudo chmod 2755 /var/log/journal
```

Restart journal service (**Correction in Ghori**):

```
sudo systemctl restart systemd-journal-flush
```

##### 3. List the new directory and observe a subdirectory matching the machine ID of the system as defined in the /etc/machine-id file is created:

```
sudo ls -l /var/log/journal
```

```
sudo cat /etc/machine-id
```

Compare the name of the subdirectory with the machine ID stored in the /etc/machine-id file. They are identical.

The journal files are rotated automatically once a month based on the settings in the journald.conf file. Check the manual pages for the configuration file for details and relevant directives.

**Note:** Stay logged into `RHEL10-VM1`.

---

## Tuning Profile Commands

```
ll /usr/lib/tuned
```

---

## Exercise 14-2: Manage Tuning Profiles

Perform this exercise on server1 as user1 with sudo where required. In this exercise, you will: 

- Install and start the tuned service and enable it for auto-restart on future reboots 
- Display all available profiles and the current active profile 
- Switch to one of the available profiles and confirm 
- Determine the recommended profile for the system and switch to it 
- Deactivate tuning and reactivate it 
- Confirm the activation to conclude the exercise.

##### 1. Install the tuned package if it is not already installed:

```
sudo dnf install -y tuned
```

The output shows that the package is already installed.

##### 2. Start the tuned service and set it to autostart at reboots:

```
sudo systemctl --now enable tuned
```

##### 3. Confirm the startup

```
sudo systemctl status tuned
```

##### 4. Display the list of available tuning profiles:

```
sudo tuned-adm list
```

The output shows several predefined profiles as well as the current active profile.

##### 5. List only the current active profile:

```
sudo tuned-adm active
```

##### 6. Switch to the powersave profile and confirm:

```
sudo tuned-adm profile powersave
```

```
sudo tuned-adm profile
```

The active profile is now powersave.

##### 7. Determine the recommended profile for server1 and activate it:

```
sudo tuned-adm recommend
```

```
sudo tuned-adm profile virtual-guest
```

```
sudo tuned-adm active
```

The first instance of the command shows the best recommended profile for server1 based on its characteristics, the second command activated the recommended profile, and the third instance confirmed the switching.

##### 8. Disable tuning

```
sudo tuned-adm off
```

```
sudo tuned-adm active
```

The service will not perform any tuning until it is reactivated.

##### 9. Enable tuning and confirm

```
sudo tuned-adm profile virtual-guest
```

```
sudo tuned-adm active
```

The tuning is re-enabled and the virtual-guest profile is in effect. This concludes the exercise.