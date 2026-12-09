# Chapter 12 Flatpak Application Management

```
cd /var/lib/flatpak
```

```
ls -l
```

---

## Exercise 12-1: Install Flatpak and Configure Flathub Remote

Perform this exercise on server1 as user1 with sudo where required. In this exercise, you will: 

- Install and verify Flatpak
- Check and add the Flathub remote 
- Display a count and list of applications and runtimes 
- Show metadata for an application.

```
[testpass@rh10tn1000-vbox ~]$ ssh user1@server1
```

##### 1. **Install Flatpak:**

```
sudo dnf install -y flatpak
```

The output indicates that the package is already installed.

##### 2. **List existing remotes:**

```
flatpak remotes
```

A remote called rhel is already added by default using the configuration defined in the /etc/flatpak/remotes.d/rhel.flatpakrepo file.

##### 3. **Add Flathub remote:**

```
sudo flatpak remote-add flathub https://flathub.org/repo/flathub.flatpakrepo
```

##### 4. **Verify the remote was added. Run the command with the -d option for expanded information:**

```
flatpak remotes -d
```

The output shows that there are two remotes—rhel and flathub. It also displays the title and URL of the remotes along with additional information.

##### 5. **Update appstream data (both applications and their metadata) in all remotes:**

```
sudo flatpak update --appstream
```

By specifying a remote name, you can restrict updates to that specific remote.

##### 6. **Count available applications (--app) in Flathub and list a few of them:**

```
flatpak remote-ls flathub --app | wc -l
```

```
flatpak remote-ls flathub --app | more
```

Run the commands above and below against the rhel remote.

##### 7. **Count available runtimes (--runtime) in Flathub and list a few of them:**

```
flatpak remote-ls flathub --runtime | wc -l
```

```
flatpak remote-ls flathub --runtime | more
```

##### 8. **View metadata for application ID app.authpass.AuthPass:**

```
flatpak remote-info flathub app.authpass.AuthPass
```

Application IDs are written in reverse-DNS notation to uniquely identify them.

**Note:** Stay logged into `RHEL10-VM1`.

---

## Exercise 12-2: Search, Install, Launch, and Close Application

Perform this exercise on server1 as user1 with sudo where required. In this exercise, you will: 

- Search, query, install, verify, launch, and terminate applications inside the RHEL desktop.

1. **Search for text editing applications and show only the first five:**

```
flatpak search editor | head -5
```

##### 2. **Get detailed information about the gedit editor:**

```
flatpak remote-info flathub org.gnome.gedit
```

##### 3. **Install gedit for all users:**

```
sudo flatpak install -y flathub org.gnome.gedit
```

The download might take a few minutes depending on your Internet speed.

##### 4. **Search for calculator applications:**

```
flatpak search calculator
```

You will see numerous calculator applications in the output. One of them is called Calculator.

##### 5. **Install the Calculator application:**

```
sudo flatpak install -y flathub org.gnome.Calculator
```

##### 6. **View all installed applications and show only specific columns:**

```
flatpak list --columns=application,version,install,size
```

gedit and Calculator are installed applications; the rest are runtime dependencies. You can also verify the installed applications and runtimes by re-running the command separately with --app and --runtime options.

##### 7. **Log in to the RHEL desktop.**

##### 8. **Open a terminal session on the desktop and launch gedit in the background:**

```
flatpak list --app
```

```
flatpak run org.gnome.gedit &
```

The flatpak list command confirms two applications installed and the flatpak run command launches the editor.

##### 9. **View the application process**

```
flatpak ps
```

The application shown in the output has a unique instance ID, a process ID, the application name, and the runtime it uses.

##### 10. **Terminate the gedit process**

```
flatpak kill org.gnome.gedit
```

```
flatpak ps
```

The process was terminated successfully, as confirmed by the last command. 

For additional practice, launch and manage the Calculator application.

**Note:** Stay logged into `RHEL10-VM1`.

---

## Exercise 12-3: Configure Application Permissions

Perform this exercise on server1 as user1 with sudo where required In this exercise, you will: 

- Examine default permissions 
- Modify permissions using overrides 
- Test the changes 
- Reset permissions to defaults

1. **View current sandbox permissions for the gedit application:**

```
flatpak info --show-permissions org.gnome.gedit
```

The output shows that gedit is allowed (shared) to use inter-process communication within the sandbox, open (sockets) graphical windows via the Wayland display system, communicate (filesystems) with GVFS (GNOME Virtual File System) for file access, access limited parts of the host filesystem (filesystems), and communicate with all D-Bus services under the org.gtk.vfs namespace.

##### 2. **Grant gedit access to ~/Documents folder:**

```
sudo flatpak override org.gnome.gedit --filesystem=~/Documents
```

The application can now create and access files under the $HOME/Documents directory.

##### 3. **Add network access:**

```
sudo flatpak override org.gnome.gedit --share=network
```

With network access allowed, the gedit application will now be able to make or receive network connections such as opening remote network files, if supported. This change persists across system reboots.

##### 4. **Verify the updated permissions:**

```
sudo flatpak override --show org.gnome.gedit
```

##### 5. **Create a test file called test.out under $HOME/Documents folder:**

```
echo "Testing access" > ~/Documents/test.out
```

##### 6. **Test access to the file by listing the content of the $HOME/Documents directory:**

```
flatpak run --command=ls org.gnome.gedit ~/Documents
```

The ls command confirms the existence of and access to the test.out file.

##### 7. **Add read-only access to /etc:**

```
sudo flatpak override org.gnome.gedit --filesystem=/etc/:ro
```

##### 8. **Revoke network access:**

```
sudo flatpak override org.gnome.gedit --unshare=network
```

##### 9. **Reset all permissions to defaults:**

```
sudo flatpak override --reset org.gnome.gedit
```

##### 10. **Confirm permissions are reset:**

```
sudo flatpak override --show org.gnome.gedit
```

##### 11. **Delete the test.out file:**

```
rm ~/Documents/test.out
```

**Note:** Stay logged into `RHEL10-VM1`.

---

## Exercise 12-4: Update and Remove Applications and Runtimes

Perform this exercise on server1 as user1 with sudo where required. In this exercise, you will: 

- Check and apply updates to all applications 
- View update history 
- Remove both applications and all runtimes 
- Verify the removal

1. **Check for available updates:**

```
sudo flatpak update
```

There are no updates available for any of the installed Flatpak applications.

##### 2. **View update history:**

```
flatpak history
```

The updates were never applied, which is why the output shows nothing.

##### 3. **Remove both gedit and Calculator:**

```
sudo flatpak uninstall org.gnome.gedit org.gnome.Calculator
```

You could specify the -y option after the uninstall subcommand for non-interactive removal.

##### 4. **Remove application data for both applications:**

```
rm -rf ~/.var/app/org.gnome.*
```

This will remove any data stored by the applications in the user home directory.

##### 5. **Remove unused runtimes:**

```
sudo flatpak uninstall -y --unused
```

Over time, your system may have accumulated many runtimes that are no longer needed. This command ensure that they are deleted.

##### 6. **Verify that the applications and runtimes have been removed:**

```
flatpak list
```

The output lists nothing, which confirms the deletion.