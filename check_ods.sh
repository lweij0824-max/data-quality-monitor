#!/usr/bin/env bash
DT=$1
[ "$DT" ] || DT=$(date -d '-1 day' +%F)

# 检查表 ods_order_info 数据量日环比增长
bash day_on_day.sh -t ods_order_info -d "$DT" -s -10 -x 10 -l 1

# 检查表 ods_order_info 数据量周同比增长
bash week_on_week.sh -t ods_order_info -d "$DT" -s -10 -x 50 -l 1

# 检查表 ods_order_info 订单异常值
bash range.sh -t ods_order_info -d "$DT" -c final_amount -a 0 -b 100000 -s 0 -x 100 -l 1
