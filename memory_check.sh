#!/bin/bash

# 脚本：检查系统内存使用情况
# 作者：系统监控工具
# 日期：$(date)

echo "系统内存使用情况报告"
echo "====================="
echo "生成时间: $(date)"
echo ""

# 显示内存使用情况
echo "内存使用详情："
free -h

echo ""
echo "内存使用百分比："
free | awk 'NR==2{printf "内存使用率: %.2f%%\n", $3*100/$2 }'

echo ""
echo "详细内存信息："
cat /proc/meminfo | grep -E "(MemTotal|MemFree|MemAvailable|Buffers|Cached)"

echo ""
echo "内存使用排名前10的进程："
ps aux --sort=-%mem | head -11

echo ""
echo "脚本执行完成！"