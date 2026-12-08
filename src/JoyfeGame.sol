// SPDX-License-Identifier: MIT
// Compatible with OpenZeppelin Contracts ^5.7.0
pragma solidity ^0.8.27;

import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";
import {JoyfeToken} from "./JoyfeToken.sol";
import {JoyfeWhitelist} from "./JoyfeWhitelist.sol";

contract JoyfeGame is Ownable {
    struct Jugador {
        string nick;
        uint256 registerDate;
        uint256 ammountBoughtItems;
        bool isRegistered;
    }

    struct Item {
        string nombre;
        uint256 joyPrice;
        uint256 stock;
        bool isActive;
    }

    JoyfeToken private joyfeToken;
    JoyfeWhitelist private joyfeWhitelist;
    uint256 private withdrawalThreshold;
    uint256 private nextItemId = 1;

    uint256 public constant JOY_per_ETH = 10000;

    mapping(address => Jugador) public players;
    mapping(uint256 => Item) public items;
    mapping(address => uint256[]) public playersInventory;

    error PlayerNotValid(address _playerAddress);
    error InvalidWithdrawalThreshold(uint256 withdrawalThreshold);
    error InvalidAddress(address _address);

   

    modifier onlyAllowedPlayer(address _playerAddress) {
        if (!joyfeWhitelist.isAllowed(_playerAddress))
            revert PlayerNotValid(_playerAddress);
        _;
    }

    constructor(
        address _tokenAddress,
        address _whitelistAddress,
        uint256 _withdrawalThreshold
    ) Ownable(msg.sender) {
        if (_withdrawalThreshold == 0)
            revert InvalidWithdrawalThreshold(_withdrawalThreshold);

        withdrawalThreshold = _withdrawalThreshold;
        joyfeToken = JoyfeToken(_tokenAddress);
        joyfeWhitelist = JoyfeWhitelist(_whitelistAddress);
    }

    function allowPlayer(address _playerAddress) external onlyOwner {
        if (_playerAddress == address(0)) revert InvalidAddress(_playerAddress);
        joyfeWhitelist.allow(_playerAddress);
        
    }

    function banPlayer(address _playerAddress) external onlyOwner {
        if (_playerAddress == address(0)) revert InvalidAddress(_playerAddress);
        joyfeWhitelist.ban(_playerAddress);
    }

    function registerPlayer(string _nick) external {
        if(!joyfeWhitelist.isAllowed(msg.sender) ) revert 
    }
}
