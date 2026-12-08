# 📄Chapter 5 User Administration

### User Login Activity and Information

```
w
```

```
last
```

```
last reboot
```

```
lastb
```

```
lastlog
```

```
id
```

```
id user1
```

```
groups
```

### Local User Authentication Files

```
ls -l /etc/passwd* /etc/group* /etc/shadow* /etc/gshadow*
```

```
cat /etc/passwd
```

```
head -3 /etc/passwd ; tail -3 /etc/passwd
```

```
ls -l /etc/passwd
```

```
cat /etc/shadow
```

```
head -3 /etc/shadow ; tail -3 /etc/shadow
```

```
ls -l /etc/shadow
```

```
cat /etc/group
```

```
head -3 /etc/group ; tail -3 /etc/group
```

```
ls -l /etc/group
```

```
cat /etc/gshadow
```

```
head -3 /etc/gshadow ; tail -3 /etc/gshadow
```

```
ls -l /etc/gshadow
```

```
useradd -D
```

```
grep -v ^#  /etc/login.defs | grep -v ^$
```

---

## Ex5-1 Create a User Account Defaults

Perform this exercise on server1 as user1 with sudo where required. The use of sudo is discussed in Chapter 06 “Advanced User and Group Management”. In this exercise, you will: 

- Create a user account user2 using the defaults defined in the useradd and login.defs files 
- Assign this user a password 
- Show the new line entries from all four authentication files

```
ssh user1@server1
```

Password: testpass

##### 1. Create user2 with all the default values:

```
sudo useradd user2
```

---

##### 2. Assign this user a password and enter it twice when prompted:

```
sudo passwd user2
```

---

##### 3. grep for user2 on the authentication files to examine what the useradd command has added:

```
cd /etc/
```

```
sudo grep user2: passwd shadow group gshadow
```

The command used the next available UID (1001) and GID (1001) from the normal ranges, and the default settings for the home directory (/home/user2) and shell file (/bin/bash).

##### 4. Test this new account by logging in as user2 and then run the id and groups commands to verify the UID, GID, and group membership information:

```
su - user2
```

```
id
```

```
groups
```

```
exit
```

The above outputs confirmed the UID and username, GID and group name, and primary group name.

**STAY logged into RHEL10-VM1**

---

## Ex5-2 Create User Account Custom

Perform this exercise on server1 as user1 with sudo where required. The use of sudo is discussed in Chapter 06 “Advanced User and Group Management”. 

In this exercise, you will: 

- Create an account user3 with UID 1010, home directory /usr/user3a, and shell /bin/sh 
- Assign this user a password 
- Exhibit the new line entries from all four authentication files

---

##### 1. Create user3 with UID 1010, home directory /usr/user3a, and shell /bin/sh:

```
sudo useradd -u 1010 -d /usr/user3a -s /bin/sh user3
```

---

##### 2. Assign password “user123”. Note that supplying a password on the command line or via standard input or scripts is not recommended for production systems due to security risks, as the password may be stored in the shell history. It is, however, acceptable for lab use:

```
sudo echo user123 | passwd --stdin user3
```

---

##### 3. grep for user3 on the four authentication files to see what was added for this user:

```
cd /etc
```

```
sudo grep user3: passwd shadow group shadow
```

---

The command used the custom UID (1010), GID (1010), home directory (/home/user3a), and shell file (/bin/sh).

##### 4. Test this account by switching to or logging in as user3 and entering user123 as the password. Run the id and groups commands for further verification.

```
su - user3
```

```
id
```

```
groups
```

```
exit
```

---

**STAY logged into RHEL10-VM1**

---

## Ex5-3 Modify and Delete a User Account

Perform this exercise on server1 as user1 with sudo where required. The use of sudo is discussed in Chapter 06 “Advanced User and Group Management”. In this exercise, you will:

- Modify certain attributes for user2 and then delete it 
- Change the login name to user2new, UID to 2000, home directory to /home/user2new, and login shell to /sbin/nologin 
- Display the line entry for user2new from the passwd file for validation 
- Remove this user and confirm the deletion

---

##### 1. Modify the login name for user2 to user2new, UID to 2000, move home directory to /home/user2new, and set login shell to /sbin/nologin. Notice that the options are specified in a different sequence.

```
sudo usermod -l user2new -m -d /home/user2new -s /sbin/nologin -u 2000 user2
```

---

##### 2. Obtain the information for user2new from the passwd file for confirmation:

```
grep user2new /etc/passwd
```

---

##### 3. Remove user2new along with their home and mail spool directories:

```
sudo userdel -r user2new
```

---

##### 4. Confirm the user deletion:

```
grep user2new /etc/passwd
```

---

Nothing is returned in the output, which means this user does not exist in the passwd file any longer. This confirms the removal.

**STAY loggedinto RHEL10-VM1**

---

## No-Login(Non-Interactive) User Account

```
grep nologin /etc/passwd
```

---

## Ex5-4 Create a User Account with No-Login Access

Perform this exercise on server1 as user1 with sudo where required. The use of sudo is discussed in Chapter 06 “Advanced User and Group Management”. In this exercise, you will: 

- Create an account user4 with all the default attributes but with a non-interactive shell 
- Assign this user the nologin shell to prevent them from signing in 
- Display the new line entry from the passwd file 
- Test the account by attempting to log in and observe the output

##### 1. Create user4 with non-interactive shell file /sbin/nologin:

```
sudo useradd -s /sbin/nologin user4
```

---

##### 2. Assign user123 as password:

```
sudo echo user1234 | passwd --stdin user4
```

---

##### 3. grep for user4 on the passwd file and verify the shell field containing the nologin shell:

```
grep user4 /etc/passwd
```

---

##### 4. Test this account by attempting to log in or switch:

```
su - user4
```

As mentioned earlier, you may create the /etc/nologin.txt file and add a custom message to it. The new message appears on your next login attempt.