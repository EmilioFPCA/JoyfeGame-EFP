// SPDX-License-Identifier: MIT
// Compatible with OpenZeppelin Contracts ^5.7.0
pragma solidity ^0.8.27;

import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";
import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";

/// @title JoyfeToken
/// @author Emilio Freire Peris
/// @notice Token del JoyfeGame (JOY)

contract JoyfeToken is ERC20, Ownable {
    address private joyfeGame;

    error NotJoyfeGame(address caller);
    error InvalidAddress();

    event JoyfeGameUpdated(address newJoyfeGame);

    constructor(
        address initialOwner
    ) ERC20("JoyfeToken", "JOY") Ownable(initialOwner) {}

    modifier isJoyfeGame() {
        if (msg.sender != joyfeGame) revert NotJoyfeGame(msg.sender);
        _;
    }

    /// @notice Actualiza la direccion del contarto del juego
    /// @param _newGame Es la nueva direccion del juego que va a ser usada
    function setJoyfeGame(address _newGame) external onlyOwner {
        if (_newGame == address(0)) revert InvalidAddress();

        joyfeGame = _newGame;
        emit JoyfeGameUpdated(_newGame);
    }

    /// @notice Minteo sacado de Openzepellin (Public cambiado por external)
    /// @param to  Address al que se le va a dar el JOY
    /// @param amount Cantidad a mintear
    function mint(address to, uint256 amount) external isJoyfeGame {
        _mint(to, amount);
    }
}
