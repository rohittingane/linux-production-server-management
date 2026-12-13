#!/bin/bash

# Create groups
sudo groupadd devteam
sudo groupadd supportteam
sudo groupadd admteam

# group verify
getent group devteam
getent group supportteam
getent group admteam

echo "All groups created and verified successfully!"
