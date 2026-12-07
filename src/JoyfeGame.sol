// SPDX-License-Identifier: MIT
// Compatible with OpenZeppelin Contracts ^5.7.0
pragma solidity ^0.8.27;

import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";
import {JoyfeToken} from "./JoyfeToken.sol";
import {JoyfeWhitelist} from "./JoyfeWhitelist.sol";

contract JoyfeGame is Ownable {
    JoyfeToken private joyfeToken;
    JoyfeWhitelist private joyfeWhitelist;
    address private ownerAddress;
    uint256 private withdrawalThreshold;

    uint256 public constant JOY_per_ETH = 10000;

    error InvalidWithdrawalThreshold(uint256 withdrawalThreshold);

    constructor(
        address _ownerAddress,
        address _tokenAddress,
        address _whitelistAddress,
        uint256 _withdrawalThreshold
    ) {
        if (!_withdrawalThreshold > 0)
            revert InvalidWithdrawalThreshold(_withdrawalThreshold);

        withdrawalThreshold = _withdrawalThreshold;
        ownerAddress = _ownerAddress;
        joyfeToken = JoyfeToken(_tokenAddress);
        joyfeWhitelist = JoyfeWhitelist(_whitelistAddress);
    }
}
