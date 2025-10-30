# 日志解析脚本

## log_parser.pl

这是一个Perl脚本，用于解析日志文件并统计错误次数。

### 功能
- 解析日志文件中的错误信息
- 统计不同类型的错误（ERROR、FATAL、WARN、CRITICAL、EXCEPTION）
- 将统计结果保存到随机命名的.pl文件中

### 使用方法
```bash
perl log_parser.pl <日志文件路径>
```

例如：
```bash
perl log_parser.pl sample.log
```

### 输出
脚本会：
1. 在控制台显示错误统计结果
2. 生成一个随机命名的.pl文件，其中包含统计结果

### 示例
运行示例：
```
$ perl log_parser.pl sample.log
日志文件 'sample.log' 的错误统计:
========================================
CRITICAL  : 1
ERROR     : 4
EXCEPTION : 1
FATAL     : 1
WARN      : 2
TOTAL     : 9

统计结果已保存到随机命名的文件: aWBBgA3M.pl
```