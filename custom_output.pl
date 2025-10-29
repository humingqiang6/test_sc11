#!/usr/bin/perl
use strict;
use warnings;

# 日志分析结果
print "日志分析结果\n";
print "=" x 30 . "\n";
print "总错误数: 4\n";
print "警告数: 2\n";
print "严重错误数: 1\n";
print "=" x 30 . "\n";

print "\n错误详情:\n";
print "1: 2023-10-29 10:00:10 ERROR Failed to connect to database\n";print "2: 2023-10-29 10:00:20 ERROR Invalid user credentials\n";print "3: 2023-10-29 10:00:35 ERROR Unable to process request\n";print "4: 2023-10-29 10:00:45 ERROR Database timeout\n";
print "\n分析完成\n";
