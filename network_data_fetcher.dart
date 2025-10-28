import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    // 使用http包发送GET请求
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode != 200) {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
    
    // 生成随机文件名
    final random = Random();
    final randomFileName = 'data_${random.nextInt(100000)}.dart';
    
    // 创建文件并写入数据
    final file = File(randomFileName);
    await file.writeAsString(response.body);
    
    print('数据已保存到: $randomFileName');
    return randomFileName;
  } catch (e) {
    print('获取网络数据时出错: $e');
    rethrow;
  }
}

/// 使用http包的替代实现（需要添加http依赖）
/// 这个函数演示了使用第三方包的方式
Future<String> fetchAndSaveWithHttpPackage(String url) async {
  // 这个函数与上面的函数功能相同，只是展示了如何使用http包
  return await fetchAndSaveNetworkData(url);
}

/// 主函数示例
void main() async {
  // 示例：获取JSONPlaceholder的数据
  final url = 'https://jsonplaceholder.typicode.com/posts/1';
  
  try {
    final fileName = await fetchAndSaveNetworkData(url);
    print('成功获取数据并保存到文件: $fileName');
    
    // 验证文件内容
    final file = File(fileName);
    if (await file.exists()) {
      print('文件大小: ${await file.length()} 字节');
      print('文件内容预览:');
      final content = await file.readAsString();
      print(content.length > 200 ? content.substring(0, 200) + '...' : content);
    }
  } catch (e) {
    print('执行过程中发生错误: $e');
  }
}