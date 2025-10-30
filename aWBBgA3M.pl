#!/usr/bin/perl
# 日志错误统计结果
# 从日志文件: /workspace/sample.log

use strict;
use warnings;

# 错误统计
my %error_stats = (
    'CRITICAL' => 1,
    'ERROR' => 4,
    'EXCEPTION' => 1,
    'FATAL' => 1,
    'WARN' => 2,
);

my $total_errors = 9;

print "日志文件 '/workspace/sample.log' 的错误统计:\n";
print '=' x 40 . "\n";
for my $error_type (sort keys %error_stats) {
    print sprintf("%-10s: %d\n", $error_type, $error_stats{$error_type});
}
print sprintf("%-10s: %d\n", 'TOTAL', $total_errors);
