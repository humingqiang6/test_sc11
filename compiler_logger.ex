defmodule CompilerLogger do
  @moduledoc """
  提供编译时日志记录功能
  """

  defmacro log(message) do
    quote do
      # 生成随机文件名
      random_filename = generate_random_filename()

      # 获取当前文件和行号信息
      file = __ENV__.file
      line = __ENV__.line

      # 准备要写入的内容
      log_content = """
      [#{Time.utc_now() |> Time.format!("%H:%M:%S")}] 
      文件: #{file}
      行号: #{line}
      消息: #{inspect(unquote(message))}
      """

      # 打印到控制台
      IO.puts("🔍 编译时日志: #{log_content}")

      # 写入文件
      File.write!(random_filename, log_content)

      unquote(message)
    end
  end

  defp generate_random_filename do
    timestamp = System.system_time(:millisecond)
    random_part = :crypto.strong_rand_bytes(4) |> Base.url_encode64(padding: false)
    "compile_log_#{timestamp}_#{random_part}.ex"
  end
end
