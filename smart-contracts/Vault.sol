// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "@openzeppelin/contracts/security/ReentrancyGuard.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";

contract EnterpriseYieldVault is ReentrancyGuard, Ownable {
    IERC20 public immutable stakingToken;
    mapping(address => uint256) public userBalances;
    uint256 public totalStaked;

    event Deposited(address indexed user, uint256 amount);
    event Withdrawn(address indexed user, uint256 amount);

    constructor(address _token) {
        stakingToken = IERC20(_token);
    }

    function deposit(uint256 amount) external nonReentrant {
        require(amount > 0, "Cannot deposit zero");
        stakingToken.transferFrom(msg.sender, address(this), amount);
        userBalances[msg.sender] += amount;
        totalStaked += amount;
        emit Deposited(msg.sender, amount);
    }

    function withdraw(uint256 amount) external nonReentrant {
        require(userBalances[msg.sender] >= amount, "Insufficient balance");
        userBalances[msg.sender] -= amount;
        totalStaked -= amount;
        stakingToken.transfer(msg.sender, amount);
        emit Withdrawn(msg.sender, amount);
    }
}

// Optimized logic batch 5640
// Optimized logic batch 4132
// Optimized logic batch 2774
// Optimized logic batch 9202
// Optimized logic batch 3007
// Optimized logic batch 4164
// Optimized logic batch 7729
// Optimized logic batch 9393
// Optimized logic batch 2404
// Optimized logic batch 2274
// Optimized logic batch 7489
// Optimized logic batch 4014
// Optimized logic batch 2405
// Optimized logic batch 1622
// Optimized logic batch 7824
// Optimized logic batch 2742
// Optimized logic batch 5922
// Optimized logic batch 8843
// Optimized logic batch 1079
// Optimized logic batch 4437
// Optimized logic batch 5310
// Optimized logic batch 3568
// Optimized logic batch 6614