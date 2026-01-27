# Crystal程序 - 使用Shard包管理器
# 文件名: shard_example.cr

# 引入需要的库（需要先在shard.yml中配置）
require "http/client"
require "json"

# 简单的HTTP请求示例
def fetch_data(url : String)
  begin
    response = HTTP::Client.get(url)
    return response.body
  rescue e : Exception
    puts "请求失败: #{e.message}"
    nil
  end
end

# JSON解析示例
def parse_json(json_string : String)
  begin
    json = JSON.parse(json_string)
    return json
  rescue e : JSON::ParseException
    puts "JSON解析失败: #{e.message}"
    nil
  end
end

# 主函数
def main
  puts "=== Shard包管理器示例 ==="
  puts
  
  # 示例1: 获取JSON数据
  url = "https://api.github.com/users/octocat"
  puts "正在获取数据: #{url}"
  
  data = fetch_data(url)
  if data
    puts "获取成功!"
    puts "数据长度: #{data.size} 字符"
    
    # 解析JSON
    parsed = parse_json(data)
    if parsed
      puts "\n用户信息:"
      puts "  登录名: #{parsed["login"]?}"
      puts "  ID: #{parsed["id"]?}"
      puts "  类型: #{parsed["type"]?}"
      puts "  粉丝数: #{parsed["followers"]?}"
    end
  end
  
  puts
  puts "=== 示例完成 ==="
end

# 运行主函数
main
