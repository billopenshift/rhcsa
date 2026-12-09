# **Chapter 8 Shell Scripting**

**These scripts are already placed in the /usr/local/bin of the vbox host.  You do not need to log into server1 for this chapter commands and running of scripts.  Verify the scripts are in the /usr/local/bin directory.**

---

EXECUTING A SCRIPT

```
ls -l /usr/local/bin/sys_info.sh
```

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

Script02: Using Local Variables

```
cat /usr/local/bin/use_var.sh
```

```
use_var.sh
```

```
echo $SYSNAME
```

---

Script03: Using PreDefined Environment Variables

```
cat /usr/local/bin/pre_env.sh
```

```
ls -l /usr/local/bin/pre_env.sh
```

---

Script04: Using Command Substitution

```
cat /usr/local/bin/cmd_out.sh
```

```
cmd_out.sh
```

---

Script05: Using Special and Positional Parameters

```
cat /usr/local/bin/com_line_arg.sh
```

```
com_line_arg.sh Vancouver Hamilton Toronto Calgary
```

---

Script06: Shifting Command-Line Arguments

```
cat /usr/local/bin/com_line_arg_shift.sh
```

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

Script07: The if-then-fi Construct

```
cat /usr/local/bin/if_then_fi.sh
```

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

Script08: The if-then-else-fi Construct

```
cat /usr/local/bin/if_then_else_fi.sh
```

```
if_then_else_fi.sh 10
```

```
if_then_else_fi.sh -10
```

---

Script09: The if-then-elif-fi Construct (Example 1)

```
cat /usr/local/bin/if_then_elif_fi.sh
```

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

Script10: The if-then-elif-fi Construct (Example 2)

```
cat /usr/local/bin/rhcsa_rhce.sh
```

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

Script11: Print Alphabets Using for Loop

```
cat /usr/local/bin/for_do_done.sh
```

```
for_do_done.sh
```

---

Script12: Create Users Using for Loop

PLEASE CONSULT BOOK TO CREATE AS EXERCISE

```
sudo /usr/local/bin/create_user.sh
```

```
sudo /usr/local/bin/create_user.sh
```