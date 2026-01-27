# 示例：使用 CompilerLogger 宏
import CompilerLogger

defmodule Example do
  # 在编译时记录信息
  log("模块 Example 正在被定义")

  def hello do
    log("函数 hello 被调用")
    "Hello, World!"
  end

  log("模块 Example 定义完成")
end

# 编译时也会执行
log("脚本开始执行")

result = Example.hello()
IO.puts("结果: #{result}")

log("脚本执行完成")
