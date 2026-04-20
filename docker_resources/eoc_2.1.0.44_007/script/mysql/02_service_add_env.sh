cp /etc/systemd/system/mariadb.service.d/migrated-from-my.cnf-settings.conf /etc/systemd/system/mariadb.service.d/migrated-from-my.cnf-settings.conf_20221223

sed -i'' -r -e "/\[Service\]/a\EnvironmentFile=/home/pdb/privacydb/eoc/script/mysql/01_pdb_mysql_env.sh" /etc/systemd/system/mariadb.service.d/migrated-from-my.cnf-settings.conf 

echo 'Add /etc/systemd/system/mariadb.service.d/migrated-from-my.cnf-settings.conf' 
sed -n '4,5p' /etc/systemd/system/mariadb.service.d/migrated-from-my.cnf-settings.conf

