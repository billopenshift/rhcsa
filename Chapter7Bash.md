# **Chapter 7 shell features**

```
export VR1
```

```
VR2="I love RHEL 9."
```

```
export VR3="I love RHEL 9."
```

---

## Exercise 7-1: Modify Primary Command Prompt

Perform this exercise on server1 as user1. In this exercise, you will: 

- Customize the primary shell prompt for user1 to display the information enclosed within the quotes “< username on hostname in pwd >: ” using the variable and command substitution features 
- Open the $HOME/.bash_profile file and add the new value for persistence (see Shell Startup Files later in this chapter to understand the purpose of .bash_profile), otherwise, the value will be lost when user1 closes the terminal window or logs off.

### Use ssh from host

```
ssh user1@server1
```

Password: testpass

##### 1. Change the value of PS1 to reflect the desired information:

```
export PS1="< $LOGNAME on $(hostname) in \$PWD > "
```

```
exit
```

The new prompt shows the desired information.

##### 2. Edit the .bash_profile file and define the value exactly as it was run in Step 1.

```
ssh user1@server1
```

Password: testpass

```
cp ~/.bashrc ~/.bashrc-orig/
```

```
vi .bashrc
```

```
G
o
export PS1="< $LOGNAME on $(hostname) in \$PWD > "
```

<esc>

```
:wq!
```

```
exit
```

---

### 3. test and put back to orig

```
ssh user1@server1
```

Password: testpass

(note prompt)

```
cd /usr
```

```
cd
```

```
mv ~/.bashrc-orig ~/.bashrc
```

```
exit
```

## HISTORY

```
echo $HISTFILE
```

```
echo $HISTSIZE
```

```
echo $HISTFILESIZE
```

```
history
```

```
history 10
```

```
!15
```

```
!ch
```

```
!?grep?
```

```
history -d 24
```

```
!!
```

---

## BOOK CLI

```
echo ~
```

```
echo ~+
```

```
cd /usr/share/man
```

```
echo ~-
```

```
echo ~user200
```

```
cd ~user1
```

```
pwd
```

```
cd ~user100
```

```
pwd
```

```
cd
```

```
mkdir dir1
```

```
cd /etc/systemd/system
```

```
pwd
```

```
cd ~/dir1
```

```
pwd
```

---

## BOOK ALIAS

```
alias
```

```
alias search='find / -name core -exec ls -l {} \;'
```

```
alias rm='rm -i'
```

```
\rm file1
```

```
unalias search rm
```

---

## BOOK METACHARACTERS

## BOOK INPUT OUTPUT ERROR

```
cat < /etc/redhat-release
```

```
ls > ls.out
```

```
set -o noclobber
```

```
ls >> ls.out
```

```
find / -name core -print 2> /dev/null
```

```
ls /usr /cdr &> outer.out
```

```
ls -l /etc/ | less
```

```
last | nl
```

```
ls -l /proc | grep -v root | grep -iv dec | nl | tail -r
```

---

## BOOK PATTERN using Filename Expansion

```
ls /etc/ma*
```

```
ls -d .*
```

```
ls /var/log/*.log
```

```
ls -d /var/log/????
```

```
ls /usr/bin/[yw]*
```

```
ls -d /etc/systemd/system/[m-o]*
```

```
ls -d /etc/systemd/system/[!m-o]*
```

---

## BOOK REGEX

```
grep operator /etc/passwd
```

```
grep 'aliases and functions' .bashrc
```

```
grep -nv nologin /etc/passwd
```

```
grep ^root /etc/passwd
```

```
grep bash$ /etc/passwd
```

```
grep -v ^$ /etc/login.defs
```

```
grep -i path /etc/bashrc
```

```
grep -w accee.. /etc/lvm/lvm.conf
```

```
ls -l /etc/ | grep -E 'cron|ly'
```

```
sudo grep -ve ^$ -ve ^# /etc/ssh/sshd_config
```

---

## BOOK QUOTES

```
rm \*
```

```
echo $LOGNAME
```

```
echo '$LOGNAME'
```

```
echo "$SHELL"
```

```
echo "\$PWD"
```

```
echo "'\'"
```

---

## BOOK SHELL INIT FILES

```
head /etc/bashrc
```

```
head /etc/profile
```

```
ls -l /etc/profile.d
```

```
cat .bashrc
```

```
cat .bash_profile
```