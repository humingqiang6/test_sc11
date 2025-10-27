/**
 * 过滤数组中的偶数
 * @param {number[]} arr - 输入的数字数组
 * @returns {number[]} - 返回只包含偶数的新数组
 */
function filterEvenNumbers(arr) {
    if (!Array.isArray(arr)) {
        throw new Error('输入必须是一个数组');
    }
    
    return arr.filter(num => {
        if (typeof num !== 'number' || !Number.isInteger(num)) {
            throw new Error('数组中的所有元素都必须是整数');
        }
        return num % 2 === 0;
    });
}

/**
 * 将过滤后的偶数数组保存到文件
 * @param {number[]} arr - 输入的数字数组
 * @param {string} filename - 要保存的文件名
 * @returns {number[]} - 返回过滤后的偶数数组
 */
function filterAndSaveEvenNumbers(arr, filename) {
    const evenNumbers = filterEvenNumbers(arr);
    
    // 使用Node.js的文件系统模块
    const fs = require('fs');
    
    // 将结果写入文件
    fs.writeFileSync(filename, JSON.stringify(evenNumbers, null, 2));
    
    console.log(`偶数数组已保存到文件: ${filename}`);
    return evenNumbers;
}

// 示例使用
if (require.main === module) {
    const testArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12];
    const evenNumbers = filterEvenNumbers(testArray);
    console.log('原数组:', testArray);
    console.log('偶数:', evenNumbers);
    
    // 生成随机文件名并保存
    const randomFileName = 'even_numbers_' + Math.random().toString(36).substring(2, 10) + '.json';
    filterAndSaveEvenNumbers(testArray, randomFileName);
}

// 导出函数以供其他模块使用
module.exports = { filterEvenNumbers, filterAndSaveEvenNumbers };