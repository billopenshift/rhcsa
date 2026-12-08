# 📄 **Chapter 4 File Permissions and Search**

### Ex4-1 Modify Permission using symbolic

Perform this exercise on server1 as user1. For this exercise, assume a file called permfile1 exists with read permission for the owner (user1), owning group (user1), and other, as shown below. If the permissions vary, bring them to the desired state by executing chmod 444 permfile1 prior to starting the exercise. 

In this exercise, you will: 

- Add an execute bit for the owner and a write bit for group and public 
- Revoke the write bit from public 
- Assign read, write, and execute bits to the three user categories at the same time 
- Revoke write from the owning group and write and execute bits from public 

Use the -v switch with the chmod command to display what it has changed and/or view the long listing after each command execution for verification.

```
ssh user1@server1
```

Password: testpass

---

RUNFIRST:

```
touch permfile1
```

```
chmod 444 permfile1
```

---

##### 1. Add an execute bit for the owner:

```
chmod u+x permfile1 -v
```

---

##### 2. Add a write bit for group members and public:

```
chmod -v go+w permfile1
```

---

##### 3. Remove the write permission for public:

```
chmod -v o-w permfile1
```

---

##### 4. Assign read, write, and execute permission bits to all three user categories:

```
chmod a=rwx -v permfile1
```

---

##### 5. Revoke write bit from the group members and write and execute bits from public:

```
chmod g-w,o-wx permfile1 -v
```

---

### Ex4-2 Modify Permission Using Octal

Perform this exercise on server1 as user1. For this exercise, a file called permfile2 exists with read permission for the owner (user1), owning group (user1), and other, as shown below. If the permissions vary, bring them to the desired state by executing chmod 444 permfile2 prior to starting the exercise. 

In this exercise, you will: 

- Add an execute bit for the owner and a write permission bit for group and public 
- Revoke the write bit from public and assign read, write, and execute permissions to the three user categories at the same time 

Use the -v switch with the chmod command to display what it has changed and/or view the long listing after each command execution for verification.

```
ssh user1@server1
```

Password: testpass

---

RUNFIRST:

```
touch permfile2
```

```
chmod 444 permfile2
```

---

##### 1. Add an execute bit for the owner:

```
chmod -v 544 permfile2
```

---

##### 2. Add a write permission bit for group and public:

```
chmod -v 566 permfile2
```

---

##### 3. Revoke the write bit for public:

```
chmod -v 564 permfile2
```

---

##### 4. Assign read, write, and execute permission bits to all three user categories:

```
chmod 777 -v permfile2
```

---

## Default Permissions

```
umask
```

```
umask -S
```

```
umask 027
```

```
umask u=rwx,g=rx,o=
```

```
touch tempfile1
```

```
ls -l tempfile
```

```
mkdir tempdir1
```

```
ls -ld tempdir1
```

---

## Ex4-3 Perform Basic File Searches

Perform this exercise on server1 as user1 with sudo where required. The use of sudo is discussed in Chapter 06 “Advanced User and Group Management”. In this exercise, you will: 

- Search for a file by name 
- Perform a case-insensitive name search 
- Search for files by size 
- Search for files by modification time

```
ssh user1@server1
```

Password: testpass

---

##### 1. Search for a file called *file10* by its name in user1 home directory. Create this file if it does not already exist.

```
find . -name file10 -print
```

\-print is optional. The find command, by default, displays the results on the screen. You do not need to specify this option.

##### 2. Perform a case-insensitive search in /dev for files and directories whose names begin with the string “usb” followed by any characters (filename globbing):

```
find /dev -iname usb*
```

---

##### 3. Find files in user1’s home directory smaller than 1 MB in size. You can issue the command from anywhere in the directory tree.

```
find ~ -size -1M
```

The tilde character (~) expands to a user’s home directory.

##### 4. Search for files larger than 40 MB in size in the /usr directory:

```
sudo find /usr -size +40M
```

---

##### 5. Find files in the /etc directory that were modified more than 2000 days ago:

```
sudo find /etc -mtime +2000
```

Repeat the above search for files modified exactly 12 days ago; replace “+2000” with “12”.

##### 6. Find files in the /var/log directory that have been modified (-mmin) in the last (-) 100 minutes:

```
find /var/log -mmin -100
```

Repeat the above search for files modified exactly 25 minutes ago; replace “-100” with “25”.

## Ex4-4 Perform Advanced File Searches

Perform this exercise on server1 as user1 with sudo where required. The use of sudo is discussed in Chapter 06 “Advanced User and Group Management”. In this exercise, you will: 

- Search for a file by name 
- Perform a case-insensitive name search 
- Search for files by size 
- Search for files by modification time

```
ssh user1@server1
```

Password: testpass

---

##### 1. Search for files in the /etc/sysconfig directory with owning user set to root:

```
sudo find /etc/sysconfig -user root
```

---

##### 2. Search the entire directory structure for files owned by root whose owning group is not root (-not -group or ! -group):

```
sudo find / -user daemon -not -group user1
```

---

##### 3. Search for block device files in the /dev directory with permissions matching exactly 660 (that is, all other permission bits must be unset):

```
sudo find /dev -type b -perm 660
```

---

##### 4. Find files in the /etc/systemd directory that are executable by at least their owner or their group (/110):

```
sudo find /etc/system -perm /110
```

##### 5. Search for all directories by the name “src” in /usr at a maximum of two subdirectory levels below:

---

```
sudo find /usr -maxdepth 2 -type d -name src
```

Repeat the above search, but at 3+ subdirectory levels beneath /usr, substitute -maxdepth 2 with - mindepth 3.

##### 6. Search for all regular files in /usr owned by root with size smaller than 4MB and with permissions granting read, write, and execute access to the owner (rwx, or octal 700):

```
sudo find /usr -type f -user root -size -4M -perm 700
```

---

## Ex4-5 Search for Files and Perform an Action

Perform this exercise on server1 as user1 with sudo where required. The use of sudo is discussed in Chapter 06 “Advanced User and Group Management”. In this exercise, you will:

- Search for files and list them 
- Search for files using a variety of criteria, and copy them to a directory

```
ssh user1@server1
```

Password: testpass

---

##### 1. Search for directories in the entire directory tree by the name “core” and list them as they are discovered, without prompting for user confirmation:

```
sudo find / -name core -type d -exec ls -ld {} \;
```

NOTE: The find command replaces {} with each matched pathname as it is found. The semicolon character (;) marks the termination of the command and is escaped with the backslash character ().

##### 2. Search for all files with a .conf extension in the /etc/sysconfig directory and copy them interactively to /tmp:

```
sudo find /etc/sysconfig -name "*.conf" -ok cp {} /tmp \;
```

The destination directory (/tmp) is specified between {} and ;. Replace -ok with -exec if you do not want to be prompted for confirmation.

##### 3. Search for all regular files under /var/log directory with a .log extension that were modified in the past 24 hours, and copy them into $HOME:

```
sudo find /var/log/ -type f -name "*.log" -mtime -1 -exec cp {} $HOME \;
```