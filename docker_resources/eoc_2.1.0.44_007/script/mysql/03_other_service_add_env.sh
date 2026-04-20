cp /etc/init.d/mysqld /etc/init.d/mysqld_20221223
sed -i'' -r -e "/\### END INIT INFO/a\. /home/pdb/privacydb/eoc/script/mysql/01_pdb_mysql_env.sh" /etc/init.d/mysqld

echo 'cat /etc/init.d/mysqld' 
sed -n '17,20p' /etc/init.d/mysqld