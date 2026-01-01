//SPDX-License-Identifier: MIT
pragma solidity ^0.8.7;

//Data types - values and references
contract ValueTypes {
    bool public b = true;
    uint public u = 123; // uint = uint 256 0 to 2**256 - 1
                                    // uint8 0 to 2**8 - 1
    int public i = -123; // int = int256 -2**255 to 2**255 -1 

    int public minInt = type(int).min;
    int public maxInt = type(int).max;
    address public addr = 0x7E636d22854ec47980A8Ad45984fd3d2EDee93CA;
    bytes32 public b32 = 0x0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef;
}
