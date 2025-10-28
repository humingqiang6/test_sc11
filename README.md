# 日志解析脚本

这个Perl脚本用于解析日志文件，统计错误次数，并将结果保存到一个随机命名的.pl文件中。

## 功能

- 解析日志文件中的错误
- 统计错误数量
- 保存错误详情到随机命名的Perl文件中
- 支持自定义错误模式匹配

## 使用方法

```bash
perl log_parser.pl <log_file_path> [error_pattern]
```

参数说明：
- `log_file_path`: 要解析的日志文件路径
- `error_pattern`: 可选的自定义错误模式（默认为 'ERROR|error|Error|failed|Failed|exception|Exception|critical|Critical'）

## 示例

```bash
# 使用默认错误模式
perl log_parser.pl /path/to/logfile.log

# 使用自定义错误模式
perl log_parser.pl /path/to/logfile.log "ERROR|WARN|FATAL"
```

## 输出

脚本会生成一个随机命名的.pl文件，其中包含：
- 错误计数变量
- 包含所有错误行的数组
- 包含摘要信息的哈希表
- 用于打印摘要的函数

## 生成的文件内容

生成的Perl文件包含以下元素：
- `$ERROR_COUNT`: 错误总数
- `@ERROR_LINES`: 包含所有匹配错误行的数组
- `%SUMMARY`: 包含日志文件信息、总行数、错误数和错误模式的哈希
- `print_summary()`函数: 用于打印摘要信息