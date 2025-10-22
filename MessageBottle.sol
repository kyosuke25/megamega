// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract MessageBottle {
    mapping(address => string) private _messages;

    function setMessage(string calldata newMessage) public {
        _messages[msg.sender] = newMessage;
    }

    function getMessage() public view returns (string memory) {
        return _messages[msg.sender];
    }
}
