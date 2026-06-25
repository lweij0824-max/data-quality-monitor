#!/usr/bin/env bash
DT=$1
[ "$DT" ] || DT=$(date -d '-1 day' +%F)

# 检查表 dim_user_info 的重复ID
bash duplicate.sh -t dim_user_info -d "$DT" -c id -s 0 -x 5 -l 0

# 检查表 dim_user_info 的空ID
bash null_id.sh -t dim_user_info -d "$DT" -c id -s 0 -x 10 -l 0
