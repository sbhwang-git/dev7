cp /etc/init.d/mysql /etc/init.d/mysql_20221223
sed -i'' -r -e "/\### END INIT INFO/a\. /home/pdb/privacydb/eoc/script/mysql/01_pdb_mysql_env.sh" /etc/init.d/mysql

echo 'cat /etc/init.d/mysql' 
sed -n '14,15p' /etc/init.d/mysql
