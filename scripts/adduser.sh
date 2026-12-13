#!/bin/bash

# create users 
sudo useradd -m devuser
sudo useradd -m supportuser
sudo useradd -m adminuser

# verify user
id devuser
id supportuser
id adminuser

# Verify home directories
ls -ld /home/devuser /home/supportuser /home/adminuser

echo "All users created and verified successfully!"
