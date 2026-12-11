# Chapter 21 The Linux Firewall

### Firewall Files

```
ll /usr/lib/firewalld/zones
cat /usr/lib/firewalld/zones/public.xml
```

```
ll /usr/lib/firewalld/services
```

```
cat /usr/lib/firewalld/services/ssh.xml
```

```
sudo firewall-cmd --state
```

---

## Exercise 21-1: Add Services, Ports, and Manage Zones

Perform this exercise on server10 as user1 with sudo where required. In this exercise, you will: 

- Determine the current default zone 
- Add and activate a permanent rule to allow HTTP traffic on port 80 
- Add a runtime rule for traffic intended for TCP port 443 (the HTTPS service) 
- Add a permanent rule to the internal zone for TCP port range 5901 to 5910 
- Confirm the changes 
- Display the contents of the affected zone files 
- Switch the default zone to internal and activate it.

**This exercise on server1 (RHEL10-VM1)**

```
[testpass@rh10tp1000-vbox ~]$ ssh user1@server1
```

##### 1. Determine the current default zone:

```
sudo firewall-cmd --get-default-zone
```

##### 2. Add a permanent rule to allow HTTP traffic on its default port:

```
sudo firewall-cmd --permanent --add-service=http
```

The command copied the public.xml file from the /usr/lib/firewalld/zones directory to the /etc/firewalld/zones directory, and added the rule for the HTTP service.

##### 3. Activate the new rule:

```
sudo firewall-cmd --reload
```

##### 4. Confirm the activation of the new rule:

```
sudo firewall-cmd --list-services
```

##### 5. Display the content of the default zone file to confirm the addition of the permanent rule:

```
sudo cat /etc/firewalld/zones/public.xml
```

##### 6. Add a runtime rule to allow traffic on TCP port 443 and verify:

```
sudo firewall-cmd --add-port=443/tcp
```

```
sudo firewall-cmd --list-ports
```

##### 7. Add a permanent rule to the internal zone for TCP port range 5901 to 5910:

```
sudo firewall-cmd --add-port=5901-5910/tcp --permanent --zone=internal
```

##### 8. Display the content of the internal zone file to confirm the addition of the permanent rule:

```
sudo cat /etc/firewalld/zones/internal.xml
```

The firewall-cmd command makes a backup of the affected zone file with a .old extension whenever an update is made to a zone.

##### 9. Switch the default zone to internal and confirm:

```
sudo firewall-cmd --set-default-zone=internal
```

```
sudo firewall-cmd --get-default-zone
```

##### 10. Activate the rules defined in the internal zone and list the port range added earlier:

```
sudo firewall-cmd --reload
```

```
sudo firewall-cmd --list-ports
```

**Remain logged into server1**

---

## Exercise 21-2: Remove Services, Ports, and Manage Zones

Perform this exercise on server10 as user1 with sudo where required. In this exercise, you will: 

- Remove the two permanent rules that were added in Exercise 21-1 
- Switch the public zone back as the default zone
- Confirm the changes

##### 1. Remove the rule for the sshd service on server10:

```
sudo firewall-cmd --remove-service=http --zone=public --permanent
```

Notice the optional equal sign (=) used with the --remove-service option. The firewall-cmd command supports the specification of add, remove, change, and zone options with and without an equal sign (=). The --zone option is used to specify the public zone, as it is currently not the default.

##### 2. Issue the ssh command on server20 to access server10:

```
sudo firewall-cmd --remove-port=5901-5910/tcp --permanent
```

The --zone option is not used, as ‘internal’ is currently the default zone.

##### 3. Add the rule back for sshd on server10:

```
sudo firewall-cmd --set-default-zone=public
```

```
sudo firewall-cmd --get-default-zone
```

##### 4. Issue the ssh command on server20 to access server10. Enter “yes” if prompted to accept the host key, and then enter the password for user1.

```
sudo firewall-cmd --reload
```

```
sudo firewall-cmd --list-services
```

The public zone reflects the removal of the HTTP service. This concludes the exercise.

**Remain logged into server1**

---

## Exercise 21-3: Test the Firewall Rule

Perform this exercise on server10 and server20 as user1 with sudo where required. In this exercise, you will: 

- Remove the sshd service rule from the runtime configuration on server10 
- Access server10 from server20 using the ssh command

**Still on server1**

##### 1. Remove the rule for the sshd service on server10:

```
sudo firewall-cmd --remove-service=ssh
```

**Keep this terminal open**

---

### *Open new terminal and connect to server2*

```
[testpass@rh10tn1000-vbox ~]$ ssh user1@server2
```

##### 2. Issue the ssh command on server20 to access server10:

```
ssh server10
```

The error is displayed because the firewall on server10 blocked the SSH connection. Put the rule back on server10 and try accessing it from server20 again:

*(Expected: connection fails)*

---

### *Back on server1*

##### 3. Add the rule back for sshd on server10:

```
sudo firewall-cmd --add-service=ssh
```

##### 4.Issue the ssh command on server20 to access server10. Enter “yes” if prompted to accept the host key, and then enter the password for user1.

```
ssh server20
```

```
ssh server10
```