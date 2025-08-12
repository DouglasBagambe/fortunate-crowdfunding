// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract InvestmentDAO {
    address public knitter = 0x1234567890123456789012345678901234567890;
    address public salonOwner = 0x9876543210987654321098765432109876543210;
    uint256 public totalFunds = 0;
    uint256 public knitterVotes = 0;
    uint256 public salonVotes = 0;
    bool public votingOpen = true;
    bool public fundsDistributed = false;
    
    struct Investor {
        uint256 investment;
        bool hasVoted;
        bool votedForKnitter;
    }
    
    mapping(address => Investor) public investors;
    address[] public investorList;
    
    event InvestmentMade(address investor, uint256 amount);
    event VoteCast(address voter, bool forKnitter);
    event FundsDistributed(address winner, uint256 amount);
    
    function invest() public payable {
        require(msg.value > 0, "Must invest something");
        require(votingOpen, "Voting closed");
        
        if (investors[msg.sender].investment == 0) {
            investorList.push(msg.sender);
        }
        
        investors[msg.sender].investment += msg.value;
        totalFunds += msg.value;
        
        emit InvestmentMade(msg.sender, msg.value);
    }
    
    function vote(bool forKnitter) public {
        require(investors[msg.sender].investment > 0, "Must be investor");
        require(!investors[msg.sender].hasVoted, "Already voted");
        require(votingOpen, "Voting closed");
        
        investors[msg.sender].hasVoted = true;
        investors[msg.sender].votedForKnitter = forKnitter;
        
        if (forKnitter) {
            knitterVotes++;
        } else {
            salonVotes++;
        }
        
        emit VoteCast(msg.sender, forKnitter);
    }
    
    function distributeFunds() public {
        require(votingOpen, "Already distributed");
        require(investorList.length >= 10, "Need 10 investors");
        
        votingOpen = false;
        fundsDistributed = true;
        
        address winner = knitterVotes > salonVotes ? knitter : salonOwner;
        uint256 businessShare = (totalFunds * 70) / 100; // 70% to business
        uint256 remainingFunds = totalFunds - businessShare;
        
        payable(winner).transfer(businessShare);
        
        emit FundsDistributed(winner, businessShare);
    }
    
    function claimProfits() public {
        require(fundsDistributed, "Funds not distributed yet");
        require(investors[msg.sender].investment > 0, "Not an investor");
        
        uint256 investorShare = (investors[msg.sender].investment * 30) / 100;
        investors[msg.sender].investment = 0; // Prevent double claiming
        
        payable(msg.sender).transfer(investorShare);
    }
}