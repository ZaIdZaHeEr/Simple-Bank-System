// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract SimpleBank {
    mapping(address => uint) balances;

    event Deposit(address indexed user, uint amount);
    event Withdraw(address indexed user, uint amount);

    function deposit() public payable {
        require(msg.value > 0, "Send more ETH");
        balances[msg.sender] += msg.value;

        emit Deposit(msg.sender, msg.value);
    }

    function withdraw(uint256 __amount) external {
        require(__amount <= balances[msg.sender], "Insufficient Balance");
        balances[msg.sender] -= __amount;
        payable(msg.sender).transfer(__amount);

        emit Withdraw(msg.sender, __amount);
    }

    function getBalance() external view returns (uint256) {
        return (balances[msg.sender]);
    }

    function getBankBalance() external view returns (uint256) {
        return (address(this).balance);
    }
}
