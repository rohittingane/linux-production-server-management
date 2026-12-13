#!/bin/bash

# Assign users to department groups
sudo usermod -aG devteam devuser
sudo usermod -aG supportteam supportuser
sudo usermod -aG admteam adminuser

# Verify group
id devuser
id supportuser
id adminuser

echo "All users assigned and verified successfully!"
