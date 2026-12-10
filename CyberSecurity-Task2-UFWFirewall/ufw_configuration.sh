#!/usr/bin/env bash

set -e

KALI_IP="192.168.56.10"

echo "Resetting UFW rules..."
sudo ufw --force reset

echo "Setting default firewall policies..."
sudo ufw default deny incoming
sudo ufw default allow outgoing

echo "Allowing SSH from the authorized Kali host..."
sudo ufw allow proto tcp from "$KALI_IP" to any port 22

echo "Denying HTTP..."
sudo ufw deny 80/tcp

echo "Denying Telnet..."
sudo ufw deny 23/tcp

echo "Denying FTP..."
sudo ufw deny 21/tcp

echo "Enabling UFW..."
sudo ufw --force enable

echo "Active firewall configuration:"
sudo ufw status verbose
