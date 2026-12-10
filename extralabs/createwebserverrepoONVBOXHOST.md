
```
sudo subscription-manager register
```
USE YOUR testpass140#/testpassDec26!! username/password

```
sudo dnf -y install httpd
```

```
sudo mount /home/testpass/Downloads/rhel-10.1.iso /mnt
```

```
cd /mnt
```

```
sudo cp -r * /var/www/html
sudo chmod -R 777 /var/www/html/*
```

```
sudo systemctl enable --now httpd
```

```
sudo firewall-cmd --add-service=http --zone=trusted --permanent
```

```
sudo firewall-cmd --reload
```
```
dnf config-manager --add-repo http://192.168.0.1/BaseOS
dnf config-manager --add-repo http://192.168.0.1/AppStream
```
