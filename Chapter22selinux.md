```
Z
```

# Chapter 22 SELinux

```
id -Z
sudo seinfo -u
```

```
sudo semanage login -l
```

```
ps -eZ
```

```
ls -lZ /etc/passwd
```

```
semanage port -l
```

```
ls -lZ /usr/bin/passwd
```

```
ls -lZ /etc/shadow
```

```
passwd
```

```
ps -eZ | grep passwd
```

```
ls -l /sys/fs/selinux/booleans
```

```
cat /etc/selinux/config
```

```
getenforce
```

```
sudo setenforce permissive
```

```
getenforce
```

```
sudo grubby --update-kernel ALL --args selinux=0
```

```
sudo cat /boot/loader/entries/*
```

```
sudo grubby --update-kernel ALL --remove-args selinux=0
```

```
sestatus
```

```
cat /etc/sestatus.conf
```

```
sestatus -v
```

---

## Exercise 22-1: Modify SELinux File Context

- Perform this exercise on server10 as user1 with sudo where required. In this exercise, you will: 
- Create a directory sedir1 under /tmp and a file sefile1 under sedir1 
- Check the context on the directory and file 
- Change the SELinux user and type to user_u and public_content_t on both using a single command 
- Verify the changes

**Log into server1**

```
[testpass@rh10tn1000-vbox ~] ssh user1@server1
```

##### 1. Create the hierarchy sedir1/sefile1 under /tmp:

```
cd /tmp
```

```
mkdir sedir1
```

```
touch sedir1/sefile1
```

##### 2. Determine the contexts on the new directory and file:

```
ls -ldZ sedir1
```

```
ls -lZ sedir1/sefile1
```

The directory and the file get unconfined_u and user_tmp_t as the SELinux user and type.

##### 3. Modify the SELinux user (-u) on the directory to user_u and type (-t) to public_content_t recursively (-R) with the chcon command:

```
chcon -vu user_u -t public_content_t sedir1 -R
```

##### 4. Validate the new context:

```
ls -ldZ sedir1
```

```
ls -lZ sedir1/sefile1
```

Changing the SELinux user on files is rarely required in real-world administration; type enforcement is what primarily controls access.

KEEP SERVER1 SSH/TERMINAL OPEN FOR ALL EXERCISES

---

## Exercise 22-2: Add and Apply File Context

Perform this exercise on server10 as user1 with sudo where required. In this exercise, you will: 

- Add a custom file context mapping for sedir1 to the SELinux policy database persistently to ensure a relabeling will not reset it to its previous value (see Exercise 22-1) 
- Change the context on the directory to some random values 
- Restore the default context from the policy database back to the directory recursively

**From server1**

##### 1. Determine the current context on the directory and file:

```
ls -ldZ sedir1
```

```
ls -lZ sedir1/sefile1
```

The output indicates that SELinux user (user_u) and type (public_content_t) are currently applied to the directory and the file.

##### 2. Add (-a) the directory recursively to the policy database using the semanage fcontext command

```
sudo semanage fcontext -a -s user_u -t public_content_t \
'/tmp/sedir1(/.*)?'
```

The regular expression (/.*)? instructs the command to include all files and subdirectories under /tmp/sedir1. This expression is needed only if recursion is required. 

The above command added the context to the /etc/selinux/targeted/contexts/files/file_contexts.local file. You can use the cat command to view the content.

##### 3. Validate the addition by listing (-l) the recent changes (-C) in the policy database:

```
sudo semanage fcontext -Cl | grep sedir
```

##### 4. Change the current context on sedir1 to something random (staff_u/etc_t) with the chcon command:

```
sudo chcon -vu staff_u -t etc_t sedir1 -R
```

##### 5. The security context is changed successfully. Confirm with the ls command:

```
ls -ldZ sedir1
```

```
ls -lZ sedir1/sefile1
```

##### 6. Reinstate the context on the sedir1 directory recursively (-R) as stored in the policy database using the restorecon command:

```
sudo restorecon -Rv sedir1
```

The output confirms the restoration of the default context on the directory and the file. 

EXAM TIP: Use the combination of semanage and restorecon commands to add a custom file context to the SELinux policy and then apply it. This will prevent the file context from resetting to its original value in the event of SELinux relabeling (disabled to enforcing/permissive).

## Exercise 22-3: Add and Delete Network Ports

Perform this exercise on server10 as user1 with sudo where required. In this exercise, you will: 

- Add a non-standard network port (8010) to the SELinux policy database for use by the httpd service 
- Confirm the addition 
- Remove the port from the policy 
- Verify the deletion

**From server1**

##### 1. List (-l) ports for the httpd service as defined in the SELinux policy database:

```
sudo semanage port -l | grep ^http_port
```

The output reveals eight network ports the httpd process is currently allowed to listen on.

##### 2. Add (-a) port 8010 with type (-t) http_port_t and protocol (-p) tcp to the policy:

```
sudo semanage port -a -t http_port_t -p tcp 8010
```

##### 3. Confirm the addition:

```
semanage port -l | grep ^http_port
```

The new network port is visible in the outcome.

##### 4. Delete (-d) port 8010 from the policy and confirm:

```
sudo semanage port -d -p tcp 8010
```

```
sudo semanage port -l | grep ^http_port
```

The port is removed from the policy database. 

EXAM TIP: Any non-standard port you want to use for any service, make certain to add it to the SELinux policy database with the correct type.

## Exercise 22-4: Copy Files with and without Context

Perform this exercise on server10 as user1 with sudo where required. In this exercise, you will: 

- Create a file called sefile2 under /tmp and display its context 
- Copy this file to the /etc/default directory
- Observe the change in the context 
- Remove sefile2 from /etc/default, and copy it again to the same destination, ensuring that the target file receives the source file’s context

**From server1**

##### 1. Create file sefile2 under /tmp and show context:

```
touch /tmp/sefile2
```

```
ls -lZ /tmp/sefile2
```

The context on the file includes unconfined_u (user), object_r (role), user_tmp_t (type), and s0 (level).

##### 2. Copy this file to the /etc/default directory, and check the context again:

```
sudo cp /tmp/sefile2 /etc/default
```

```
ls -lZ /etc/default/sefile2
```

##### 3. Erase the /etc/default/sefile2 file, and copy it again with the --preserve=context option:

```
sudo rm /etc/default/sefile2
```

```
sudo cp --preserve=context /tmp/sefile2 /etc/default
```

##### 4. List the file to view the context:

```
ls -lZ /etc/default/sefile2
```

The original context (user_tmp_t) is preserved on the target file after the copy operation has finished.

## Exercise 22-5: View and Toggle SELinux Boolean Values

Perform this exercise on server10 as user1 with sudo where required. In this exercise, you will: 

- Display the current state of the Boolean nfs_export_all_rw 
- Toggle its value temporarily 
- Reboot the system 
- Flip its value persistently after the system has rebooted

**From server1**

##### 1. Display the current setting of the Boolean nfs_export_all_rw using three different commands—getsebool, sestatus, and semanage:

```
sudo getsebool -a | grep nfs_export_all_rw
```

```
sudo sestatus -b | grep nfs_export_all_rw
```

```
sudo semanage boolean -l | grep nfs_export_all_rw
```

##### 2. Turn off the value of nfs_export_all_rw using the setsebool command by simply furnishing “off” or “0” with it and confirm:

```
sudo setsebool nfs_export_all_rw off
```

```
sudo getsebool -a | grep nfs_export_all_rw
```

##### 3. Reboot the system and rerun the getsebool command to check the Boolean state:

```
sudo getsebool -a | grep nfs_export_all_rw
```

The value reverted to its previous state.

##### 4. Set the value of the Boolean persistently (-P or -m as needed) using either of the following:

```
sudo setsebool -P nfs_export_all_rw off
```

```
sudo semanage boolean -m --off nfs_export_all_rw
```

##### 5. Validate the new value using the getsebool, sestatus, or semanage command:

```
sudo getsebool nfs_export_all_rw
```

```
sudo sestatus -b | grep nfs_export_all_rw
```

```
sudo semanage boolean -l | grep nfs_export_all_rw
```

The command outputs confirm the permanent change.