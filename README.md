# Elixir 宏：编译时信息打印与保存

## 概述
本项目定义了一个Elixir宏，用于在编译时打印信息并将其保存到随机命名的.ex文件中。

## 宏定义

`compile_info_macro.ex` 文件包含以下宏定义：

```elixir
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
```

## 宏的功能

1. **编译时执行**：宏在代码编译期间执行，而不是运行时
2. **信息打印**：将指定的消息打印到控制台
3. **随机文件名生成**：使用时间戳和随机数生成唯一的文件名
4. **文件保存**：将信息保存到随机命名的.ex文件中
5. **模块生成**：生成包含信息的Elixir模块

## 使用方法

1. 将代码保存为 `.ex` 文件
2. 使用 `elixir -c filename.ex` 编译文件
3. 观察控制台输出的编译时信息
4. 检查生成的随机命名文件

## 预期输出

当编译包含宏调用的代码时，将看到类似以下的输出：
```
编译时信息: "Hello from compile time!"
信息将保存到文件: compile_info_1678886400_1234.ex
已将编译信息保存到: compile_info_1678886400_1234.ex
```

同时会生成一个随机命名的.ex文件，内容如下：
```elixir
# 编译时生成的文件
# 生成时间: 2023-03-14 12:00:00Z
# 信息内容: "Hello from compile time!"

defmodule CompileInfo do
  def get_info, do: "Hello from compile time!"
end
```

## 注意事项

- 宏在编译时执行，因此所有操作（如打印、文件写入）都发生在编译阶段
- 生成的文件名是唯一的，使用时间戳和随机数确保不冲突
- 由于使用了 `unquote`，传递给宏的实际值会被插入到生成的代码中