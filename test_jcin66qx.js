const { expect } = require('chai');
const { filterEvenNumbers } = require('./filterEvenNumbers_0mnwhg0x.js');

describe('filterEvenNumbers', function() {
  it('should filter even numbers from an array', function() {
    const input = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
    const expected = [2, 4, 6, 8, 10];
    const result = filterEvenNumbers(input);
    
    expect(result).to.deep.equal(expected);
  });

  it('should return an empty array when no even numbers are present', function() {
    const input = [1, 3, 5, 7, 9];
    const expected = [];
    const result = filterEvenNumbers(input);
    
    expect(result).to.deep.equal(expected);
  });

  it('should return all numbers when all are even', function() {
    const input = [2, 4, 6, 8, 10];
    const expected = [2, 4, 6, 8, 10];
    const result = filterEvenNumbers(input);
    
    expect(result).to.deep.equal(expected);
  });

  it('should handle negative even numbers', function() {
    const input = [-4, -3, -2, -1, 0, 1, 2, 3, 4];
    const expected = [-4, -2, 0, 2, 4];
    const result = filterEvenNumbers(input);
    
    expect(result).to.deep.equal(expected);
  });

  it('should throw an error when input is not an array', function() {
    expect(() => filterEvenNumbers('not an array')).to.throw('输入必须是一个数组');
    expect(() => filterEvenNumbers(null)).to.throw('输入必须是一个数组');
    expect(() => filterEvenNumbers(undefined)).to.throw('输入必须是一个数组');
  });

  it('should throw an error when array contains non-integer values', function() {
    expect(() => filterEvenNumbers([1, 2, '3', 4])).to.throw('数组中的所有元素都必须是整数');
    expect(() => filterEvenNumbers([1, 2, 3.5, 4])).to.throw('数组中的所有元素都必须是整数');
    expect(() => filterEvenNumbers([1, 2, null, 4])).to.throw('数组中的所有元素都必须是整数');
  });

  it('should return an empty array for an empty input array', function() {
    const input = [];
    const expected = [];
    const result = filterEvenNumbers(input);
    
    expect(result).to.deep.equal(expected);
  });
});