# Chapter 20 SSH server

### SSH Files

```
sudo cat /etc/ssh/sshd_conifg
sudo cat /etc/ssh/ssh_config
```

---

## Exercise 20-1: Access RHEL SSH Server

Perform this exercise on server10 and server20 as user1. 

This exercise works under two assumptions: user1 exists on both server10 and server20 (Chapter 01) and correct hostname-to-IP mappings are placed in the /etc/hosts file (Chapter 17). 

In this exercise, you will: 

- Issue the ssh command as user1 on server10 to access server20 
- Run basic commands on server20 for validation 
- Log off and return to the originating system

```
[testpass@rh10tp1000-vbox ~] ssh user1@server1
```

##### 1. Issue the ssh command as user1 on server10:

```
ssh server20
```

Answer ‘yes’ to the question presented and press Enter to continue. This step adds the hostname of server20 to the /home/user1/.ssh/ known_hosts file on the originating computer (server10). This message will not reappear on subsequent login attempts to server20 for this user. Enter the correct password for user1 to be allowed in. You will be placed in the home directory of user1 on server20. The command prompt reflects that information.

##### 2. Issue basic Linux commands whoami, hostname, and pwd to confirm that you are logged in as user1 on server20 and placed in the correct home directory:

```
whoami
```

```
hostname
```

```
pwd
```

##### 3. Run the logout or exit command or simply press the key combination Ctrl+d to log off server20 and return to server10:

```
exit
```

**Keep server1 terminal open**

---

## BOOK SSH Commands

```
ssh -l user2 server20
```

```
ssh user2@server20
```

---

## Exercise 20-2: SSH Keys

Perform this exercise on server10 and server20 as user1 and sudo where required. In this exercise, you will: 

- Generate a passwordless SSH key pair using RSA algorithm for user1 on server10 
- Display private and public file contents 
- Distribute the public key to server20 
- Attempt to log in to server20 from server10 
- Show the log file message for the login attempt

**Use server1 terminal**

##### 1. Log in to server10 as user1.

```
whoami; hostname
```

##### 2. Generate RSA keys without a password (-N) and without detailed output (-q). Press Enter when prompted to provide the filename to store the private key.

```
ssh-keygen -N "" -q
```

The contents of the id_ed25519 (private key) file are shown below:

```
cat ~/.ssh/id_25519
```

The contents of the id_ed25519.pub (public key) file are displayed below:

```
cat ~/.ssh/id_ed25519.pub
```

##### 3. Install the public key to server20 under /home/user1/.ssh directory. Accept the fingerprint for server20 when prompted (only presented on the first login attempt). Enter the password for user1 set on server20 to continue. The public key will be installed in a file called authorized_keys.

```
ssh-copy-id server20
```

At the same time, this command also creates or updates the known_hosts file on server10 and stores the fingerprint for server20 in it. Here is what the previous step stored in it:

```
cat ~/.ssh/known_hosts
```

##### 4. On server10, run the ssh command as user1 to connect to server20. You will not be prompted for a password because there was none assigned to the SSH keys.

```
ssh server20
```

##### 5. On server20, view this login attempt in the /var/log/secure file:

```
sudo tail /var/log/secure
```

The log entries show the timestamp, hostname, process name and PID, username and source IP, and other relevant information. This file will log all future login attempts for this user.

## BOOK Executing Remote Commands

```
ssh server20 hostname
```

```
ssh server20 nmcli c s
```

---

## BOOK Transferring Files SFTP

```
sftp server20
```

```
sftp> ?
```

```
sftp> mkdir /tmp/dir10-20
```

```
sftp> cd /tmp/dir10-20
```

```
sftp> pwd
```

```
sftp> put /etc/group
```

```
sftp> ls -l
```

```
sftp> cd ..
```

```
sftp> pwd
```

```
sftp> cd /home/user1
```

```
sftp> get /usr/bin/gzip
```

```
sftp> quit
```