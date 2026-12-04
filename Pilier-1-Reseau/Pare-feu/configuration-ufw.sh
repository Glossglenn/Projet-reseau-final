#!/bin/bash
# EduTech Campus - Configuration du pare-feu UFW
# Pilier 1 - Securite perimetrique

set -e

# Politiques de securite par defaut
sudo ufw default deny incoming
sudo ufw default allow outgoing
sudo ufw default deny routed

# Acces SSH provisoire
sudo ufw allow in on enp0s3 to any port 22 proto tcp

# Acces Internet des reseaux internes
# enp0s8 : DMZ
# enp0s9 : LAN
# enp0s10 : MGMT

for interface in enp0s8 enp0s9 enp0s10; do
    sudo ufw route allow in on "$interface" out on enp0s3 to any port 53 proto udp
    sudo ufw route allow in on "$interface" out on enp0s3 to any port 53 proto tcp
    sudo ufw route allow in on "$interface" out on enp0s3 to any port 80 proto tcp
    sudo ufw route allow in on "$interface" out on enp0s3 to any port 443 proto tcp
done
# BIND9 - Autorisations DNS internes

# DMZ
sudo ufw allow in on enp0s8 from 192.168.10.0/24 to 192.168.10.1 port 53 proto udp
sudo ufw allow in on enp0s8 from 192.168.10.0/24 to 192.168.10.1 port 53 proto tcp

# LAN
sudo ufw allow in on enp0s9 from 192.168.20.0/24 to 192.168.20.1 port 53 proto udp
sudo ufw allow in on enp0s9 from 192.168.20.0/24 to 192.168.20.1 port 53 proto tcp

# MGMT
sudo ufw allow in on enp0s10 from 192.168.30.0/24 to 192.168.30.1 port 53 proto udp
sudo ufw allow in on enp0s10 from 192.168.30.0/24 to 192.168.30.1 port 53 proto tcp
# DHCP - Autorisations IPv4 internes

# DMZ
sudo ufw allow in on enp0s8 from 0.0.0.0/0 to any port 67 proto udp

# LAN
sudo ufw allow in on enp0s9 from 0.0.0.0/0 to any port 67 proto udp

# MGMT
sudo ufw allow in on enp0s10 from 0.0.0.0/0 to any port 67 proto udp# Activation du pare-feu
sudo ufw enable

# Verification
sudo ufw status verbose
