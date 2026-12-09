# Chapter 10 Basic Package Managment

Perform this exercise on server1 as user1 with sudo where required. In this exercise, you will: 

- Attach the RHEL 10 ISO image to the RHEL10-VM1 in VirtualBox 
- Mount the image to /mnt directory to access and manipulate the software packages with the rpm command 
- Ensure that the image is automatically mounted on each system reboot 
- Confirm access to the packages by listing the subdirectories that store them

###### Log into server1

```
[testpass@rh10tn1000-vbox]$ ssh user1@server1
Password: testpass
```

### Exercise 10-1: Mount RHEL 10 ISO persistently

##### 1. Go to VirtualBox and make sure that the RHEL 10 image is attached to RHEL10-VM1 as depicted below:

See book image Kindle page 291

##### 2. Open the /etc/fstab file in the vim editor (or another editor of your choice) and add the following line entry at the end of the file to mount the DVD image (/dev/sr0) in read-only (ro) mode on the /mnt directory.

```
sudo vi /etc/fstab
```

- Move to end of file:

```
G
```

- Open a new line:

```
o
```

- Add:

```
/dev/sr0 /mnt iso9660 ro 0 0
```

- Save and quit:

```
<Esc>
:wq
```

/dev/sr0 represents the first optical drive device, and iso9660 is the standard file system format for optical media.

##### 3. Mount the file system as per the configuration defined in the /etc/fstab file using the mount command with the -a (all) option:

```
sudo mount -a
```

The command should return without displaying anything in the output. This will confirm that the new entry was placed correctly in the file. See Chapter 16 “Local File Systems and Swap Space” for details on mount and mount point concepts.

##### 4. Verify the mount using the df command:

```
df -h | grep mnt
```

The image and the packages therein can now be accessed via the /mnt directory just like any other local directory on the system.

##### 5. List the two directories—/mnt/BaseOS/Packages and /mnt/AppStream/Packages—that contain all the software packages (directory names are case sensitive):

```
ls -l /mnt/BaseOS/Packages/ | more
```

```
ls -l /mnt/AppStream/Packages/ | more
```

There are thousands of files in the two locations, each representing a single rpm package.

**Note:** Stay logged in to `RHEL10-VM1`.

---

## RPM Commands

```
rpm -qa
```

```
rpm -q perl
```

```
rpm -ql iproute
```

```
rpm -qd audit
```

```
rpm -qc cups
```

```
rpm -qf /etc/passwd
```

```
rpm -qi setup
```

```
rpm -qR chrony
```

```
rpm -qip /mnt/BaseOS/Packages/zsh*.rpm
```

```
rpm -q --whatrequires lvm2
```

```
sudo rpm -ivh /mnt/BaseOS/Pack*/zsh*.rpm
```

```
sudo rpm -Uvh /mnt/AppStream/Pack*/yara*.rpm
```

```
sudo rpm -Fvh /mnt/AppStream/Pack*/yara*.rpm
```

```
sudo rpm -ivh --replacepkgs /mnt/BaseOS/Pack*/zsh*.rpm
```

```
sudo rpm -ve yara
```

```
rpm -qf /etc/chrony.conf
```

```
sudo rpmtocpio /mnt/BaseOS/Pack*/chrony*.rpm | cpio -imd
```

```
find . -name chrony.conf
```

```
rpm -K /mnt/BaseOS/Pack*/chrony*.rpm
```

```
rpmkeys --import /etc/pki/rpm-gpg/RPM-GPG_KEY-redhat-release
```

```
rpm -K /mnt/BaseOS/Pack*/chrony*.rpm
```

```
rpm -q gpg-pubkey
```

```
rpm -qi gpg-pubkey-5a...
```

```
rpm -V at
```

```
ls -l /etc/sysconfig/atd
```

```
chmod -V 770 /etc/sysconfig/atd
```

```
rpm -V at
```

---

## Exercise 10-2: Perform Package Management Using rpm

Perform this exercise on server1 as user1 with sudo where required. In this exercise, you will: 

Verify the integrity and authenticity of a package called rmt located in the /mnt/BaseOS/Packages directory on the installation image 

- Install this package 
- Display basic information about the package 
- Show files it contains 
- List only documentation files 
- Verify package attributes 
- Erase the package

##### 1. Run find on /mnt/BaseOS/Packages to confirm that the rmt package is available:

```
sudo find /mnt -name "rmt*"
```

##### 2. Verify the integrity and credibility of the package:

```
rpmkeys -K /mnt/BaseOS/Pack*/rmt*.rpm
```

##### 3. Install the package:

```
sudo rpm -ivh /mnt/BaseOS/Pack*/rmt*.rpm
```

##### 4. Show basic information about the package:

```
rpm -qi rmt
```

##### 5. Show all the files the package contains:

```
rpm -ql rmt
```

##### 6. List only the documentation files the package has:

```
rpm -qd rmt
```

##### 7. Verify the attributes of each file in the package. Use verbose mode.

```
rpm -Vv rmt
```

##### 8. Remove the package:

```
sudo rpm -ve rmt
```