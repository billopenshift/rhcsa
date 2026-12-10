```
#
```

# Chapter 13 Boot Process-Grub and Kernel

```
nl /etc/default/grub
ls -l /etc/grub.d
```

```
cat /boot/grub2/grubenv
```

---

## Exercise 13-1: Change Default System Boot Timeout

Perform this exercise on server1 as user1 with sudo where required. In this exercise, you will: 

- Change the default system boot timeout value to 8 seconds persistently 
- Validate the change

```
[testpass@rh10tp1000-vbox ~]$ ssh user1@server1
```

1. **Edit the /etc/default/grub file and change the setting as follows:**

```
sudo vi /etc/default/grub
```

*(Hint: change timeout from 5 to 8)*

```
:s/5/8
:wq
```

##### 2. **Execute the grub2-mkconfig command to reproduce grub.cfg:**

```
sudo grub2-mkconfig -o /boot/grub2/grub.cfg
```

##### 3. **Restart the system with sudo reboot and confirm the new timeout value when GRUB2 menu appears.**

```
sudo reboot
```

---

## Exercise 13-2: Reset the root User Password

Perform this exercise on server1. For this exercise, assume that the root user password is lost or forgotten, and it must be reset. In this exercise, you will: 

- Terminate the boot process at an early stage and reset the root password.

**Perform this lab on node2 on your KVM host**

**Use RHCSA Access Portal to log into the ESXi Host Client.  Click on the rh93testpass1###-kvm and log in if necessary.**

**If the VMM manager is not running. Click RedHat Activities then 3×3 dots  in dash or dock. Then double click  Virtual Machine Manager.**

![Screenshot 2026-05-14 at 8.35.11 AM (3).png](.attachments.803/Screenshot%202026-05-14%20at%208.35.11%E2%80%AFAM%20%283%29.png)

If necessary use testpass as the password if prompted for Authentication.

![VMM](.attachments.651/Screenshot%202026-06-18%20at%207.10.29%E2%80%AFAM.png)

Left Click on the rhel10-rootlvm to select then Click Open

![Console on vm](.attachments.651/Screenshot%202026-06-18%20at%207.12.31%E2%80%AFAM.png)

**Click the Poweron  button and very quickly click inside of vm  to Interrupt GRUB menu (press any key).**

##### 1. Interact with GRUB2 by pressing a key before the autoboot times out. Highlight the rescue kernel entry in the GRUB2 menu and press e to enter edit mode. Scroll down to the line entry that begins with the keyword “linux” and press the End key to go to the end of that line:

![GRUB menu ](.attachments.651/Screenshot%202026-06-18%20at%207.15.06%E2%80%AFAM.png)

**Select either boot entry and Press e to edit the entry**

##### 2. Move cursor to Modify the kernel string and append “init=/bin/bash” to the end of the line. It should look like

```
init=/bin/bash
```

![Modify linux line ](.attachments.651/Screenshot%202026-06-18%20at%207.17.36%E2%80%AFAM.png)

##### 3. Press Ctrl+x when done. The system mounts the root file system read-only on the / directory, and provide you direct access to the root shell without starting the systemd service. You can verify the mount point by running the pwd command:

```
Ctrl+x
```

##### 4. Remount the root file system in read/write mode to allow the passwd command to modify the /etc/shadow file and replace the password:

```
mount -o remount,rw /
```

##### 5. Enter a new password for root using the passwd command:

```
passwd
```

##### 6. Create a hidden file named .autorelabel to instruct the operating system to run SELinux relabeling on all files, including the /etc/shadow file, before the next reboot. This is to ensure compliance with SELinux policy

```
touch /.autorelabel
```

SELinux is discussed in detail in Chapter 22 “Security Enhanced Linux”.

##### 7. Issue the exec /sbin/init command to initiate the relabeling process followed by restarting the system using the default kernel:

```
exec /sbin/init
```

---

## BOOK Kernel Commands

```
rpm -qa | grep ^kernel
```

```
uname -r
```

```
ls -l /boot
```

```
ls -l /boot/grub2
```

```
ls -l /boot/loader/entries
```

```
cat /boot/loader/entries/*
```

```
ls -l /proc
```

```
cat /proc/cpuinfo
```

```
cat /proc/meminfo
```

```
ls -l /usr/lib/modules
```

```
ls -l /usr/lib/modules/$(uname -r)
```

```
ls -l /usr/lib/modules/$(uname -r)/kernel/drivers
```

---

## Exercise 13-3: Download and Install a New Kernel

Perform this exercise on server1 as user1 with sudo where required. In this exercise, you will: 

- Download the latest available kernel packages from the Red Hat Customer Portal 
- Install kernel packages 
- Ensure that the existing kernel and its configuration remain intact

**Note: Optional**

1. **Check the version of the running kernel**

```
uname -r
```

1. **List the kernel packages currently installed:**

```
rpm -qa | grep kernel
```

**3-9 See Ghori book pg 291 to download kernel rpms. Access the Red Hat Customer Portal webpage at access.redhat.com and click Log In to sign in to the portal using the student credentials**

##### 10. List the packages after moving them:

```
ls /tmp/kernel*
```

##### 11. Install all the packages at once using the dnf command:

```
sudo dnf install /tmp/kernel* -y
```

##### 12. Confirm the installation:

```
sudo dnf list installed kernel*
```

##### 13. The /boot/grub2/grubenv file now has the directive “saved_entry” set to the new kernel, which implies that this new kernel will boot on the next system restart:

```
cat /boot/grub2/grubenv
```

##### 14. Reboot the system. You will see the new kernel entry in the GRUB2 boot list at the top. The system will autoboot this new default kernel

```
sudo reboot
```

##### 15. Run the uname command after the system has been booted up to confirm the loading of the new kernel:

```
uname -r
```

##### 16. You can also view the contents of the version and cmdline files under /proc to verify the active kernel:

```
cat /proc/version
```