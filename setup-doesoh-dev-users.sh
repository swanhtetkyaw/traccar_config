#!/usr/bin/env bash

adduser.sh kyawtun
adduser.sh mbikyaw
adduser.sh kyawmyotun

echo "All users have setup with default password bandula \n";
echo "Users should change their password after first login. \n";
# default to bandula password
# user should change password after first login.

# Disable root login and password authentication
sed -i 's/PermitRootLogin yes/PermitRootLogin no/g' /etc/ssh/sshd_config
sed -i 's/PasswordAuthentication yes/PasswordAuthentication no/g' /etc/ssh/sshd_config
service ssh restart

echo "root login and password authentication are disabled.";
