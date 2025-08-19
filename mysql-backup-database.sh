#Stop Traccar Service
sudo systemctl stop traccar.service
sudo nohup ~/traccar-config/track-test/mysql-backup-database.sh &
#Backup database
now=$(date +"%Y_%m_%d")
dbname=tc_backup_
bk_filename=$dbname$now

mysqldump -hlocalhost -utraccar_user -pbandula traccar --single-transaction  > /mnt/volume_sgp1_04/$bk_filename.sql
