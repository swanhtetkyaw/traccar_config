## Traccar VM setup

1. Create Ubuntu latest LTS VM, typically rebuild.
2. Reset root password.
3. Login with root users


## setup users

    git clone https://github.com/yathit/traccar-config.git

Run add user

    traccar-config/traccar/server-setup/adduser.sh kyawtun
    traccar-config/traccar/server-setup/adduser.sh mbikyaw
    
Logout and loggin with ssh.

## Secure ssh login

sudo vi /etc/ssh/sshd_config

Edit ssh configuration to disable root login and password login.

PermitRootLogin no
PasswordAuthentication no

Then reboot the system or restart ssh demon `sudo service ssh restart`.    