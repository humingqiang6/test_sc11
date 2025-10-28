#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <sstream>

// 模板函数：交换两个变量的值
template<typename T>
void swapValues(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generateRandomFileName(const std::string& extension = ".txt") {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(100000, 999999); // 生成6位随机数
    
    std::ostringstream oss;
    oss << "swap_result_" << dis(gen) << extension;
    return oss.str();
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
void saveSwapResult(T& a, T& b, const std::string& filename) {
    // 先交换值
    swapValues(a, b);
    
    // 保存到文件
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "After swap:\n";
        file << "a = " << a << "\n";
        file << "b = " << b << "\n";
        file.close();
        std::cout << "Swap result saved to: " << filename << std::endl;
    } else {
        std::cerr << "Unable to open file: " << filename << std::endl;
    }
}

// 重载版本：先交换再保存，不修改原始值（通过传入副本）
template<typename T>
void saveSwapResult(const T& original_a, const T& original_b, const std::string& filename) {
    T a = original_a;
    T b = original_b;
    
    // 交换值
    swapValues(a, b);
    
    // 保存到文件
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Original values:\n";
        file << "a = " << original_a << "\n";
        file << "b = " << original_b << "\n\n";
        file << "After swap:\n";
        file << "a = " << a << "\n";
        file << "b = " << b << "\n";
        file.close();
        std::cout << "Swap result saved to: " << filename << std::endl;
    } else {
        std::cerr << "Unable to open file: " << filename << std::endl;
    }
}

int main() {
    // 示例1：整数交换
    int x = 10, y = 20;
    std::cout << "Original values: x = " << x << ", y = " << y << std::endl;
    
    std::string filename1 = generateRandomFileName(".txt");
    saveSwapResult(x, y, filename1);
    
    std::cout << "After function call: x = " << x << ", y = " << y << std::endl << std::endl;
    
    // 示例2：浮点数交换（使用不修改原始值的版本）
    double a = 3.14, b = 2.71;
    std::cout << "Original values: a = " << a << ", b = " << b << std::endl;
    
    std::string filename2 = generateRandomFileName(".txt");
    saveSwapResult(a, b, filename2);
    
    std::cout << "Original values still: a = " << a << ", b = " << b << std::endl << std::endl;
    
    // 示例3：字符串交换
    std::string str1 = "Hello", str2 = "World";
    std::cout << "Original strings: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    
    std::string filename3 = generateRandomFileName(".txt");
    saveSwapResult(str1, str2, filename3);
    
    std::cout << "After function call: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    
    return 0;
}