// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract bankProject1 {
   // Individual account will have...
   struct accounts {
      string name;
      uint256 accountBalance;
      address accountNumber;
      bool accountStatus;
   }

   // map address to account
   mapping (address => accounts) public differentAccounts;

   // Create an account
   function createAccount(string memory _name) public {
      differentAccounts[msg.sender] =  accounts({
         name: _name,
         accountBalance: 0,
         accountNumber: msg.sender,
         accountStatus: true
      });
   }

   // User deposits an amount
   function userDeposit() payable public {
      differentAccounts[msg.sender].accountBalance += msg.value;
   }

   // User withdraw from account
   function userWithdraw(uint256 _amount) public {
      // CEI  CHECK - EFFECT - INTERACTION
      (bool isWithdrawn, ) = payable(msg.sender).call{value: _amount}("");
      require(isWithdrawn, "Withdrawal failed!");
   }

   // Owner A can transfer to B
   function transferToB(address payable _receiver, uint256 _amount) payable public {
      differentAccounts[msg.sender].accountBalance -= _amount;
      differentAccounts[_receiver].accountBalance += _amount;
   }

   // Close Account
   function closeAccount() public {
      differentAccounts[msg.sender].accountStatus = false;
   }
}