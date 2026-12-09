# **Chapter 8 Bash Shell Scripting**

**These scripts are already placed in the /usr/local/bin of the vbox host.  You do not need to log into server1 for this chapter commands and running of scripts.  Verify the scripts are in the /usr/local/bin directory.**

---

### Shell Scripts

```
ls -l /usr/local/bin/
```

#### Script01: Displaying System Information

![/usr/local/bin/sys_info.sh](.attachments.139/Screenshot%202026-12-09%20at%206.57.32%E2%80%AFAM.png)

```
sudo chmod +x /usr/local/bin/sys_info.sh
```

```
ls -l /usr/local/bin/sys_info.sh
```

```
sys_info.sh
```

---

DEBUGGING

```
bash -x sys_info.sh
```

---

#### Script02: Using Local Variables

```
cat /usr/local/bin/use_var.sh
```

![/usr/local/bin/use_var.sh](.attachments.139/Screenshot%202026-12-09%20at%206.59.02%E2%80%AFAM.png)

```
use_var.sh
```

```
echo $SYSNAME
```

---

#### Script03: Using PreDefined Environment Variables

```
cat /usr/local/bin/pre_env.sh
```

![/usr/local/bin/pre_env.sh](.attachments.139/Screenshot%202026-12-09%20at%207.00.59%E2%80%AFAM.png)

```
ls -l /usr/local/bin/pre_env.sh
```

---

#### Script04: Using Command Substitution

```
cat /usr/local/bin/cmd_out.sh
```

![/usr/local/bin/cmd_out.sh](.attachments.139/Screenshot%202026-12-09%20at%207.04.56%E2%80%AFAM.png)

```
cmd_out.sh
```

---

#### Script05: Using Special and Positional Parameters

```
cat /usr/local/bin/com_line_arg.sh
```

![/usr/local/bin/com_line_arg.sh](.attachments.139/Screenshot%202026-12-09%20at%207.02.44%E2%80%AFAM.png)

```
com_line_arg.sh Vancouver Hamilton Toronto Calgary
```

---

#### Script06: Shifting Command-Line Arguments

```
cat /usr/local/bin/com_line_arg_shift.sh
```

![/usr/local/bin/com_line_arg_shift.sh](.attachments.139/Screenshot%202026-12-09%20at%207.06.20%E2%80%AFAM.png)

```
com_line_arg_shift.sh Vancouver Hamilton Toronto Calgary
```

---

## BOOK

```
pwd
```

```
echo $?
```

```
man
```

```
echo $?
```

---

#### Script07: The if-then-fi Construct

```
cat /usr/local/bin/if_then_fi.sh
```

![/usr/local/bin/if_then_fi.sh](.attachments.139/Screenshot%202026-12-09%20at%207.13.54%E2%80%AFAM.png)

```
if_then_fi.sh a
```

```
echo $?
```

```
if_then_fi.sh a b
```

---

#### Script08: The if-then-else-fi Construct

```
cat /usr/local/bin/if_then_else_fi.sh
```

![/usr/local/bin/if_then_else_fi.sh](.attachments.139/Screenshot%202026-12-09%20at%207.15.18%E2%80%AFAM.png)

```
if_then_else_fi.sh 10
```

```
if_then_else_fi.sh -10
```

---

#### Script09: The if-then-elif-fi Construct (Example 1)

```
cat /usr/local/bin/if_then_elif_fi.sh
```

![/usr/local/bin/if_then_elif_fi.sh](.attachments.139/Screenshot%202026-12-09%20at%207.16.28%E2%80%AFAM.png)

```
if_then_elif_fi.sh 20
```

```
echo $?
```

```
if_then_elif_fi.sh 0
```

```
echo $?
```

```
if_then_elif_fi.sh -20
```

```
echo $?
```

```
if_then_elif_fi.sh abcd
```

```
echo $?
```

---

#### Script10: The if-then-elif-fi Construct (Example 2)

```
cat /usr/local/bin/rhcsa_rhce.sh
```

![/usr/local/bin/rhcsa_rhce.sh](.attachments.139/Screenshot%202026-12-09%20at%207.18.18%E2%80%AFAM.png)

```
rhcsa_rhce.sh RHCSA
```

```
rhcsa_rhce.sh RHCE
```

```
rhcsa_rhce.sh RHEL
```

---

#### Script11: Print Alphabets Using for Loop

```
cat /usr/local/bin/for_do_done.sh
```

![/usr/local/bin/for_do_done.sh](.attachments.139/Screenshot%202026-12-09%20at%207.19.17%E2%80%AFAM.png)

```
for_do_done.sh
```

---

#### Script12: Create Users Using for Loop

I did not create this script.  If time create/run on your own. 

![](.attachments.139/Screenshot%202026-12-09%20at%207.21.39%E2%80%AFAM.png)

```
sudo /usr/local/bin/create_user.sh
```

```
sudo /usr/local/bin/create_user.sh
```