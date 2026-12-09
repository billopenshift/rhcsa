# 1️⃣ Create the Check Script

```
sudo vi /usr/local/bin/check_log_file.sh
```

```
#!/bin/bash
date >> /var/tmp/file
```

```
sudo chmod 755 /usr/local/bin/check_log_file.sh
```

---

# 2️⃣ Create systemd Service Unit

```
sudo vi /etc/systemd/system/check-log-file.service
```

```
[Unit]
Description=Check /var/tmp/file status

[Service]
Type=oneshot
ExecStart=/usr/local/bin/check_log_file.sh
```

---

# 3️⃣ Create systemd Timer Unit

```
sudo vi /etc/systemd/system/check-log-file.timer
```

```
[Unit]
Description=Run check-log-file every minute

[Timer]
OnCalendar=*-*-* *:*:00

[Install]
WantedBy=timers.target
```

---

# 4️⃣ Enable + Start Timer

```
sudo systemctl daemon-reload
sudo systemctl enable --now check-log-file.timer
```

---

# 5️⃣ Verify It’s Running

```
systemctl list-timers | grep check-log-file
```

Manual test:

```
sudo systemctl start check-log-file.service
```

---

# 6️⃣ View Results (Logs)

```
journalctl -u check-log-file.service
```

or syslog:

```
journalctl | grep file
```