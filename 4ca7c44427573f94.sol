// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract PayableContract {
    address public owner;

    constructor() {
        owner = msg.sender;
    }

    /// @notice A payable function that accepts Ether
    function deposit() external payable {
        require(msg.value > 0, "Must send some Ether");
    }

    /// @notice Withdraw all funds (only owner)
    function withdraw() external {
        require(msg.sender == owner, "Only owner can withdraw");
        payable(owner).transfer(address(this).balance);
    }

    /// @notice Get contract balance
    function getBalance() external view returns (uint256) {
        return address(this).balance;
    }
}
