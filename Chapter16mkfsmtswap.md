# Chapter 16 mkfs mount and swap

```
mount -t xfs
```

```
sudo xfs_admin -u /dev/sda2
```

```
sudo blkid /dev/sda2
```

```
sudo lsblk -f /dev/sda2
```

```
sudo xfs_admin -l /dev/sda2
```

```
sudo lsblk -f /dev/sda2
```

```
sudo umount /boot
```

```
sudo xfs_admin -L bootfs /dev/sda2
```

```
sudo umount /boot
```

```
sudo xfs_admin -L bootfs /dev/sda2
```

```
df -h
```

```
du -sh /usr/bin
```

```
du -sc /usr/bin
```

---

## Exercise 16-1: Create and Mount EXT4, VFAT, and XFS Partitions

Perform this exercise on server2 as user1 with sudo where required. In this exercise, you will: 

- Create 2 x 150 MB partitions on the /dev/sdb disk
- Initialize partition 1 with the Ext4 and partition 2 with VFAT file system types 
- Create an XFS file system on the entire /dev/sdc disk 
- Identify UUIDs for the three file systems 
- Define file systems for persistence using UUIDs 
- Create mount points called /ext4fs1, /vfatfs1, and /xfsfs1 
- Mount all three file systems 
- Verify the mount and their current usage

**server2 or RHEL-VM2**

```
[testpass@rh10tn1000-vbox ~]$ ssh user1@server2
```

##### 1. Create a GPT partition table on sdb using the parted command:

```
sudo parted /dev/sdb mklabel gpt
```

```
Yes
```

##### 2. Create 2 x 150 MB primary partitions on sdb with parted:

```
sudo parted /dev/sdb mkpart primary 1 151m
```

```
sudo parted /dev/sdb mkpart primary 152 302m
```

##### 3. Initialize the first partition (sdb1) with Ext4 file system type using the mkfs command:

```
sudo mkfs -t ext4 /dev/sdb1
```

##### 4. Initialize the second partition (sdb2) with VFAT file system type using the mkfs command:

```
sudo mkfs -t vfat /dev/sdb2
```

##### 5. Initialize the whole disk (sdc) with the XFS file system type using the mkfs.xfs command. The -f option forces creation, overwriting any existing data.

```
sudo mkfs.xfs /dev/sdc -f
```

##### 6. View UUIDs of the new file systems using the lsblk command:

```
sudo lsblk -f /dev/sdb /dev/sdc
```

##### 7. Open the /etc/fstab file, go to the end of the file, and add entries for the file systems using their UUIDs

```
vi /etc/fstab
```

```
G
o
<UUIDFROMLSBLKOUTPUT> /ext4fs1 ext4 defaults 0 0
<UUIDFROMLSBLKOUTPUT> /vfatfs1 vfat defaults 0 0
<UUIDFROMLSBLKOUTPUT> /xfsfs1  xfs  defaults 0 0
<Esc>
:wq
```

##### 8. Create mount point directories /ext4fs1, /vfatfs1, and /xfsfs1 for the three file systems:

```
sudo mkdir /ext4fs1 /vfatfs1 /xfsfs1
```

##### 9. Mount the new file systems using the mount command. This command will fail if there are any invalid or missing information in the file.

```
sudo mount -a
```

Always validate the fstab file by running the above command after modifying the file and before rebooting the system. This command attempts to mount all entries and will report errors if it finds inconsistencies in the file, allowing you to fix them without risking an unbootable system.

##### 10. Run the systemctl command to notify the systemd daemon to use the updated fstab file:

```
sudo systemctl daemon-reload
```

##### 11. View the mount and availability status as well as the types of all three file systems using the df command:

```
df -hT
```

The output verifies the creation and current usage of the three file systems. They are added to the fstab file for persistence. A system reboot at this point will remount them automatically. These file systems can now be used to store files.

**Note:** Stay logged into `server2`.

---

## Exercise 16-2: Create and Mount EXT4 and XFS on LVM

Perform this exercise on server2 as user1 with sudo where required. In this exercise, you will: 

- Create a volume group called vgfs using sdd disk as a physical volume with PE size 8 MB 
- Create a logical volume called ext4vol of size 70 MB 
- Create a logical volume called xfsvol of size 320 MB 
- Initialize the first logical volume with the Ext4 file system type 
- Initialize the second logical volume with the XFS file system type 
- Ensure both file systems are persistently defined using their logical volume device filenames 
- Create mount points called /ext4fs2 and /xfsfs2 
- Mount the file systems 
- Verify the mount and their current usage

##### 1. Initialize the sdd disk for use in LVM using the pvcreate command. Ignore any warning message that appears.

```
sudo pvcreate /dev/sdd
```

##### 2. Create the volume group vgfs with a PE size of 8 MB using the physical volume:

```
sudo vgcreate -s 8 vgfs /dev/sdd
```

The PE size is not easy to alter after a volume group creation, so ensure it is defined as required at creation.

##### 3. Create a logical volume ext4vol of size 70 MB in vgfs using the lvcreate command:

```
sudo lvcreate -n ext4vol -L 70 vgfs
```

##### 4. Create a logical volume xfsvol of size 320 MB in vgfs using the lvcreate command:

```
sudo lvcreate -n xfsvol -L 320 vgfs
```

##### 5. Format the ext4vol logical volume with the Ext4 file system type using the mkfs.ext4 command

```
sudo mkfs.ext4 /dev/vgfs/ext4vol
```

You may alternatively use sudo mkfs -t ext4 /dev/vgfs/ext4vol.

##### 6. Format the xfsvol logical volume with the XFS file system type using the mkfs.xfs command:

```
sudo mkfs.xfs /dev/vgfs/xfsvol
```

You may use sudo mkfs -t xfs /dev/vgfs/xfsvol instead.

##### 7. Open the /etc/fstab file, go to the end of the file, and append entries for the file systems for persistence using their device files

```
sudo vi /etc/fstab
```

```
G
o
/dev/vgfs/ext4vol /ext4fs2 ext4 defaults 0 0
/dev/vgfs/xfsvol  /xfsfs2  xfs  defaults 0 0
<Esc>
:wq
```

##### 8. Create mount points /ext4fs2 and /xfsfs2 using the mkdir command:

```
sudo mkdir /ext4fs2 /xfsfs2
```

##### 9. Run the systemctl command to notify the systemd daemon to use the updated fstab file:

```
sudo mount -a
```

Fix any issues in the file if reported.

##### 10. Run the systemctl command to notify the systemd daemon to use the updated fstab file:

```
sudo systemctl daemon-reload
```

##### 11. View the mount and availability status as well as the types of the new LVM file systems using the df command:

```
lsblk /dev/sdd
```

```
df -hT | grep fs2
```

The lsblk command output illustrates the LVM logical volumes (ext4vol and xfsvol), the disk they use (sdd), the sizes (72 MB and 320 MB), and the mount points (/ext4fs2 and /xfsfs2) where the file systems are connected to the directory structure. 

The df command shows the size and usage information. Both file systems are added to the fstab file for persistence, meaning future system reboots will remount them automatically. They can now be used to store files.

## Exercise 16-3: Resize EXT4 and XFS in LVM

Perform this exercise on server2 as user1 with sudo where required. In this exercise, you will: 

- Create a 100 MB partition on sdb disk and add it to the vgfs volume group created in Exercise 16-2 
- Extend the ext4vol logical volume along with the file system it contains by 40 MB using two separate commands
- Extend the xfsvol logical volume along with the file system it contains by 40 MB using a single command 
- Verify the new sizes

##### 1. Add a 100 MB partition to sdb disk and confirm:

```
sudo parted /dev/sdb mkpart primary 303 404
```

```
sudo parted /dev/sdb print
```

The new partition is sdb3.

##### 2. Initialize the new partition and add it to vgfs:

```
sudo pvcreate /dev/sdb3
```

```
sudo vgextend vgfs /dev/sdb3
```

##### 3. Confirm the new size of vgfs using the vgs and vgdisplay commands

```
sudo vgs
```

```
sudo vgdisplay vgfs
```

There are now two physical volumes in the volume group and the total size increased to 480 MB.

##### 4. Extend ext4vol as well as the file system it contains by 40 MB using the lvextend and fsadm command pair. Make sure to use uppercase L to specify the size. The default unit is MB. The plus sign (+) signifies an addition to the current size.

```
sudo lvextend -L +40 /dev/vgfs/ext4vol
```

```
sudo fsadm resize /dev/vgfs/ext4vol
```

The resize subcommand instructs the fsadm command to grow the file system to the full length of the logical volume.

##### 5. Extend xfsvol and the file system (-r) it holds by (+) 40 MB using the lvresize command:

```
sudo lvresize -r -L +40 /dev/vgfs/xfsvol
```

##### 6. Verify the new extensions to both logical volumes using the lvs command. You can also use the lvdisplay or vgdisplay command instead.

```
sudo lvs | grep vol
```

##### 7. Check the new sizes and the current mount status for both file systems using the df and lsblk commands:

```
df -hT | grep -E 'ext4vol|xfsvol'
```

```
lsblk /dev/sdd /dev/sdb
```

The outputs reflect the new sizes for both file systems. The discrepancy in file system sizes reported by the two commands is normal.

## Swap Space and Management

```
free -ht
```

```
cat /proc/meminfo | grep -E 'Mem|Swap'
```

---

## Exercise 16-4: Create and Activate Swap Partition/LVM

Perform this exercise on server2 as user1 with sudo where required. In this exercise, you will: 

- Create one swap area in a new 120 MB sde1 partition using the mkswap command 
- Create another swap area in a 250 MB logical volume called swapvol in vgfs. 
- Create a partition called sde2 and add it to vgfs. 
- Add their entries to fstab file for persistence using the UUID and priority 1 for the partition swap and the device file and priority 2 for the logical volume swap 
- Activate both swap areas and verify activation 

EXAM TIP: Use the lsblk command to determine available disk space before performing any storage management tasks.

##### 1. Use parted to label the sde disk as it has not been used so far:

```
sudo parted /dev/sde mklabel gpt
```

##### 2. Create two partitions of sizes 120 MB and 250 MB, and confirm

```
sudo parted /dev/sde mkpart primary 1 121
```

```
sudo parted /dev/sde mkpart primary 122 371
```

```
sudo parted /dev/sde print
```

The output confirms the creation of two partitions.

##### 3. Initialize the second partition and add it to vgfs:

```
sudo pvcreate /dev/sde2
```

```
sudo vgextend vgfs /dev/sde2
```

##### 4. Create logical volume swapvol in vgs using the lvcreate command. There should be 29 x 8 MB LEs available from the sde2 physical volume. Use sudo vgdisplay -v vgfs to confirm.

```
sudo lvcreate -l 29 -n swapvol vgfs
```

##### 5. Construct swap structures in sde1 and swapvol using the mkswap command:

```
sudo mkswap /dev/sde1
```

```
sudo mkswap /dev/vgfs/swapvol
```

##### 6. Edit the fstab file and add entries for both swap areas for auto-activation on reboots. Obtain the UUID for partition swap with lsblk -f /dev/sde1 and use the device file for logical volume. Specify their priorities.

```
vi /etc/fstab
```

```
G
o
<UUIDCOPYPASTEOUTPUT4A> swap swap pri=1 0 0
/dev/vgfs/swapvol       swap swap pri=2 0 0
<Esc>
:wq
```

EXAM TIP: You will not be receiving any credits for this work if you forget to add correct entries to the fstab file.

##### 7. Determine the current amount of swap space using the swapon command:

```
sudo swapon
```

There is one 2 GB swap area.

##### 8. Activate the new swap regions using the swapon command:

```
sudo swapon -a
```

The command will display errors if it finds any syntax or other issues with the swap entries in the fstab file.

##### 9. Confirm the activation using the swapon command or by viewing the /proc/swaps file:

```
sudo swapon
```

```
cat /proc/swaps
```

Both swap spaces are active. Their sizes and priorities are also visible. The device mapper device files for the logical volumes and the device file for the partition swap are also exhibited.

##### 10. Issue the free command to view the reflection of swap numbers on the Swap and Total lines:

```
free -ht
```

The total swap is now 2.3 GB. This concludes the exercise.