defmodule CompileInfoMacro do
  @moduledoc """
  定义一个宏用于在编译时打印信息并保存到随机命名的.ex文件中
  """

  defmacro print_and_save_compile_info(info) do
    # 获取当前时间戳作为随机部分
    timestamp = System.system_time(:second)
    random_suffix = :rand.uniform(10000)
    filename = "compile_info_#{timestamp}_#{random_suffix}.ex"

    # 编译时获取的信息
    compile_info = %{
      file: __CALLER__.file,
      line: __CALLER__.line,
      module: __CALLER__.module,
      function: __CALLER__.function,
      info_provided: info,
      compile_time: DateTime.utc_now()
    }

    # 将信息转换为字符串格式
    content = 
      compile_info
      |> inspect(limit: :infinity, pretty: true)
      |> Kernel.<>("\n")

    # 保存到随机命名的文件
    File.write!(filename, content)

    quote do
      IO.puts("编译时信息已保存到文件: #{unquote(filename)}")
      IO.inspect(unquote(Macro.escape(compile_info)), label: "编译时信息")
    end
  end

  # 另一个版本，可以捕获更多编译上下文信息
  defmacro print_and_save_extended_compile_info(info \\ nil) do
    timestamp = System.system_time(:second)
    random_suffix = :rand.uniform(10000)
    filename = "extended_compile_info_#{timestamp}_#{random_suffix}.ex"

    # 收集编译时信息
    compile_context = %{
      file: __CALLER__.file,
      line: __CALLER__.line,
      module: __CALLER__.module,
      function: __CALLER__.function,
      context: __CALLER__.context,
      lexical_tracker: __CALLER__.lexical_tracker,
      context_modules: __CALLER__.context_modules,
      aliases: __CALLER__.aliases,
      requires: __CALLER__.requires,
      imports: __CALLER__.imports,
      info_provided: unquote(info),
      compile_time: DateTime.utc_now()
    }

    content = 
      compile_context
      |> inspect(limit: :infinity, pretty: true)
      |> Kernel.<>("\n")

    File.write!(filename, content)

    quote do
      IO.puts("扩展编译时信息已保存到文件: #{unquote(filename)}")
      IO.inspect(unquote(Macro.escape(compile_context)), label: "扩展编译时信息")
    end
  end
end