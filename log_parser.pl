#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 函数：生成随机文件名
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
    print "用法: $0 <日志文件路径>\n";
    exit 1;
}

my $log_file = $ARGV[0];

# 检查日志文件是否存在
unless (-e $log_file) {
    print "错误: 日志文件 '$log_file' 不存在\n";
    exit 1;
}

# 打开日志文件
open(my $fh, '<', $log_file) or die "无法打开日志文件 '$log_file': $!";

# 统计错误计数
my %error_counts = (
    'ERROR' => 0,
    'FATAL' => 0,
    'WARN' => 0,
    'CRITICAL' => 0,
    'EXCEPTION' => 0
);

# 逐行读取并统计错误
while (my $line = <$fh>) {
    chomp $line;
    
    # 检查各种错误类型
    $error_counts{'ERROR'}++ if $line =~ /\bERROR\b/i;
    $error_counts{'FATAL'}++ if $line =~ /\bFATAL\b/i;
    $error_counts{'WARN'}++ if $line =~ /\bWARN\b/i;
    $error_counts{'CRITICAL'}++ if $line =~ /\bCRITICAL\b/i;
    $error_counts{'EXCEPTION'}++ if $line =~ /\bEXCEPTION\b/i;
}

close($fh);

# 输出统计结果
print "日志文件 '$log_file' 的错误统计:\n";
print "=" x 40 . "\n";
for my $error_type (sort keys %error_counts) {
    print sprintf("%-10s: %d\n", $error_type, $error_counts{$error_type});
}

# 计算总错误数
my $total_errors = 0;
$total_errors += $_ for values %error_counts;
print sprintf("%-10s: %d\n", 'TOTAL', $total_errors);

# 生成随机文件名
my $random_filename = generate_random_filename();

# 创建包含统计结果的Perl脚本
open(my $out_fh, '>', $random_filename) or die "无法创建输出文件 '$random_filename': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "# 日志错误统计结果\n";
print $out_fh "# 从日志文件: $log_file\n\n";
print $out_fh "use strict;\n";
print $out_fh "use warnings;\n\n";

# 输出错误统计的哈希
print $out_fh "# 错误统计\n";
print $out_fh "my \%error_stats = (\n";
for my $error_type (sort keys %error_counts) {
    print $out_fh "    '$error_type' => $error_counts{$error_type},\n";
}
print $out_fh ");\n\n";

# 输出总错误数
print $out_fh "my \$total_errors = $total_errors;\n\n";

# 输出结果
print $out_fh "print \"日志文件 '$log_file' 的错误统计:\\n\";\n";
print $out_fh "print '=' x 40 . \"\\n\";\n";
print $out_fh "for my \$error_type (sort keys \%error_stats) {\n";
print $out_fh "    print sprintf(\"%-10s: %d\\n\", \$error_type, \$error_stats{\$error_type});\n";
print $out_fh "}\n";
print $out_fh "print sprintf(\"%-10s: %d\\n\", 'TOTAL', \$total_errors);\n";

close($out_fh);

print "\n统计结果已保存到随机命名的文件: $random_filename\n";