#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 生成随机文件名的函数
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_name = '';
    for (1..$length) {
        $random_name .= $chars[rand @chars];
    }
    return $random_name . '.pl';
}

# 检查命令行参数
if (@ARGV < 1) {
    print "用法: $0 <日志文件路径> [输出文件路径]\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $output_file = $ARGV[1] || generate_random_filename();

# 检查日志文件是否存在
unless (-e $log_file) {
    print "错误: 日志文件 '$log_file' 不存在\n";
    exit 1;
}

# 打开日志文件
open(my $fh, '<', $log_file) or die "无法打开日志文件 '$log_file': $!";

# 统计错误次数
my $error_count = 0;
my $warning_count = 0;
my $critical_count = 0;
my @error_lines = ();

while (my $line = <$fh>) {
    chomp $line;
    
    # 检查错误、警告和严重错误
    if ($line =~ /(?i)(ERROR|error|Error)/) {
        $error_count++;
        push @error_lines, $line;
    }
    
    if ($line =~ /(?i)(WARNING|warning|Warning|WARN|warn)/) {
        $warning_count++;
    }
    
    if ($line =~ /(?i)(CRITICAL|critical|Critical|FATAL|fatal)/) {
        $critical_count++;
    }
}

close($fh);

# 准备输出内容
my $script_content = <<EOF;
#!/usr/bin/perl
use strict;
use warnings;

# 日志分析结果
print "日志分析结果\\n";
print "=" x 30 . "\\n";
print "总错误数: $error_count\\n";
print "警告数: $warning_count\\n";
print "严重错误数: $critical_count\\n";
print "=" x 30 . "\\n";

print "\\n错误详情:\\n";
EOF

# 添加错误详情
for my $i (0..$#error_lines) {
    $script_content .= sprintf('print "%d: %s\\n";', $i+1, $error_lines[$i]);
}

$script_content .= "\nprint \"\\n分析完成\\n\";\n";

# 写入随机命名的文件
open(my $out_fh, '>', $output_file) or die "无法创建输出文件 '$output_file': $!";
print $out_fh $script_content;
close($out_fh);

print "日志分析完成! 结果已保存到: $output_file\n";
print "错误数: $error_count\n";
print "警告数: $warning_count\n";
print "严重错误数: $critical_count\n";