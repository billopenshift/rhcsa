# Chapter 17 Networking

```
hostnamectl --static
```

```
uname -n
```

```
nmcli general hostname
```

```
cat /etc/hostname
```

---

## Exercise 17-1: Change System Hostname

Perform this exercise on both server1 and server2 as user1 with sudo where required. In this exercise, you will: 

- Change the hostnames of both lab servers persistently 
- Rename server1.example.com to server10.example.com by editing a file and restarting the corresponding service daemon 
- Rename server2.example.com to server20.example.com using a command
- Validate the change on both systems

### On server1 (RHEL10-VM1)

```
testpass@rh10tn1000-vbox~: ssh user1@server1
```

##### 1. Open the /etc/hostname file in a text editor and change the current entry to the following:

```
sudo vi /etc/hostname
```

```
i
server10.example.com
<Esc>
:wq
```

##### 2. Execute the systemctl command to restart the systemd-hostnamed service and verify the new hostname with the hostname command:

```
sudo systemctl restart systemd-hostnamed
```

```
hostname
```

```
exit
```

##### 3. To view the new hostname in the command prompt, log off and log back in as user1. The new prompt will look like:

```
testpass@rh10tn1000-vbox~: ssh user1@server1
```

NOTE THE PROMPT REFLECTS NEW HOSTNAME

```
hostname
exit
```

---

### On server2 (RHEL10-VM2)

```
testpass@rh10tn1000-vbox~: ssh user1@server2
```

##### 1. Execute the hostnamectl command to change the hostname to server20.example.com:

```
sudo hostnamectl set-hostname server20.example.com
```

##### 2. To view the new hostname in the command prompt, log off and log back in as user1. Use the hostname command to view the new name:

NOTE THE PROMPT REFLECTS THE NEW HOSTNAME

```
hostname
exit
```

You can also change the system hostname using the nmcli command. For instance, you could have used nmcli general hostname server20.example.com to rename server2.example.com. The nmcli command is explained in detail later in this chapter. 

EXAM TIP: You need to know only one of the available methods to change the system hostname. 

Going forward, you will be using the new hostnames server10 and server20.

## BOOK IP Commands

```
cat /etc/protocols
```

```
cat /etc/services
```

```
ping -c2 192.168.0.120
```

```
ip addr | grep ether
```

```
ip addr
```

```
ip addr | grep inet6
```

---

## Exercise 17-2: Add Network Devices

This exercise adds one network interface to server10 and one to server20 using VirtualBox. In this exercise, you will: 

- Shut down server10 and server20 
- Launch VirtualBox and add one network interface to each server Power on both servers and confirm the new interfaces

### On server1 (RHEL10-VM1)

```
testpass@rh10tn1000-vbox~: ssh user1@server1
```

##### 1. Execute sudo shutdown now on server10.

```
sudo shutdown
```

##### 2. Start VirtualBox on your HOST computer or acess if aready running and select RHEL10-VM1.

##### 3. Click Settings at the top, and then select Network in the window that opens. Click on “Adapter 2” and check the “Enable Network Adapter” box. Select “Internal Network” from the drop-down list next to “Attached to”.

![Add network interface](.attachments.819/Screen%20Shot%202026-05-14%20at%209.02.23%20PM.png)

##### 4. Click OK to return to the main VirtualBox interface.

##### 5. Power on RHEL10-VM1.

```
testpass@rh10tn1000-vbox~: ssh user1@server1
```

##### 6. When the server is up, log on as user1 and run the ip a command to verify the new interface:

```
ip a
```

---

### On server2 (RHEL10-VM2)

```
testpass@rh10tn1000-vbox~: ssh user1@server2
```

##### 1. Execute sudo shutdown now on server10.

```
sudo shutdown
```

##### 2. Start VirtualBox Manager on your HOST computer or acess if aready running and select RHEL10-VM2

##### 3. Click Settings at the top, and then select Network in the window that opens. Click on “Adapter 2” and check the “Enable Network Adapter” box. Select “Internal Network” from the drop-down list next to “Attached to”.

![](.attachments.819/Screen%20Shot%202026-05-14%20at%209.02.23%20PM%20%283%29.png)

##### 4. Click OK to return to the main VirtualBox interface.

##### 5. Power on RHEL10-VM2.

##### 6. When the server is up, log on as user1 and run the ip a command to verify the new interface:

```
testpass@rh10tn1000-vbox~: ssh user1@server2
```

```
ip a
```

The output reveals a new network device named enp0s8. This is the interface that you just added to the VM.

This completes the addition of new network interfaces to server10 and server20. You are now ready to use them in the upcoming exercises.

## BOOK NetworkManager Commands

```
cat /etc/NetworkManager/system-connections/enp0s3.nmconnection
```

```
nmcli c s
```

```
sudo nmcli c down enp0s8
```

```
sudo nmcli c up enp0s8
```

```
nmcli d s
```

---

## Exercise 17-3: Configure New Network Connections

Perform this exercise on server10 and server20 as user1 with sudo where required. In this exercise, you will: 

- Create a connection profile using the nmcli command for the new network interface enp0s8 that was added to server10 and server20 in Exercise 17-2 
- Assign IP 172.10.10.110/24 to server10 and 172.10.10.120/24 to server20, and assign gateway 172.10.10.1 and DNS 172.10.10.1 to both 
- Confirm new assignments

### On server1 (RHEL10-VM1)

```
testpass@rh10tn1000-vbox~: ssh user1@server1
```

##### 1. Check the presence of the new interface:

```
sudo nmcli d status | grep enp
```

The output signifies the existence of a new network device named enp0s8. It does not have a connection profile attached at the moment.

##### 2. Add (a) a connection profile (c) and attach it to the new interface. Use the type Ethernet, device name (ifname) enp0s8 with a matching connection name (con-name), CIDR (ip4) 172.10.10.110/24, gateway (gw4) 172.10.10.1, and DNS (ipv4.dns) 172.10.10.1:

```
sudo nmcli c add type ethernet ifname enp0s8 \
con-name enp0s8 ip4 172.10.10.110/24
```

A new connection has been added, attached to the new interface, and activated. In addition, the command has saved the connection information in a new file called enp0s8.nmconnection and stored it in the /etc/NetworkManager/system-connections directory.

##### 3. Confirm the new connection status:

```
sudo nmcli d status | grep enp
```

The output indicates the association of the new connection with the network device.

##### 4. Check the content of the enp0s8.nmconnection file:

```
cat /etc/NetworkManager/system-connections/enp0s8.nmconnection
```

There are many default directives added to the connection profile in addition to the configuration items you entered with the nmcli command above.

##### 5. Check IP assignments for the new connection:

```
ip a show enp0s8
```

The IP is assigned to the interface. The connection will be tested later in this chapter. Repeat steps 1 through 5 to configure a connection for enp0s8 on server20. This brings the exercise to a conclusion. EXAM TIP: You need to know only one of the available methods to configure IP assignments.

### Repeat on server2 (RHEL10-VM2)

Create a connection profile using the nmcli command for the new network interface enp0s8 that was added to server20 in Exercise 17-2  
Assign IP  172.10.10.120/24 to server20, and assign gateway 172.10.10.1 and DNS 172.10.10.1  
Confirm new assignments

```
testpass@rh10tn1000-vbox~: ssh user1@server2
```

##### 1. Check the presence of the new interface:

```
sudo nmcli d status | grep enp
```

##### 2. Add (a) a connection profile (c) and attach it to the new interface. Use the type Ethernet, device name (ifname) enp0s8 with a matching connection name (con-name), CIDR (ip4) 172.10.10.120/24, gateway (gw4) 172.10.10.1, and DNS (ipv4.dns) 172.10.10.1:

```
sudo nmcli c add type ethernet ifname enp0s8 \
con-name enp0s8 ip4 172.10.10.120/24
```

##### 3. Confirm the new connection status:

```
sudo nmcli d status | grep enp
```

##### 4. Check the content of the enp0s8.nmconnection file:

```
cat /etc/NetworkManager/system-connections/enp0s8.nmconnection
```

##### 5. Check IP assignments for the new connection:

```
ip a show enp0s8
```

---

## BOOK Hosts File Commands

```
cat /etc/hosts
```

---

## Exercise 17-4: Update Hosts Table and Test Connetivity

Perform this exercise on server10 and server20 as user1 with sudo where required. In this exercise, you will: 

- Update the /etc/hosts file on server10 and server20 
- Add the IP addresses assigned to both network connections and map them to the hostnames server10, server10s8, server20, and server20s8 appropriately 
- Test connectivity from server10 to server20 and from server10s8 to server20s8 using their IP addresses and then their hostnames

### On server1/10

##### 1. Open the /etc/hosts file and add the following entries:

```
cat /etc/hosts
```

*192.168.0.110 server10.example.com server10*  
*192.168.0.120 server20.example.com server20*  
*172.10.10.110 server10s8.example.com server10s8*  
*172.10.10.120 server20s8.example.com server20s8*

---

### On server2/20

##### 2. Open the /etc/hosts file and add the following entries:

```
cat /etc/hosts
```

*192.168.0.110 server10.example.com server10*  
*192.168.0.120 server20.example.com server20*  
*172.10.10.110 server10s8.example.com server10s8*  
*172.10.10.120 server20s8.example.com server20s8*

##### 3. Send two ICMP packets from server10 to the IP address of server20:

```
ping -c2 192.168.0.12
```

##### 4. Issue two ICMP packets on server10 to the hostname of server20:

```
ping -c2 server20
```

##### 5. Send one ICMP packet from server10 to the IP address associated with server20s8:

```
ping -c1 172.10.10.120
```

##### 6. Issue one ICMP packet on server10 to the hostname of server20s8:

```
ping -c1 server20s8
```

Steps 3 through 6 verified the connectivity to the remote server over both connections. Each server has two IP addresses, and each IP address is mapped to a unique hostname.