#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 日志解析脚本 - 统计错误次数
sub parse_log_file {
    my ($log_file) = @_;
    
    # 检查日志文件是否存在
    unless (-e $log_file) {
        print "错误: 日志文件 '$log_file' 不存在\n";
        return;
    }
    
    # 打开日志文件
    open(my $fh, '<', $log_file) or die "无法打开文件 '$log_file': $!";
    
    my $error_count = 0;
    my @error_lines = ();
    
    # 逐行读取文件
    while (my $line = <$fh>) {
        chomp $line;
        
        # 查找包含错误关键词的行（可根据需要修改关键词）
        if ($line =~ /error|ERROR|Error|exception|EXCEPTION|Exception|fail|FAIL|Fail/i) {
            $error_count++;
            push @error_lines, $line;
        }
    }
    
    close($fh);
    
    # 输出结果
    print "日志文件: $log_file\n";
    print "错误次数: $error_count\n";
    
    if (@error_lines) {
        print "\n发现的错误行:\n";
        for my $i (0..$#error_lines) {
            print(($i+1) . ". $error_lines[$i]\n");
        }
    }
    
    # 创建统计结果文件
    my $basename = fileparse($log_file, qr/\.[^.]*/);
    my $output_file = "${basename}_error_stats.txt";
    
    open(my $out_fh, '>', $output_file) or die "无法创建输出文件 '$output_file': $!";
    print $out_fh "日志文件: $log_file\n";
    print $out_fh "错误次数: $error_count\n";
    print $out_fh "统计时间: " . localtime() . "\n";
    
    if (@error_lines) {
        print $out_fh "\n错误详情:\n";
        for my $i (0..$#error_lines) {
            print $out_fh (($i+1) . ". $error_lines[$i]\n");
        }
    }
    
    close($out_fh);
    print "\n统计结果已保存到: $output_file\n";
}

# 主程序
if (@ARGV < 1) {
    print "用法: $0 <log_file>\n";
    print "示例: $0 application.log\n";
    exit 1;
}

my $log_file = $ARGV[0];
parse_log_file($log_file);