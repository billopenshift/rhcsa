```
#
```

# Chapter 18 NFS and AutoFS

## Exercise 18-1: Export Share on NFS Server

Perform this exercise on server20 as user1 with sudo where required. In this exercise, you will: 

- Create a directory called /common 
- Export /common to server10 in read/write mode 
- Ensure that NFS traffic is allowed through the Linux firewall 
- Confirm the export

**This exercise on server2 (RHEL-VM2)**

```
[testpass@rh10tn1000-vbox ~] ssh user1@server2
```

##### 1. Install the NFS software called nfs-utils:

```
sudo dnf -y install nfs-utils
```

Follow the instructions outlined in “Exercise 10-1: Mount RHEL 10 ISO Persistently” and “Exercise 11-1: Configure Access to dnf Repositories” to ensure the above software installation works.

##### 2. Create /common directory to be exported as a share:

```
sudo mkdir /common
```

##### 3. Add full permissions to /common:

```
sudo chmod 777 /common
```

##### 4. Add the NFS service persistently to the Linux firewall to allow the NFS traffic to pass through it, and load the new rule:

```
sudo firewall-cmd --permanent --add-service nfs
```

```
sudo firewall-cmd --reload
```

Refer to Chapter 21 “The Linux Firewall” for details around the Linux firewall service.

##### 5. Start the NFS service and enable it to autostart at system reboots:

```
sudo systemctl --now enable nfs-server
```

##### 6. Verify the operational status of the NFS service:

```
sudo systemctl status nfs-server
```

##### 7. Open the /etc/exports file in a text editor and add an entry for /common to export it to server10 with read/write option:

```
vi /etc/exports
```

```
i
/common server10(rw)
<Esc>
:wq
```

##### 8. Export the entry defined in the /etc/exports file. The -a option exports all the entries listed in the file and -v displays verbose output

```
sudo exportfs -av
```

The NFS service is now set up on server20 with the /common share available for mounting on server10 (NFS client in this case). For practice, you can unexport the share by issuing the exportfs command with the -u flag as follows:

**Keep server2 terminal open**

---

## unexport example

Before proceeding, re-export the share using sudo exportfs -av.

```
exportfs -u server10:/common
```

---

## Exercise 18-2: Mount Share on NFS Client

Perform this exercise on server10 as user1 with sudo where required. In this exercise, you will: 

- Mount the /common share exported in Exercise 18-1 
- Create a mount point called /local 
- Mount the remote share manually
- Confirm the mount 
- Add the remote share to the file system table for persistence 
- Remount the share and confirm 
- Create a test file in the mount point 
- Confirm the file creation on the NFS server

**Open new terminal and connect to server1 (RHEL-VM1)**

```
[testpass@rh10tn1000-vbox ~] ssh user1@server1
```

##### 1. Install the NFS software called nfs-utils:

```
sudo dnf install -y nfs-utils
```

##### 2. Create /local mount point:

```
sudo mkdir /local
```

##### 3. Mount the share manually using the mount command:

```
sudo mount server20:/common /local
```

The remote share is successfully mounted on server10, and it can be accessed as any other local file system.

##### 4. Confirm the mount using either the mount or the df command:

```
mount | grep local
```

```
df -h | grep local
```

The mount command output displays the NFS protocol version (NFS4.2) and the default mount options used for the share.

##### 5. Open the /etc/fstab file and append the following entry for persistence:

```
sudo vi /etc/fstab
```

```
G
o
server20:/common /local nfs _netdev 0 0
<Esc>
:wq
```

The \_netdev option instructs the system to wait for networking to be available before attempting to mount the share.   

A mount point should be empty and must not be in use when an attempt is made to mount a share to it.

##### 6. Unmount the share manually using the umount command and remount it via the fstab file to validate the accuracy of the entry placed in the file

```
sudo umount /local
```

```
sudo mount -a
```

##### 7. Run mount and df -h again to verify the remounting.

```
df -h | grep loca
```

##### 8. Create a file called nfsfile under /local and verify:

```
touch /local/nfsfile
```

##### 9. Confirm the file creation on the NFS server (server20):

```
ls -l /local
```

---

### *Back on server2*

```
ls -l /common
```

**Keep both terminals open**

EXAM TIP: Do not forget to update the /etc/fstab file on the client. 

This completes the setup and testing of mounting, unmounting, and remounting of an NFS share on the client.

---

## Exercise 18-3: Access NFS Share (Direct Map)

Perform this exercise on server10 as user1 with sudo where required. In this exercise, you will: 

- Configure a direct map to automount the NFS share /common from server20 
- Install the relevant software
- Create a local mount point /autodir 
- Set up AutoFS maps to support the automatic mounting 
- Test access to the mount 

Note that /common is already mounted on the /local mount point via the fstab file. This setup should remain intact.

**Use server1**

##### 1. Install the AutoFS software package called autofs:

```
sudo dnf install -y autofs
```

##### 2. Create a mount point /autodir using the mkdir command:

```
sudo vi /etc/auto.master
```

```
G
o
/- /etc/auto.master.d/auto.dir
<Esc>
:wq
```

##### 3. Edit the /etc/auto.master file and add the following entry at the beginning of the file. This entry will point the AutoFS service to the auto.dir file for additional information.

```
sudo vi /etc/auto.master.d/auto.dir
```

```
G
o
/autodir server20:/common
<Esc>
:wq
```

##### 4. Create /etc/auto.master.d/auto.dir file and add the mount point, NFS server, and share information to it:

\*\*\*Not necessary autofs automatically create directory\*\*\*

##### 5. Start the AutoFS service now and set it to autostart at system reboots:

```
sudo systemctl enable --now autofs
```

##### 6. Verify the operational status of the AutoFS service. Use the -l and --no-pager options to show full details without piping the output to a pager program (the pg command in this case)

```
sudo systemctl status -l --no-pager autofs
```

##### 7. Run the ls command on the mount point /autodir and then issue the mount command to verify that the share is automounted and accessible:

```
ls /autodir
```

```
mount | grep autodir
```

Observe the above outcomes. An activity in the mount point (the ls command) caused AutoFS to mount the share /common on /autodir. The mount command output depicts the path of the AutoFS map (/etc/auto.master.d/auto.dir), the file system type (autofs), and the options used during the mount process. Wait for five minutes and run the mount command again. You will see that the AutoFS-managed mount has been automatically unmounted. A cd, ls, or another activity in the mount point will bring it back. 

This completes the AutoFS setup for an NFS share using a direct map.

## Exercise 18-4: Access NFS Share (Indirect Map)

Perform this exercise on server10 as user1 with sudo where required. In this exercise, you will: 

- Configure an indirect map to automount the NFS share /common from server20
- Install the relevant software Set up AutoFS maps to support automatic mounting 
- Observe that the specified mount point “autoindir” is created automatically under /misc. 

Note that /common is already mounted on the /local mount point via the fstab file and it is also configured via a direct map for automounting on /autodir. This setup should remain intact.

**Use server1**

##### 1. Install the autofs software package if it is not already there:

```
sudo dnf -y install autofs
```

##### 2. Confirm that the entry for the indirect map /misc in the /etc/auto.master file exists

```
grep "^/misc" /etc/auto.master
```

##### 3. Edit the /etc/auto.misc file and add the mount point, NFS server, and share information to it:

```
sudo vi /etc/auto.misc
```

```
G
o
autoindir server20:/common
<Esc>
:wq
```

##### 4. Start the AutoFS service now and set it to autostart at system reboots:

```
sudo systemctl enable --now autofs
```

##### 5. Verify the operational status of the AutoFS service. Use the -l and --no-pager options to show full details without piping the output to a pager program (the pg command in this case):

```
sudo systemctl status autofs -l --no-pager
```

##### 6. Run the ls command on the mount point /misc/autoindir and then grep for both auto.misc and autoindir on the mount command output to verify that the share is automounted and accessible:

```
ls /misc/autoindir
```

```
mount | grep auto
```

Observe the above outcomes. An activity in the mount point (ls command in this case) caused AutoFS to mount the share /common on /misc/autoindir. The mount command output illustrates the path of the AutoFS map (/etc/auto.misc), the auto-generated mount point (/misc/autoindir), file system type (autofs), and the options used during the mount process. You can use the same umbrella mount point /misc to mount additional auto-generated mount points. 

This mount point will automatically disappear after five minutes of idling. You can verify that by issuing the mount command again. A cd, ls, or another activity in the mount point will bring it back. 

This completes the AutoFS setup for an NFS share on the client using an indirect map.

## Exercise 18-5: Autofs and Home Directories

There are two portions for this exercise. Perform the first portion on server20 (NFS server) and the second portion on server10 (NFS client) as user1 with sudo where required. In the first portion, you will: 

- Create a user account named user30 with UID 3000 
- Add the /home directory to the list of NFS shares so that it becomes available for remote mount 

In the second portion, you will: 

- Create a user account named user30 with UID 3000, base directory /nfshome, and no home directory 
- Create an umbrella mount point called /nfshome for mounting the user home directory from the NFS server
- Install the relevant software 
- Establish an indirect map to automount the remote home directory of user30 under /nfshome 
- Observe that the home directory is automounted under /nfshome when you sign in as user30

### On server2

##### 1. Create a user account called user30 with UID 3000 (-u) and assign password “password1”:

```
sudo useradd -u 3000 user30
```

```
echo password1 | passwd --stdin user30
```

##### 2. Edit the /etc/exports file and add an entry for /home (do not modify or remove the previous entry):

```
sudo vi /etc/exports
```

```
G
o
/home server10(rw)
<Esc>
:wq
```

##### 3. Export all the shares listed in the /etc/exports file:

```
sudo exportfs -avr
```

---

### On server1

##### 1. Install the autofs software package if it is not already there:

```
sudo dnf install -y autofs
```

##### 2. Create a user account called user30 with UID 3000 (-u), base home directory location /nfshome (-b), no home directory (-M), and password “password1”:

```
sudo useradd -u 3000 -b /nfshome -M user30
```

```
echo password1 | passwd --stdin user30
```

For multiple user setup, you can replace “user30” with the & character, but ensure that those users exist on both the server and the client with consistent UIDs.

##### 3. Create the umbrella mount point /nfshome to automount the user’s home directory:

\*\*\*Correnction creating directory not necessary\*\*\*

##### 4. Edit the /etc/auto.master file and add the mount point and indirect map location to it:

```
sudo vi /etc/auto.master
```

```
G
o
/nfshome /etc/auto.master.d/auto.home
<Esc>
:wq
```

##### 5. Create the /etc/auto.master.d/auto.home file and add the following information to it:

```
sudo vi /etc/auto.master.d/auto.home
```

```
i
* -rw server20:/home/&
<Esc>
:wq
```

For multiple user setup, you can replace “user30” with the & character, but ensure that those users exist on both the server and the client with consistent UIDs.

##### 6. Start the AutoFS service now and set it to autostart at system reboots. This step is not required if AutoFS is already running and enabled.

```
sudo systemctl enable --now autofs
```

##### 7. Verify the operational status of the AutoFS service. Use the -l and --no-pager options to show full details without piping the output to a pager program (the pg command)

```
sudo systemctl status autofs --no-pager
```

##### 8. Log in as user30 and run the pwd, ls, and df commands for verification:

```
su - user30
```

```
pwd
```

```
ls -l
```

```
df -h .
```

The user is successfully logged in with their home directory automounted from the NFS server. The pwd command confirms the path. The df command verifies the NFS server name and the source home directory path for user30, as well as the mount location. You can also use the mount command and pipe the output to grep for user30 to view mount details (mount | grep user30). 

EXAM TIP: You must understand how to configure AutoFS for automounting remote user home directories.