#!/usr/bin/env bash

## Restore track-1 server

#restore db
sudo systemctl status traccar.service
sudo systemctl status apache2
cd /mnt/volume_sgp1_04
wget https://df93c8d3d710b343.storage.googleapis.com/traccar/tk1/db/20190509.sql.gz
gzip -d 20190411.sql.gz
nohup mysql -u traccar_user -pbandula traccar < 20190725.sql &


# Find last backup  gsutil ls -l gs://df93c8d3d710b343/traccar/tk1/db/


