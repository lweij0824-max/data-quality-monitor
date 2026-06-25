#!/usr/bin/env bash
DT=$1
[ "$DT" ] || DT=$(date -d '-1 day' +%F)

# 检查表 dwd_order_info 重复ID
bash duplicate.sh -t dwd_order_info -d "$DT" -c id -s 0 -x 5 -l 0

# 检查表 dwd_order_info 的空ID
bash null_id.sh -t dwd_order_info -d "$DT" -c id -s 0 -x 10 -l 0
