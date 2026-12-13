#!/bin/bash

set -e 

# Check password status
sudo -n  passwd -S devuser
sudo -n  passwd -S supportuser
sudo -n  passwd -S adminuser

echo "All user password statuses checked successfully!"
