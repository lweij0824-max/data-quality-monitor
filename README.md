# 数据质量监控系统

基于尚硅谷尚品汇大数据项目的离线数仓数据质量保障系统。

## 项目结构

```
data-quality-monitor/
├── init.sql                 # MySQL建库建表脚本
├── null_id.sh               # 空值检测规则
├── duplicate.sh             # 重复值检测规则
├── range.sh                 # 值域检测规则
├── day_on_day.sh            # 环比增长检测规则
├── week_on_week.sh          # 同比增长检测规则
├── check_ods.sh             # ODS层检测脚本
├── check_dwd.sh             # DWD层检测脚本
├── check_dim.sh             # DIM层检测脚本
├── check_notification.py    # 告警通知（邮件/睿象云）
├── azclient.py              # Azkaban API封装
├── check_ods.py             # ODS层调度脚本
├── check_dwd.py             # DWD层调度脚本
├── check_dim.py             # DIM层调度脚本
├── azkaban.project          # Azkaban项目配置
├── data_supervisor.flow     # 质量监控工作流
└── README.md
```

## 检测规则

| 规则 | 脚本 | 监控对象 | 阈值 |
|------|------|---------|------|
| 空值检测 | null_id.sh | dwd_order_info.id, dim_user_info.id | 0~10 |
| 重复值检测 | duplicate.sh | dwd_order_info.id, dim_user_info.id | 0~5 |
| 值域检测 | range.sh | ods_order_info.final_amount | 0~100000 |
| 环比检测 | day_on_day.sh | ods_order_info 数据量 | -10%~+10% |
| 同比检测 | week_on_week.sh | ods_order_info 数据量 | -10%~+50% |

## 使用方式

1. 执行 `init.sql` 初始化MySQL监控库
2. 将脚本上传至集群节点（hadoop102）
3. 通过Azkaban上传 `azkaban.project` + `data_supervisor.flow` 及所有脚本文件（打包为zip）
4. 启动数仓工作流后，运行质量监控工作流
