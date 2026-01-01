//SPDX-License-Identifier: MIT
pragma solidity ^0.8.7;

// contract Counter {
//     uint256 public count;
//     function increment() external {
//         count += 1; 
//     }
// }

interface ICounter{
    function count() external view returns(uint);
    function increment() external; 
}

contract Mycontract{
    function incrementCounter(address _coutner) external{
        ICounter(_coutner).increment();
    }
    function getCount(address _counter) external view returns (uint256){
        return ICounter(_counter).count();
    }
}
