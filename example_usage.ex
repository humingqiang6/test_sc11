# 引入宏定义
defmodule Example do
  require CompileInfoMacro

  # 使用基本版本的宏
  CompileInfoMacro.print_and_save_compile_info("这是示例信息")

  def hello do
    # 在函数内部使用宏
    CompileInfoMacro.print_and_save_compile_info("函数内部信息")
    "Hello, world!"
  end

  def test_extended do
    # 使用扩展版本的宏
    CompileInfoMacro.print_and_save_extended_compile_info("扩展信息测试")
    "Extended info test"
  end
end