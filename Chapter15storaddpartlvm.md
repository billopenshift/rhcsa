# Chapter 15 Storage Management

```
sudo fdisk -l
```

---

## Exercise 15-1: Add Required Storage to server2

This exercise will add the required storage to server2 (RHEL10-VM2) using VirtualBox. In this exercise, you will: 

- Start VirtualBox and add 4 x 400 MB disks to server2 in preparation for exercises in this and the next chapter.

*STEPS 1-10: (Disks have already been added in VirtualBox)*

```
[testpass@rh10tp1000-vbox ~]$ ssh user1@server2
Password: testpass
```

##### 11. four new disks added to server2 are sdb, sdc, sdd, and sde.

```
lsblk
```

Ensure server2 has these four disks before proceeding, as subsequent exercises depend on this configuration. 

This concludes the exercise for storage addition to server2.

**Note:** Stay logged into `RHEL10-VM2` for the rest of the lab.

---

## Exercise 15-2: Create MBR/GPT Partitions

Perform this exercise on server2 as user1 with sudo where required. In this exercise, you will:

- Assign partition type “msdos” to /dev/sdb for using it as an MBR disk 
- Create and confirm a 100 MB primary partition on the disk

##### 1. Execute parted on /dev/sdb to view the partition information:

```
sudo parted /dev/sdb print
```

There is an error on line 1 of the output. The error indicates no partition table exists. The disk must be labeled before it can be partitioned.

##### 2. Create an “msdos” (MBR) partition table using mklabel. This operation needs to be performed only once on a disk.

```
sudo parted /dev/sdb mklabel msdos
```

```
sudo parted /dev/sdb print
```

The print subcommand confirms the successful application of the label.   

For GPT, use “sudo parted /dev/sdb mklabel gpt”.

##### 3. Create a 100 MB primary partition starting at 1 MB (beginning of the disk) using mkpart:

```
sudo parted /dev/sdb mkpart primary 1 101m
```

##### 4. Verify the new partition with print:

```
sudo parted /dev/sdb print
```

Partition numbering starts at 1.

##### 5. Confirm the new partition with the lsblk command:

```
lsblk /dev/sdb
```

The device file for the first partition on the sdb disk is sdb1 as identified on the bottom line. The partition size is 95 MB.   

Different tools may report slightly different sizes due to rounding or unit conversion.

##### 6. Check the /proc/partitions file also:

```
cat /proc/partitions | grep sdb
```

The virtual file is also updated with the new partition information. This completes the steps for creating and verifying an MBR partition using the parted command.   

The parted command manages both MBR and GPT partitions with nearly identical syntax. The only difference is specifying “msdos” or “gpt” when creating the partition table with mklabel. Subsequent operations like mkpart and rm work identically for both schemes.

## Exercise 15-3: Delete an MBR/GPT Partition

Perform this exercise on server2 as user1 with sudo where required. In this exercise, you will: 

- Delete the sdb1 partition created in Exercise 15-2 
- Confirm the deletion

##### 1. Execute parted on /dev/sdb with the rm subcommand to remove partition 1:

```
sudo parted /dev/sdb rm 1
```

##### 2. Confirm the partition deletion with print:

```
sudo parted /dev/sdb print
```

The partition no longer exists.

##### 3. Check the /proc/partitions file

```
cat /proc/partitions | grep sdb
```

The virtual file has the partition entry deleted as well. Run the lsblk command for additional verification. The partition is now removed.   

The procedure for deleting MBR and GPT partitions is identical using the parted command.

## BOOK LVM Commands

```
sudo pvs
```

```
sudo vgs
```

```
sudo vgdisplay rhel | grep 'PEsize'
```

```
sudo lvs
```

```
sudo lvdisplay /dev/rhel/root
```

---

## Exercise 15-4: Create Physical Volume and Volume Group

Perform this exercise on server2 as user1 with sudo where required. In this exercise, you will: 

- Initialize one partition sdc1 (90 MB) and one disk sdd for use in LVM 
- Create a volume group called vgbook with PE size 16 MB, and add both physical volumes to it 
- List and display the volume group and the physical volumes

##### 1. Create a partition of size 90 MB on sdc using the parted command and confirm. You need to label the disk first, as it is a new disk.

```
sudo parted /dev/sdc mklabel msdos
```

```
sudo parted /dev/sdc mkpart primary 1 91m
```

```
sudo parted /dev/sdc print
```

The print subcommand confirms the creation of the partition. It is the first partition on the disk.

##### 2. Initialize the sdc1 partition and the sdd disk using the pvcreate command. Note that there is no need to apply a disk label on sdd with parted as LVM does not require it.

```
sudo pvcreate /dev/sdc1 /dev/sdd -v
```

The command generated a verbose output. You now have two physical volumes available for use.

##### 3. Create vgbook volume group using the vgcreate command and add the two physical volumes to it. Use the -s option to specify the PE size in MBs.

```
sudo vgcreate -vs 16 vgbook /dev/sdc1 /dev/sdd
```

The above command combines the two options with a single hyphen.

##### 4. List the volume group information:

```
sudo vgs vgbook
```

The total capacity available in the vgbook volume group is 464 MB.

##### 5. Display detailed information about the volume group and the physical volumes it contains

```
sudo vgdisplay -v vgbook
```

The verbose output includes the physical volume attributes as well. There are 29 PEs in the volume group (5 in sdc1 and 24 in sdd), and each PE is 16 MB in size. The collective size of all the physical volumes represents the total size of the volume group, which is 29 x 16 = 464 MB.

##### 6. List the physical volume information:

```
sudo pvs
```

The output shows the physical volumes in vgbook, along with their utilization status.

##### 7. Display detailed information about the physical volumes:

```
sudo pvdisplay /dev/sdc1
```

```
sudo pvdisplay /dev/sdd
```

Once a partition or disk is initialized and added to a volume group, they are treated identically within the volume group. LVM does not prefer one over the other.

## Exercise 15-5: Create Logical Volumes

Perform this exercise on server2 as user1 with sudo where required In this exercise, you will: 

- Create two logical volumes, lvol0 and lvbook1, in the vgbook volume group 
- Use 200 MB for lvol0 and 260 MB for lvbook1 from the available pool of space 
- Display the details of the volume group and the logical volumes

##### 1. Create a logical volume with the default name lvol0 using the lvcreate command. Use the -L option to specify the logical volume size, 200 MB. You may use the -v, -vv, or -vvv option with the command for verbosity.

```
sudo lvcreate -vL 200 vgbook
```

The size for the logical volume can be specified in units such as MBs, GBs, TBs, or as a count of LEs; however, MB is the default if no unit is specified (see the previous command). The size of a logical volume is always in multiples of the PE size. For instance, logical volumes created in vgbook with the PE size set at 16 MB can be 16 MB, 32 MB, 48 MB, 64 MB, and so on. The output above indicates that the logical volume is 208 MB (16 x 13), and not 200 MB as specified.

##### 2. Create lvbook1 of size 260 MB (16 x 16) using the lvcreate command. Use the -l switch to specify the size in logical extents and -n for the custom name. You may use -v for verbose information.

```
sudo lvcreate -l 16 -n lvbook1 vgbook
```

##### 3. List the logical volume information:

```
sudo lvs
```

Both logical volumes are listed in the output with their attributes and sizes.

##### 4. Display detailed information about the volume group including the logical volumes:

```
sudo vgdisplay -v vgbook
```

```
sudo lvdisplay /dev/vgbook/lvol0
```

Alternatively, you can run the following to view only the logical volume details:

```
sudo lvdisplay /dev/vgbook/lvbook1
```

Review the attributes of the logical volumes as detailed above.

## Exercise 15-6: Extend a Volume Group and a Logical Volume

Exercise 15-6: Extend a Volume Group and a Logical Volume Perform this exercise on server2 as user1 with sudo where required. In this exercise, you will: 

- Add another partition sdc2 of size 158 MB to vgbook to increase allocatable space in the volume group 
- Initialize the new partition prior to adding it to the volume group 
- Increase the size of lvbook1 to 400 MB from 256 MB 
- Display basic information for the physical volumes, volume group, and logical volume

##### 1. Create a partition of size 158 MB on sdc using the parted command. Display the new partition to confirm the partition number and size.

```
sudo parted /dev/sdc mkpart primary 92 250
```

```
sudo parted /dev/sdc set 2 lvm on
```

```
sudo parted /dev/sdc prin
```

##### 2. Initialize sdc2 using the pvcreate command

```
sudo pvcreate /dev/sdc2
```

##### 3. Extend vgbook by adding the new physical volume to it:

```
sudo vgextend vgbook /dev/sdc2
```

##### 4. List the volume group:

```
sudo vgs
```

The output reflects the addition of a third physical volume to vgbook. The total capacity of the volume group has now increased to 608 MB with 144 MB free.

##### 5. Extend lvbook1 to 400 MB by adding 144 MB using the lvextend command:

```
sudo lvextend -L +144 /dev/vgbook/lvbook1
```

TIP: Make sure the expansion of a logical volume does not affect the file system and the data it contains. More details in Chapter 16.

##### 6. Issue vgdisplay on vgbook with the -v switch for the updated details:

```
sudo vgdisplay -v vgbook
```

The output will show information about the volume group and the logical and physical volumes it contains. It will reflect the updates made in this exercise. In fact, each time a volume group or a logical volume is resized, vgdisplay will reflect those changes. The above output will display three physical volumes with the combined allocatable space grown to 608 MB. The number of PEs will have increased to 38, with all of them allocated to logical volumes and 0 unused. The Logical Volume sections will display the updated information for the logical volumes. And at the very bottom, the three physical volumes will show with their device names, and total and available PEs in each.

##### 7. View a summary of the physical volumes:

```
sudo pvs
```

##### 8. View a summary of the logical volumes:

```
sudo lvs
```

---

## Exercise 15-7: Rename, Reduce, Extend, and Remove Logical Volumes

Perform this exercise on server2 as user1 with sudo where required. In this exercise, you will: 

- Rename lvol0 to lvbook2 
- Decrease the size of lvbook2 to 50 MB Add 32 MB to lvbook2 
- Remove both logical volumes 
- Display the summary for the volume groups, logical volumes, and physical volumes

##### 1. Rename lvol0 to lvbook2 using the lvrename command and confirm with lvs:

```
sudo lvrename vgbook lvol0 lvbook2
sudo lvs
```

##### 2. Reduce the size of lvbook2 to 50 MB with the lvreduce command. Specify the absolute desired size for the logical volume.

```
sudo lvreduce -L 50 /dev/vgbook/lvbook2
```

```
y
```

##### 3. Add 32 MB to lvbook2 with the lvresize command:

```
sudo lvresize -L +32 /dev/vgbook/lvbook2
```

##### 4. Use the pvs, lvs, vgs, and vgdisplay commands to view the updated allocation.

```
sudo pvs
```

```
sudo lvs
```

```
sudo vgs
```

```
sudo vgdisplay
```

##### 5. Remove both lvbook1 and lvbook2 logical volumes using the lvremove command. Use the -f option to suppress the “Do you really want to remove active logical volume” message.

```
sudo lvremove /dev/vgbook/lvbook1 -f
```

```
sudo lvremove /dev/vgbook/lvbook2 -f
```

Removing a logical volume is a destructive task. Ensure that you perform a backup of any data in the target logical volume prior to deleting it. You must unmount the file system or disable swap in the logical volume. See Chapter 16 on how to unmount a file system and disable swap.

##### 6. Execute the vgdisplay command and grep for “Cur LV” to see the number of logical volumes currently available in vgbook. It should show 0, as you have removed both logical volumes.

```
sudo vgdisplay vgbook | grep "Cur LV"
```

---

## Exercise 15-8: Reduce and Remove a Volume Group

Perform this exercise on server2 as user1 with sudo where required. In this exercise, you will: 

- Reduce vgbook by removing the sdc2 and sdd physical volumes from it 
- Remove the volume group 
- Confirm the deletion of the volume group and the logical volumes

##### 1. Remove sdc2 and sdd physical volumes from vgbook by issuing the vgreduce command:

```
sudo vgreduce vgbook /dev/sdc2 /dev/sdd
```

##### 2. Remove the volume group using the vgremove command. This will also remove the last physical volume, sdc1, from it.

```
sudo vgremove vgbook
```

You can also use the -f option with the vgremove command to force the volume group removal even if it contains logical and physical volumes.   

Remember to proceed with caution whenever you perform reduce and erase operations.

##### 3. Execute the vgs and lvs commands for confirmation

```
sudo vgs
```

```
sudo lvs
```

---

## Exercise 15-9: Uninitialize Physical Volumes

- Perform this exercise on server2 as user1 with sudo where required. In this exercise, you will: 
- Uninitialize all three physical volumes—sdc1, sdc2, and sdd—by deleting the LVM structural information from them 
- Confirm the above action
- Remove the partitions from the sdc disk 
- Verify that all disks used in Exercises 15-6 to 15-10 are now in their original raw state

##### 1. Remove the LVM structures from sdc1, sdc2, and sdd using the pvremove command:

```
sudo pvremove /dev/sdc1 /dev/sdc2 /dev/sdd
```

##### 2. Confirm the removal using the pvs command:

```
sudo pvs
```

The partitions and the disk are now back to their raw state and can be repurposed.

##### 3. Remove the partitions from sdc using the parted command:

```
sudo parted /dev/sdc rm 1; sudo parted /dev/sdc rm 2
```

##### 4. Verify that all disks used in previous exercises have returned to their original raw state using the lsblk command:

```
lsblk
```

##### 5. Clear partition and LVM signatures from the sdc and sdd disks using the wipefs command. This is to ensure that you do not see any warning messages the next time you use these disks:

```
sudo wipefs -a /dev/sdc
```

```
sudo wipefs -a /dev/sdd
```
