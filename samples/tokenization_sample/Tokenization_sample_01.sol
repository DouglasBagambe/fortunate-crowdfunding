// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract BuildingToken {
    string public name = "Kampala Tower Shares";
    string public symbol = "KTS";
    uint256 public totalSupply = 1000000; // 1 million tokens
    uint8 public decimals = 18;
    
    address public owner;
    string public buildingAddress = "Plot 15, Nakasero Road, Kampala";
    uint256 public buildingValue = 500000; // $500,000 USD
    
    mapping(address => uint256) public balanceOf;
    mapping(address => bool) public verified;
    
    event Transfer(address indexed from, address indexed to, uint256 value);
    event PropertyTransfer(address indexed newOwner);
    
    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner can call this");
        _;
    }
    
    modifier onlyVerified() {
        require(verified[msg.sender], "Must be verified investor");
        _;
    }
    
    constructor() {
        owner = msg.sender;
        balanceOf[owner] = totalSupply;
        verified[owner] = true;
    }
    
    function transfer(address to, uint256 amount) public onlyVerified returns (bool) {
        require(balanceOf[msg.sender] >= amount, "Insufficient balance");
        require(verified[to], "Recipient must be verified");
        
        balanceOf[msg.sender] -= amount;
        balanceOf[to] += amount;
        
        emit Transfer(msg.sender, to, amount);
        return true;
    }
    
    function verifyInvestor(address investor) public onlyOwner {
        verified[investor] = true;
    }
    
    function getOwnershipPercentage(address investor) public view returns (uint256) {
        return (balanceOf[investor] * 100) / totalSupply;
    }
}