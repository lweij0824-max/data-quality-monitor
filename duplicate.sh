#!/usr/bin/env bash
# 监控某张表一列的重复值
while getopts "t:d:c:s:x:l:" arg; do
  case $arg in
  t) TABLE=$OPTARG ;;
  d) DT=$OPTARG ;;
  c) COL=$OPTARG ;;
  s) MIN=$OPTARG ;;
  x) MAX=$OPTARG ;;
  l) LEVEL=$OPTARG ;;
  ?) echo "unkonw argument"; exit 1 ;;
  esac
done

[ "$DT" ] || DT=$(date -d '-1 day' +%F)
[ "$LEVEL" ] || LEVEL=0

HIVE_DB=gmall
HIVE_ENGINE=hive
mysql_user="root"
mysql_passwd="000000"
mysql_host="hadoop102"
mysql_DB="data_supervisor"
mysql_tbl="duplicate"

RESULT=$($HIVE_ENGINE -e "set hive.cli.print.header=false;select count(1) from (select $COL from $HIVE_DB.$TABLE where dt='$DT' group by $COL having count($COL)>1) t1;")

mysql -h"$mysql_host" -u"$mysql_user" -p"$mysql_passwd" \
  -e"INSERT INTO $mysql_DB.$mysql_tbl VALUES('$DT', '$TABLE', '$COL', $RESULT, $MIN, $MAX, $LEVEL)
ON DUPLICATE KEY UPDATE \`value\`=$RESULT, value_min=$MIN, value_max=$MAX, notification_level=$LEVEL;"
