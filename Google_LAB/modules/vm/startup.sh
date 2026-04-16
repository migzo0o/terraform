#!/bin/bash
set -e 
sudo apt-get update
sudo apt-get install apache2 php php-mysql -y
sudo systemctl restart apache2