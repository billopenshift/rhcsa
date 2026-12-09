# INTERACTIVE NFS LAB

### Watch instructor setup NFS server

Perform these steps on your rh10tp100#-vbox host.

```
sudo  dnf install -y nfs-utils  --allowerasing
```

```
sudo mkdir /local
```

```
sudo mount 192.168.9.130:/common /local
```

```
cd /local
```

```
touch yourname
```

### Watch instructor setup user on NFS Server

```
sudo dnf install -y autofs
```

```
sudo useradd -u 3000 -b /nfshome -M user30
```

```
sudo echo "/nfshome auto.home" >> /etc/auto.master
```

```
echo "user30 -rw 192.168.9.130:/home/user30" | sudo tee -a /etc/auto.home
```

```
sudo systemctl enable --now autofs
```

```
su - user30
```

```
pwd
```

```
df -h .
```

```
touch yourname
```

```
exit
```