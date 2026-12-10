// SPDX-License-Identifier: MIT
// Compatible with OpenZeppelin Contracts ^5.7.0
pragma solidity ^0.8.27;

import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";

/// @title JoyfeWhitelist
/// @author Emilio Freire Peris
/// @notice Lista de acceso para el JoyfeGame
contract JoyfeWhitelist is Ownable {
    //El primer valor de un enum es el que se usa por defecto
    enum Status {
        Unregistered,
        Allowed,
        Banned
    }

    mapping(address => Status) private statuses;

    address private joyfeGame;

    event JoyfeGameUpdated(address indexed newJoyfeGame);
    event PlayerAllowed(address indexed player);
    event PlayerBanned(address indexed player);
    event PlayerUnBanned(address indexed player);

    error NotAuthorized(address caller);
    error InvalidAccess();
    error PlayerIsBanned(address caller);
    error PlayerNotBanned(address player);

    modifier isOwnerOrGame() {
        if (msg.sender != joyfeGame && msg.sender != owner()) {
            revert NotAuthorized(msg.sender);
        }
        _;
    }

    constructor(address initialOwner) Ownable(initialOwner) {}

    /// @notice Actualiza la direccion del contarto del juego
    /// @param _newGame Es la nueva direccion del juego que va a ser usada
    function setJoyfeGame(address _newGame) external onlyOwner {
        if (_newGame == address(0)) revert InvalidAccess();

        joyfeGame = _newGame;
        emit JoyfeGameUpdated(_newGame);
    }

    /// @notice Permite el acceso al JoyfeGame a un jugador
    /// @param _player Usuario al que se va a admitir
    function allow(address _player) external isOwnerOrGame {
        if (statuses[_player] == Status.Banned) revert PlayerIsBanned(_player);

        statuses[_player] = Status.Allowed;
        emit PlayerAllowed(_player);
    }

    /// @notice Banea un jugador de JoyfeGame
    /// @param _player Usuario al que se va a banear
    function ban(address _player) external isOwnerOrGame {
        if (isBanned(_player)) revert PlayerIsBanned(_player);

        statuses[_player] = Status.Banned;
        emit PlayerBanned(_player);
    }

    /// @notice Desbanea a un jugador de Joyfegame
    /// @param _player Jugador al que se va a desbanear
    function unban(address _player) external onlyOwner {
        if (!isBanned(_player)) revert PlayerNotBanned(_player);

        statuses[_player] = Status.Allowed;
        emit PlayerUnBanned(_player);
    }

    /// @notice Compueba si un usuario esta ya admitido
    /// @param _player Usuario al que se va a comprobar
    /// @return true si el usuario esta permitido
    function isAllowed(address _player) public view returns (bool) {
        bool allowed = false;

        if (statuses[_player] == Status.Allowed) allowed = true;

        return allowed;
    }

    /// @notice Compueba si un usuario esta baneado o no
    /// @param _player Usuario al que se va a comprobar
    /// @return true si el usuario esta baneado
    function isBanned(address _player) public view returns (bool) {
        bool banned = false;

        if (statuses[_player] == Status.Banned) banned = true;

        return banned;
    }
}
