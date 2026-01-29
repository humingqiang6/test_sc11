# Crystal 使用 Shards 包管理器的示例
# 需要先安装 Shards: https://github.com/crystal-lang/shards

require "json"
require "yaml"

# 示例：定义一个简单的 API 客户端
class GitHubAPI
  def self.get_user(username)
    # 这里使用 HTTP 客户端示例
    puts "获取用户: #{username}"
  end
end

# 示例：解析 JSON 和 YAML 数据
def parse_data
  json_data = %({"name": "Crystal", "version": "1.0"})
  yaml_data = "name: Shards\nversion: 0.1"
  
  puts JSON.parse(json_data)
  puts YAML.parse(yaml_data)
end

# Shards 依赖配置示例
# 在 shard.yml 文件中:
#
# name: my_app
# version: 0.1.0
#
# dependencies:
#   http-client:
#     github: crystal-lang/crystal-http-client
#   json:
#     version: ~> 1.0

puts "Crystal 使用 Shards 包管理器示例"
puts "运行 'shards install' 来安装依赖"
puts "运行 'shards build' 来构建项目"

parse_data
