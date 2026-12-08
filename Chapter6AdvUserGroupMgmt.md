# 📄 **Chapter6 Advanced User and Group Mgmt**

---

## Ex6-1 Set and Confirm Password Aging with chage

Perform this exercise on server1 as user1 with sudo where required. The use of sudo is discussed later in this chapter. In this exercise, you will:

- Create user user100 with default attributes and assign a simple password 
- Configure password aging for user100 using the chage command
- Set mindays to 7, maxdays to 90, and warndays to 10 
- Verify the new settings
- Rerun the command and set account expiry to December 31, 2027 
- Confirm new account expiry

```
ssh user1@server1
```

##### 1. Create user100 with default attributes, and assign a password:

```
sudo useradd user100
```

```
echo user123 | sudo passwd --stdin user100
```

---

##### 2. Set password aging parameters for user100, and confirm:

```
sudo chage -m 7 -M 28 -W 5 user100
```

```
sudo chage -l user100
```

The bottom three rows confirm the new settings. The current password expiry (February 23, 2026) reflects the 90-day duration from November 25, 2025 when this command was executed.

##### 3. Set the account expiry to December 31, 2027, and confirm:

```
sudo chage -E 2027-12-31 user100
```

```
sudo chage -l
```

The middle row reflects the new account expiry for user100. Likewise, you can also use the -d and - I options with the chage command as needed.

***Stay logged into RHEL10-VM1***

---

## Ex6-2 Set and confirm Password Aging with passwd

Perform this exercise on server1 as user1 with sudo where required. The use of sudo is discussed later in this chapter. In this exercise, you will: 

- Create user user200 with default attributes and assign a simple password
- Configure password aging for user200 using the passwd command 
- Set mindays to 4, maxdays to 60, and warndays to 5 
- Verify the new settings 
- Set the number of inactivity days to 5 
- Ensure that the user is forced to change their password upon next login 
- Confirm the new settings

---

##### 1. Create user200 with default attributes and assign a password:

```
sudo useradd user200
```

```
echo user123 | sudo passwd --stdin user200
```

---

##### 2. Set password aging attributes for user200, and confirm:

```
sudo passwd -n 10 -x 90 -w 15 user200
```

```
sudo passwd -S user200
```

The output confirms the three new settings (4, 60, and 5).

##### 3. Set the number of inactivity days, and confirm:

```
sudo passwd -i5 user200
```

```
sudo passwd -S user200
```

---

The output verifies the new setting (5) in the last column.

##### 4. Configure the attribute to force the user to change their password at next login, and confirm:

```
sudo passwd -e user200
```

```
sudo passwd -S user200
```

The date is set to the UNIX epoch. This user will be prompted to change their password the next time they attempt to log in.

##### 5. Try loggin in:

```
su - user200
```

As expected, the user is forced to change their password.

## Ex6-3 Lock and Unlock with usermod and passwd

Perform this exercise on server1 as user1 with sudo where required. The use of sudo is discussed later in this chapter. In this exercise, you will: 

- Disable login capability for user200 using the usermod command 
- Verify the change 
- Enable login capability for user200 using the passwd command
- Confirm the reversal

##### 1. Obtain the current password information for user200 from the shadow file:

```
sudo grep user200 /etc/shadow
```

An unlocked user account never has its password field begin with an exclamation mark (!). The above output is indicative of the fact that the account is currently not locked.

##### 2. Lock the account for user200, and confirm:

```
sudo usermod -L user200
```

OR

```
sudo passwd -l user200
```

```
sudo grep user200 /etc/shadow
```

Notice that an exclamation mark (!) is prepended to the encrypted password, which indicates a locked account.

##### 3. Unlock the account, and confirm:

```
sudo usermod -U user200
```

OR

```
sudo passwd -u user200
```

The account is now unlocked. You can try logging in to validate.

## Ex6-4 Create a Group and Add Members

Perform this exercise on server1 as user1 with sudo where required. The use of sudo is discussed later in this chapter. In this exercise, you will: 

- Create a group called linuxadm with GID 5000
- Create another group called dba sharing the GID 5000 with linuxadm group 
- Add user1 as a secondary member to group dba 
- Verify the updated group membership

##### 1. Create the group linuxadm with GID 5000:

```
sudo groupadd -g 5000 linuxadm
```

---

##### 2. Create a group called dba with the same GID as that of group linuxadm:

```
sudo groupadd -og 5000 dba
```

---

##### 3. Create a group called dba with the same GID as that of group linuxadm:

```
egrep 'linuxadm|dba' /etc/group
```

The GID for both groups is identical.

##### 4. Add user1 as a secondary member of group dba using the usermod command. The existing membership for the user must remain intact.

```
sudo usermod -aG dba user1
```

---

##### 5. Verify the updated group membership information for user1 by extracting the relevant entry from the group file, and running the id and groups command for user1:

```
grep user1 /etc/group
```

```
id user1
```

```
groups user1
```

---

The output confirms the primary (user1) and secondary (dba) group memberships for user1.

## Ex6-5 Modify and Delete a Group Account

Perform this exercise on server1 as user1 with sudo where required. The use of sudo is discussed in the next section. In this exercise, you will: 

- Rename the linuxadm group to sysadm and the GID to 6000 
- Add user200 to sysadm group as a secondary member 
- Remove the sysadm group 
- Verify the group removal

##### 1. Alter the name of linuxadm to sysadm:

```
sudo groupmod -n sysadm linuxadm
```

---

##### 2. Change the GID of sysadm to 6000:

```
sudo groupmod -g 6000 sysadm
```

---

##### 3. Add user200 to sysadm as a secondary member

```
sudo usermod -aG sysadm user200
```

---

##### 4. Confirm the above actions:

```
egrep 'linuxadm|sysadm' /etc/group
```

The outputs confirm both actions. The new group name is sysadm and the new GID is 6000. user200 is a member of the sysadm group. Note that renaming linuxadm to sysadm removed the original group.

##### 5. Delete the sysadm group and confirm:

```
sudo groupdel sysadm
```

```
grep sysadm /etc/group
```

```
exit
```

(TO LOGOUT of RHEL10-VM1)

The second command returns nothing, which confirms the group deletion.

---

## Substituting Users and Doing as Substitute User

```
su
```

```
su -
```

```
su - user100
```

```
whoami
```

```
logname
```

```
su -c "firewall-cmd --list-services"
```

### Doing as Substitute User

```
sudo head /etc/sudoers
```

### Owning User and Owning Group

```
touch file1
```

```
ls -l file1
```

```
ls -ln file1
```

---

## Ex6-6 chown and chgrp

Perform this exercise on server1 as user1 with sudo where required. In this exercise, you will: 

- Create a file /tmp/file10 and a directory /tmp/dir10 as user1 
- Change the owning user for file10 to user100 
- Change the owning group to dba 
- Apply owning user on file10 to user200 and owning group to user100 in one shot 
- Change the two attributes on the directory to user200:dba recursively

  ```
  ssh user1@server1
  ```

Password: testpass

---

##### 1. Change into the /tmp directory and create file10 and dir10:

```
cd /tmp
```

```
touch file10
```

```
mkdir dir10
```

---

##### 2. Check and validate that both attributes are set to user1:

```
ls -l file10
```

```
ls -ld dir10
```

---

##### 3. Set the owning user to user100 and confirm:

```
sudo chown user100 file10
```

```
ls -l file10
```

---

##### 4. Alter the owning group to dba and verify:

```
sudo chgrp dba file10
```

```
ls -l file10
```

---

##### 5. Change the owning user to user200 and owning group to user100 and confirm:

```
sudo chown user200:user100 file10
```

```
ls -l file10
```

---

##### 6. Modify the owning to user200 and owning group to dba recursively on dir10 and validate:

```
sudo chown -R user200:dba dir10
```

```
ls -ld dir10
```

You can also use ls -lR dir10 to view file and directory information under dir10; however, it will show nothing as the directory is currently empty.
