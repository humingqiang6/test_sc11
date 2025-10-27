// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义事件
    event ValueChanged(address indexed sender, uint256 oldValue, uint256 newValue);
    event Transfer(address indexed from, address indexed to, uint256 value);
    event LogMessage(string message, uint256 timestamp);

    uint256 public value;
    
    constructor(uint256 initialValue) {
        value = initialValue;
        // 在构造函数中触发事件
        emit ValueChanged(msg.sender, 0, initialValue);
    }
    
    // 函数：更新值并触发事件
    function updateValue(uint256 newValue) external {
        uint256 oldValue = value;
        value = newValue;
        
        // 触发ValueChanged事件
        emit ValueChanged(msg.sender, oldValue, newValue);
    }
    
    // 函数：执行转账并触发事件
    function transfer(address to, uint256 amount) external {
        // 这里只是模拟转账，不实际执行转账操作
        emit Transfer(msg.sender, to, amount);
    }
    
    // 函数：记录日志消息并触发事件
    function logMessage(string memory message) external {
        emit LogMessage(message, block.timestamp);
    }
}