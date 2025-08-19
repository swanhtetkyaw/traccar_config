Documentation for setting up traccar from scratch, including backup and restore.

## Setting server

    sudo ./traccar-setup.sh
    
## Install 

    sudo ./install-apache-mysql-traccar.sh

## Database backup


Stop Traccar Service

	sudo systemctl stop traccar.service

Since database restore can take hours, run in background.

    sudo nohup ./mysql-backup-database.sh &


## Traccar upgrade   

Typically for upgrading, you will just run this section.

In case, upgrading fail, you may want to backup the database. However, there is daily backup and database backup may not necessary. 

    sudo traccar-update-script.sh 

  



    
