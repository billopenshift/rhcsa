# Chapter 3 File Management and Editing

### Regular files

```
ls -l /etc/sysconfig
```

```
file /etc/sysconfig/anaconda
```

```
stat /etc/sysconfig/anaconda
```

```
ls -l /usr
```

```
ls -l /dev/console
```

```
ls -l /dev/sd*
```

```
ls -l /usr/sbin/vigr
```

```
cp /etc/fsab .
```

```
ls -l fstab
```

```
gzip fstab
```

```
ls -l fstab.gz
```

```
gzip -l fstab.gz
```

```
gunzip fstab.gz
```

```
ls -l fstab
```

```
bzip2 fstab
```

```
ls -l fstab.bz2
```

```
bunzip2 fstab.bz2
```

```
ls -l fstab
```

```
tar cvf /tmp/default /etc/default
```

```
tar -cvf /tmp/files.tar /etc/passwd /etc/dnf/dnf.conf
```

```
tar -rvf /tmp/files.tar /etc/yum.repos.d
```

```
tar -tvf /tmp/files.tar
```

```
tar -xvf /tmp/files.tar etc/dnf/dnf/conf
```

```
tar -xvf /tmp/files.tar
```

```
ls -l etc/
```

---

## Exercise 3-1: Create Compressed Archives

Perform this exercise on server1 as user1. In this exercise, you will: 

• Create a gzip-compressed tarball /tmp/skel.tar.gz of the /etc/skel directory 

• Create a bzip2-compressed tarball /tmp/skel.tar.bz2 of the /etc/skel directory 

• List the contents of skel.tar.gz without decompressing it 

• Extract all files from skel.tar.gz into the current directory 

• Extract the bzip2-compressed archive into /tmp

LOG into server1

```
ssh user1@server1
```

Password: testpass

---

##### 1. Create a *gzip*-compressed tarball under */tmp* for */etc/skel*

```
tar -czf /tmp/skel.tar.gz /etc/skel
```

---

##### 2. Crate a *bzip2*-compress tarball under */tmp* and */etc/skel*

```
tar -cjf /tmp/skel.tar.bz2 /etc/skel
```

---

##### 3. List the contents of th *gzip*-compressed archive without uncompressing it:

```
tar -tf /tmp/skel.tar.gz
```

---

##### 4. Extract files from the *gzip*-compressed tarball into the current directory:

```
tar -xf /tmp/skel.tar.gz
```

---

##### 5. Extract files from the bzip2-compressed tarball into /tmp, which is a different directory location than the current directory:

```
tar -xf /tmp/skel.tar.gz2 -C /tmp
```

Run **ls /tmp** to view the extracted files.

**BOOK**

## File Editing with vim

```
vim
```

```
vim file
```

## File and Directory Operations

```
cd
```

```
touch file1
```

```
ls -l file1
```

```
touch file1
```

```
ls -l file1
```

```
touch -d 2027-01-31 file1
```

```
ls -l file1
```

```
touch -m file1
```

```
ls -l file1
```

```
cat > catfile
```

```
mkdir dir1 -v
```

```
mkdir -vp dir2/perl/per15
```

```
cat .bashrc
```

```
less /usr/bin/znew
```

```
more /usr/bin/znew
```

```
head /etc/profile
```

```
head -3 /etc/profile
```

```
tail -3 /etc/services
```

```
tail /etc/profile
```

```
tail -3 /etc/profile
```

```
sudo tail -f /var/log/messages
```

```
wc /etc/profile
```

```
wc -w /etc/profile
```

```
cp file1 newfile1
```

```
cp file1 dir1
```

```
cp file1 dir1 -i
```

```
cp -r dir1 dir2
```

```
ls -l dir2
```

```
mv -i file1 dir1
```

```
mv newfile1 newfile2
```

```
mv dir1 dir2
```

```
mv dir2 dir20
```

```
rm -i newfile
```

```
mkdir emptydir
```

```
rmdir empydir -v
```

```
mkdir emptydir
```

```
rm -dv emptydir
```

```
rm -r dir20
```

```
touch file10
```

```
ln file10 file20
```

```
ls -il file*
```

```
ln -s file10 soft10
```

```
ls -li file10 sof10
```

---

## Ex3-2 Create and Manage Hard Links

Perform this exercise on server1 as user1. In this exercise, you will: 

- Create an empty file named hard1 under /tmp and display its attributes (the inode number, permissions, link count, owning user, owning group, size, and timestamp)
- Create two hard links named hard2 and hard3 for hard1, and list the attributes for all three files 
- Edit hard2 and add some random text
-  List the attributes for all three files again and observe identicalness in all attributes except for the names of files 
- Remove hard1 and hard3 and list the attributes again for the remaining file 
- Observe a decrease in the link count by 2

```
ssh user1@server1
```

Password: testpass

---

##### 1. Create and empty file */tmp/hard1* and display the long file listing including the inode number:

```
touch /tmp/hard1
```

```
ls -li /tmp/hard1
```

The file listing indicates the inode number in column 1, followed by permissions (column 2), number of links (column 3), owning user and group (columns 4 and 5), size (column 6), timestamp (columns 7, 8, and 9), and filename (column 10).

---

##### 2. Create two hard links called *hard2* and *hard3* under */tmp* and display the long listing:

```
ln /tmp/hard1 /tmp/hard2
```

```
ln /tmp/hard1 /tmp/hard3
```

```
ls -li /tmp/hard*
```

Observe the file listing. All attributes are identical.

##### 3. Edit file *hard2* and add some random text. Display the long listing for all three files again:

```
vim /tmp/hard2
```

**i**                     ( press i to go to insert mode)  
TYPE IN YOUR TEXT HERE  
**<esc>**            (press esc key to go to command mode)  
**:wq**                 ( press : to go to last line mode then wq last line mode commands to write and quit)

```
ls -li /tmp/hard*
```

Observe the size and timestamp columns for all three files. They are identical.

##### 4. Erase file *hard1* and *hard3*, and display the long listing for the remaining file:

```
rm -f /tmp/hard1 /tmp/hard3
```

```
ls -li /tmp/hard*
```

The number of links reduced to 1, all other attributes are the same. You can still access the same data through this last file.

## Ex3-3 Create and Manage Soft Links

Perform this exercise on server1 as user1. In this exercise, you will: 

- Create a soft link named soft1 under user1’s home directory, pointing to /tmp/hard2 
- Display the attributes for both the symlink and its target 
- Edit soft1 and add some random text List the attributes again for both files 
- Remove the target hard2 and then list soft1 
- Observe that soft1 becomes invalid because its target no longer exists 
- Remove soft1 to complete the exercise

```
ssh user1@server1
```

Password: testpass

---

##### 1. Create the soft link */home/user/soft1* pointing to */tmp/hard2,* and display the long file listing for both:

```
ln -s /tmp/hard2 /home/user1/soft1
```

```
ls -li /tmp/hard2 /home/user1/soft1
```

The file listing displays the inode number in column 1, followed by permissions (column 2), link count (column 3), owning user and owning group (columns 4 and 5), size (column 6), timestamp (columns 7, 8, and 9), and the filename (column 10). For the soft link, the first character in column 2 is “l”, indicating a symbolic link, and the filename field shows an arrow pointing to the target file. Notice the file size for soft1 (10 bytes for the pathname /tmp/hard2). Observe the similarities and differences between the symlink and its target.

##### 2. Edit *soft1* and display the long listing again:

```
vi /home/user1/soft1
```

**i**                     ( press i to go to insert mode)  
TYPE IN YOUR TEXT HERE  
**<esc>**            (press esc key to go to command mode)  
**:wq**                 ( press : to go to last line mode then wq last line mode commands to write and quit)

```
ls -li /tmp/hard2 /home/user1/soft1
```

Because soft1 points to /tmp/hard2, editing soft1 modifies the target file. The size and timestamp for hard2 have changed. The symbolic link’s metadata remains unchanged.

##### 3. Remove *hard2* and display the long listing:

```
rm -f /tmp/hard2
```

```
ls -li /tmp/hard2 /home/user1/soft1
```

The target, hard2, is deleted, leaving the soft link broken. You can remove it with rm -f soft1.
