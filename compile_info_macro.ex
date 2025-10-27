defmodule CompileInfoMacro do
  @moduledoc """
  定义一个宏用于在编译时打印信息并保存到随机命名的.ex文件中
  """

  defmacro print_compile_info(message) do
    # 获取当前时间戳以用于随机命名
    timestamp = System.system_time(:second)
    random_suffix = :rand.uniform(10000)
    filename = "compile_info_#{timestamp}_#{random_suffix}.ex"

    # 编译时打印信息
    IO.puts("编译时信息: #{inspect(message)}")
    IO.puts("信息将保存到文件: #{filename}")

    # 准备要写入文件的内容
    content = """
    # 编译时生成的文件
    # 生成时间: #{DateTime.utc_now() |> DateTime.to_string()}
    # 信息内容: #{inspect(message)}

    defmodule CompileInfo do
      def get_info, do: unquote(message)
    end
    """

    # 将信息写入随机命名的文件
    File.write(filename, content)
    IO.puts("已将编译信息保存到: #{filename}")

    # 返回原始消息作为宏的结果
    quote do
      unquote(message)
    end
  end

  # 一个示例函数，展示如何使用宏
  def example_usage do
    print_compile_info("这是一个编译时信息示例")
  end
end

# 使用宏的示例
defmodule ExampleModule do
  require CompileInfoMacro

  # 使用宏，这将在编译时执行
  CompileInfoMacro.print_compile_info("Hello from compile time!")
  CompileInfoMacro.print_compile_info(%{app: "MyApp", version: "1.0.0", timestamp: DateTime.utc_now()})

  def test do
    "运行时函数"
  end
end