# 网络数据获取与保存程序

这个Dart程序演示了如何异步获取网络数据并将其保存到随机命名的.dart文件中。

## 功能特点

- 异步网络请求
- 使用http包进行HTTP请求
- 随机文件名生成
- 错误处理机制
- 文件保存功能

## 代码结构

`network_data_fetcher.dart` 包含以下主要函数：

1. `fetchAndSaveNetworkData(String url)` - 主要的异步函数，用于获取网络数据并保存到随机命名的.dart文件中
2. `fetchAndSaveWithHttpPackage(String url)` - 使用http包的替代实现
3. `main()` - 示例用法

## 使用方法

1. 确保已安装Dart SDK
2. 在项目目录下运行 `dart pub get` 安装依赖
3. 运行程序: `dart network_data_fetcher.dart`

## 依赖

- `http: ^0.13.5` - 用于HTTP请求

## 生成的文件

程序运行时会生成一个随机命名的.dart文件（格式：data_XXXXX.dart），其中包含从指定URL获取的数据。

## 示例输出

```
数据已保存到: data_12345.dart
成功获取数据并保存到文件: data_12345.dart
文件大小: 292 字节
文件内容预览:
{
  "userId": 1,
  "id": 1,
  "title": "delectus aut autem",
  "body": "quia et suscipit..."
}
```