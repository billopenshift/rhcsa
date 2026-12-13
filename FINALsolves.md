##### Node 1 (all commands run as root unless specified)

##### 1. nmtui

##### 2. vi /etc/yum.repos.d/local.repo

\[BaseOS\]  
name=baseos  
baseurl=http://testserver.example.com/BaseOS  
enabled=1  
gpgcheck=0

\[AppStream\]  
name=appstream  
baseurl=http://testserver.example.com/AppStream  
enabled=1  
gpgcheck=0

##### 3. crontab -e -u testpass

23 14 \* \* \* echo hello

##### 4. grep seismic /usr/share/dict/words > /root/strings

##### 5. mkdir -p /find/largefiles

**find /etc -type f -size +5M -exec cp {} /find/largefiles \\;**

**find / -user apache > /root/apache**

##### 6. NOT AS ROOT, WHATEVER USER IT ASKS FOR

##### **su - testpass**

```
   vi ~/.bashrc 
    umask 222
```

##### 7. **groupadd -g 9999 fungroup**

**useradd -G fungroup mary**

**useradd -G fungroup alice**

**useradd -s /sbin/nologin bobby**

**passwd mary**

**passwd alice**

##### 8. **useradd -u 5454 user54**

##### 9. **vi /etc/chrony.conf**

*Change pool line to:*

pool   testserver.example.com iburst

**systemctl enable -now chronyd**

**systemctl restart chronyd**

**chronyc sources**

**chronyc tracking**

##### 10. tar cvf /root/backup.tar /usr/local

**dnf -y install bzip2**

**bzip2 /root/backup.tar**

##### 11. semanage port -l

##### semanage port -a -t http_port_t -p tcp 82

**systemctl enable --now httpd**

##### 12. dnf -y install autofs

**vi /etc/auto.master**

/rhome /etc/auto.home

**vi /etc/auto.home**

remote -rw testserver.example.com:/home/remote

**systemctl enable --now autofs**

**su - remote**

**13. dnf -y install checkfile**

##### vi /usr/local/bin/checkfile

#!/bin/bash  
date >> /var/tmp/file

 **vi /etc/systemd/system/check-log-file.service**

\[Unit\]  
Description=Check /var/tmp/file status

\[Service\]  
Type=oneshot  
ExecStart=/usr/local/bin/checkfile

**vi /etc/systemd/system/check-log-file.timer**

\[Unit\]  
Description=Run check-log-file every minute

\[Timer\]  
OnCalendar=\*-\*-\* \*:\*:00

\[Install\]  
WantedBy=timers.target

 **systemctl daemon-reload**

**systemctl enable --now check-log-file.timer**

**systemctl list-timers | grep check-log-file**

## Node2

##### 1. Reset root password. Poweron node2, interrupt grub, edit the boot entry and append to linux line:

init=/bin/bash  
CTRL-X to boot

**bash#  mount -o remount,rw  /**  
**bash#  passwd**  
…  
…  
**bash#  touch /.autorelabel**  
**bash#   exec /sbin/init**

##### 2. vi /etc/yum.repos.d/local.repo

\[BaseOS\]  
name=baseos  
baseurl=http://testserver.example.com/BaseOS  
enabled=1  
gpgcheck=0

\[AppStream\]  
name=appstream  
baseurl=http://testserver.example.com/AppStream  
enabled=1  
gpgcheck=0

##### 3. # su - testpass (su to the user asked in the question)

**flatpak remote-add --user flathub [https://flathub.org/repo/flathub.flatpak.repo](https://flathub.org/repo/flathub.flatpak.repo)**

**flatpak install --user flathub org.gnome.gedit**

##### 4. lvresize -r -L 250M /dev/mapper/vg-vol1

##### 5. fdisk /dev/vdb

n                                       (new)  
<ent>                                (def part# If GPT, if MBR it will ask primary/extended then #)  
<ent>                                (defaults to next block)  
+750M                              (allocated 750M to partition)  
p                                        (optional to see if worked)  
w                                        (write and quit)

 **mkswap /dev/vdb2**       (see UUID for fstab)  
**vi /etc/fstab**  
<UUID FROM ABOVE OUTPUT>   swap swap defaults 0 0   
**swapon -a**

##### 6. fdisk /dev/vdb 

n                                       (new)  
<ent>                                (def part# If GPT, if MBR it will ask primary/extended then #)  
<ent>                                (defaults to next block)  
<ent>                               (use default from next block above to end of the disk)  
p                                        (optional to see if worked)  
w                                        (write and quit)

**pvcreate /dev/vdb3  
vgcreate -s 16 vgfs /dev/vdb3  
lvcreate -l 25 -n newvol vgfs  
mkfs.ext4 /dev/mapper/vgfs-newvol  
mkdir /data2**

**vi /etc/fstab**  
/dev/mapper/vgfs-newvol /data2 ext4 defaults 0 0 

**mount -a**

##### 7. systemctl enable --now tuned

**tuned-adm recommend**                    (note <OUTPUT> is recommended)

**tuned-adm profile <OUTPUT>**