# Chapter 11 Advanced Package and Repository Management

```
cat /etc/dnf/dnf.conf
```

---

## Exercise 11-1: Configure Access to dnf Repositories

Perform this exercise on server1 as user1 with sudo where required. In this exercise, you will: 

- Set up access to the two dnf repositories that are available on RHEL 10 image. 
- You have already configured an automatic mounting of RHEL 10 image on /mnt in Chapter 10 “Basic Package Management”. 
- Create a definition file for the repositories and confirm

```
[testpass@rh10tp1000-vbox ~]$ ssh user1@server1
Password: testpass
```

##### 1. **Verify that the image is currently mounted:**

```
df -h | grep mnt
```

##### 2. **Create a file called local.repo in the /etc/yum.repos.d directory using the vim editor and add the following definitions for both repositories:**

```
sudo vi /etc/yum.repos.d/local.repo
```

- Enter insert mode:

```
i
```

- Add the following configuration:

```
[BaseOS]
name=Base OS software
baseurl=file:///mnt/BaseOS
enabled=1
gpgcheck=0
[AppStream]
name=AppStream
baseurl=file:///mnt/AppStream
enabled=1
gpgcheck=0
```

- Save and exit:

```
<Esc>
:wq
```

##### 3. **Confirm access to the repositories:**

```
dnf repolist -v
```

Ignore any lines that are related to subscription and system registration (not shown in the above output). The output provides details for the two repositories. It shows general cache information (line 2) followed by separate metadata sections for each repository. The output also shows the repository ID, name, revision, last update timestamp, package count, total size of all packages, mount location, and the filename holding the repo information. As depicted, the AppStream repo consists of 4,425 packages and the BaseOS repo contains 945 packages. Both repos are enabled and are ready for use.

**Note:** Stay logged into `RHEL10-VM1`.

---

## Individual Package Management

```
sudo dnf repoquery
```

```
sudo dnf repoquery --repo "BaseOS"
```

```
sudo dnf repoquery --repo BaseOS | grep zsh
```

```
sudo dnf list installed
```

```
sudo dnf list
```

```
sudo dnf list updates
```

```
sudo dnf list bc
```

```
sudo dnf list installed gnome*
```

```
sudo dnf list recent
```

```
sudo dnf install ant
```

```
sudo dnf localinstall /mnt/AppStream/Packages/dcraw*.rpm
```

```
sudo dnf update autofs
```

```
sudo dnf -y update
```

```
sudo dnf info autofs
```

```
sudo dnf remove ant
```

---

## Exercise 11-2: Manipulate Individual Packages

Perform this exercise on server1 as user1 with sudo where required. In this exercise, you will: 

- Determine if the cifs-utils package is already installed and if it is available for installation 
- Display its information before installing it 
- Install the package and exhibit its information 
- Erase the package along with its dependencies 
- Confirm the removal

##### 1. **Check whether the cifs-utils package is already installed:**

```
dnf list installed | grep cifs-utils
```

The command returned to the prompt without any output, which implies that the specified package is not installed.

##### 2. **Determine if the cifs-utils package is available for installation:**

```
dnf repoquery cifs-utils
```

The package is available for installation. The output shows its version as well.

##### 3. **Display detailed information about the package:**

```
sudo dnf -y info cifs-utils
```

The output indicates that the package is available for installation from the BaseOS repo.

##### 4. **Install the package:**

```
sudo dnf install -y cifs-utils
```

##### 5. **Display the package information again:**

```
dnf info cifs-utils
```

The output reveals that the package is now installed.

##### 6. **Remove package:**

```
sudo dnf remove -y cifs-utils
```

##### 7. **Confirm removal:**

```
dnf list installed | grep cifs-utils
```

The absence of output confirms the package is not installed.

---

## BOOK Search and Group Commands

```
dnf provides /etc/passwd
```

```
dnf whatprovides /usr/bin/system-config*
```

```
dnf search system-config
```

```
dnf group list
```

```
dnf group summary
```

```
dnf group list hidden
```

```
dnf group info Base
```

```
sudo dnf -y groupinstall "smart card support"
```

```
sudo dnf groupupdate "smart card support" -y
```

```
sudo dnf -y groupremove "smart card support"
```

---

## Exercise 11-3: Manipulate Package Groups

Perform this exercise on server1 as user1 with sudo where required. In this exercise, you will: 

- Find out if the system tools package group is installed 
- Check if this package group is available for installation 
- List the packages it contains and install it 
- Remove this group along with dependencies 
- Confirm the removal

##### 1. **Check whether the system tools package group is already installed:**

```
dnf group list installed "system tools"
```

The output does not show it installed.

##### 2. **Determine if this package group is available for installation**:

```
dnf group list available "system tools"
```

The group is available for installation.

##### 3. **Display the list of packages this group contains:**

```
dnf group info "system tools"
```

The output returns a list of packages that this group contains. All mandatory and default packages will be installed as part of the group installation.

##### 4. **Install group:**

```
sudo dnf group install "system tools"
```

##### 5. **Remove group:**

```
sudo dnf group remove "system tools" -y
```

##### 6. **Confirm the removal:**

```
dnf group list installed
```

The group no longer appears in the installed groups list, confirming its removal.