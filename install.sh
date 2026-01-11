#!/bin/bash

echo "Installing 'lab'..."

curl -sL https://codeberg.org/Iced-Coded/lab/raw/branch/main/lab -o /tmp/lab

sudo install -m 755 /tmp/lab /usr/local/bin/lab

rm /tmp/lab

echo "'lab' was successfully installed"
echo "Run 'lab' to get started"
