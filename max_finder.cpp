#include <iostream>
#include <vector>
#include <algorithm>
#include <fstream>
#include <string>
#include <cstdlib>
#include <ctime>

int findMax(const std::vector<int>& arr) {
    if (arr.empty()) {
        throw std::runtime_error("Array is empty");
    }
    
    int max = arr[0];
    for (size_t i = 1; i < arr.size(); ++i) {
        if (arr[i] > max) {
            max = arr[i];
        }
    }
    return max;
}

std::string generateRandomFilename() {
    const std::string charset = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
    const int filenameLength = 10; // Length of the random part of the filename
    
    srand(static_cast<unsigned int>(time(nullptr)));
    
    std::string filename = "output_";
    for (int i = 0; i < filenameLength; ++i) {
        filename += charset[rand() % charset.length()];
    }
    filename += ".txt";
    
    return filename;
}

int main() {
    // Example array
    std::vector<int> numbers = {3, 7, 2, 9, 1, 8, 4, 6, 5};
    
    try {
        int maxNumber = findMax(numbers);
        
        // Generate random filename
        std::string filename = generateRandomFilename();
        
        // Write the maximum number to the file
        std::ofstream outFile(filename);
        if (!outFile) {
            std::cerr << "Error: Could not create file " << filename << std::endl;
            return 1;
        }
        
        outFile << "Maximum number in the array: " << maxNumber << std::endl;
        outFile.close();
        
        std::cout << "Maximum number found: " << maxNumber << std::endl;
        std::cout << "Result saved to file: " << filename << std::endl;
        
    } catch (const std::exception& e) {
        std::cerr << "Error: " << e.what() << std::endl;
        return 1;
    }
    
    return 0;
}