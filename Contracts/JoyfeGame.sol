// SPDX-License-Identifier: MIT
// Compatible with OpenZeppelin Contracts ^5.7.0
pragma solidity ^0.8.27;

import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";
import {JoyfeToken} from "./JoyfeToken.sol";
import {JoyfeWhitelist} from "./JoyfeWhitelist.sol";

/// @title JoyfeGame
/// @author Emilio Freire Peris
/// @notice Contrato que contiene la logica de negocio del joyfegame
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

    uint256 public constant JOY_PER_ETH = 10000;

    mapping(address => Jugador) private players;
    mapping(uint256 => Item) public items;
    mapping(address => uint256[]) private playersInventory;

    event PlayerRegistered(address _address);
    event MintedJOY(uint256 _amount);
    event ItemCreated(uint256 _id);
    event ItemBought(uint256 _id);
    event ItemUpdated(uint256 indexed _id);
    event FundsWithdrawn(address indexed to, uint256 amount);

    error PlayerNotValid(address _playerAddress);
    error InvalidWithdrawalThreshold(uint256 withdrawalThreshold);
    error InvalidAddress(address _address);
    error PlayerAlreadyRegistered(address _address);
    error InvalidNick(string _nick);
    error InvalidAmount(uint256 _amount);
    error InvalidItemName();
    error InvalidId();
    error OutOfStock();
    error ItemNotActive();
    error TransferFailed();

    modifier onlyAllowedPlayer(address _playerAddress) {
        if (!joyfeWhitelist.isAllowed(_playerAddress))
            revert PlayerNotValid(_playerAddress);
        _;
    }

    modifier onlyActivePlayer(address _playerAddress) {
        if (
            !joyfeWhitelist.isAllowed(_playerAddress) ||
            joyfeWhitelist.isBanned(_playerAddress) ||
            !players[_playerAddress].isRegistered
        ) revert PlayerNotValid(_playerAddress);
        _;
    }

    constructor(
        address _tokenAddress,
        address _whitelistAddress,
        uint256 _withdrawalThreshold
    ) Ownable(msg.sender) {
        if (_tokenAddress == address(0)) revert InvalidAddress(_tokenAddress);
        if (_whitelistAddress == address(0))
            revert InvalidAddress(_whitelistAddress);
        if (_withdrawalThreshold == 0)
            revert InvalidWithdrawalThreshold(_withdrawalThreshold);

        withdrawalThreshold = _withdrawalThreshold;
        joyfeToken = JoyfeToken(_tokenAddress);
        joyfeWhitelist = JoyfeWhitelist(_whitelistAddress);
    }

    ///@notice Esta funcion sirve para que el contrato no de error cuando le pasan directamente ether
    receive() external payable {
        _checkAndWithdraw();
    }

    /// @notice funcion que incluye a un jugador a la whitelist
    /// @param _playerAddress address del jugador al que se va a meter a la whitelist
    function allowPlayer(address _playerAddress) external onlyOwner {
        if (_playerAddress == address(0)) revert InvalidAddress(_playerAddress);
        joyfeWhitelist.allow(_playerAddress);
    }

    /// @notice funcion que banea a un jugador
    /// @param _playerAddress addrress del jugador a banear
    function banPlayer(address _playerAddress) external onlyOwner {
        if (_playerAddress == address(0)) revert InvalidAddress(_playerAddress);
        joyfeWhitelist.ban(_playerAddress);
    }

    /// @notice una vez que se haya metido a un jugador en la whitelist, debe usar esta funcion para volverse un jugador permitido, asi registrandose
    /// @param _nick nombre del jugador que va a tener en el juego
    function registerPlayer(
        string calldata _nick
    ) external onlyAllowedPlayer(msg.sender) {
        if (bytes(_nick).length == 0) revert InvalidNick(_nick);
        if (players[msg.sender].isRegistered)
            revert PlayerAlreadyRegistered(msg.sender);

        players[msg.sender].nick = _nick;
        players[msg.sender].isRegistered = true;
        players[msg.sender].registerDate = block.timestamp;

        emit PlayerRegistered(msg.sender);
    }

    ///@notice funcion que transforma ETH en JOY
    function swapETHforJOY() external payable onlyActivePlayer(msg.sender) {
        if (msg.value == 0) revert InvalidAmount(msg.value);

        uint256 cantidad = msg.value * JOY_PER_ETH;

        joyfeToken.mint(msg.sender, cantidad);
        emit MintedJOY(cantidad);

        _checkAndWithdraw();
    }

    ///@notice funcion que crea un item
    /// @param _name nombre del item a crear
    /// @param _price precio en JOY del item a crear
    /// @param _stock stock inicial que va a tener el item
    function createItem(
        string calldata _name,
        uint256 _price,
        uint256 _stock
    ) external onlyOwner {
        if (bytes(_name).length == 0) revert InvalidItemName();
        if (_price == 0) revert InvalidAmount(_price);
        if (_stock == 0) revert InvalidAmount(_stock);

        items[nextItemId].nombre = _name;
        items[nextItemId].joyPrice = _price;
        items[nextItemId].stock = _stock;
        items[nextItemId].isActive = false;

        emit ItemCreated(nextItemId);

        nextItemId += 1;
    }

    ///@notice esta funcion cambia el estado activo o no activo de un item en funcion de si le pasas true o false como segundo paramero
    /// @param _itemId objeto que quieres poner como activo o inactivo
    /// @param _active true activa y false desactiva
    function setItemActive(uint256 _itemId, bool _active) external onlyOwner {
        if (_itemId == 0 || _itemId >= nextItemId) revert InvalidId();

        if (_active) {
            items[_itemId].isActive = true;
        } else {
            items[_itemId].isActive = false;
        }
    }

    /// @notice un usuario puede comprar un objeto, si el usuario no tiene JOY suficiente, le propio transferFrom ya gestiona el error
    /// @param _itemId item del objeto que quieres comprar
    function buyItem(uint256 _itemId) external onlyActivePlayer(msg.sender) {
        if (_itemId == 0 || _itemId >= nextItemId) revert InvalidId();
        if (!items[_itemId].isActive) revert ItemNotActive();
        if (items[_itemId].stock == 0) revert OutOfStock();

        // Cobrar los JOY al jugador
        joyfeToken.transferFrom(msg.sender, owner(), items[_itemId].joyPrice);

        // Meter en el mapping de inventario el objeto a ese jugador y sumar ammountBoughtItems
        playersInventory[msg.sender].push(_itemId);
        players[msg.sender].ammountBoughtItems += 1;

        // Quitar stock a ese item
        items[_itemId].stock -= 1;

        // Emitir el evento
        emit ItemBought(_itemId);
    }

    /// @notice Funcion extra. Lo que queria es crear una funcion estilo patch, como si fuera una api, para los objetos
    /// @param _itemId ID del item a modificar
    /// @param _newName Nuevo nombre (dejar "" para no modificar)
    /// @param _newPrice Nuevo precio en JOY (poner 0 para no modificar)
    /// @param _newStock Nuevo stock (poner 0 para no modificar)
    function updateItem(
        uint256 _itemId,
        string calldata _newName,
        uint256 _newPrice,
        uint256 _newStock
    ) external onlyOwner {
        if (_itemId == 0 || _itemId >= nextItemId) revert InvalidId();

        if (bytes(_newName).length > 0) {
            items[_itemId].nombre = _newName;
        }
        if (_newPrice > 0) {
            items[_itemId].joyPrice = _newPrice;
        }
        if (_newStock > 0) {
            items[_itemId].stock = _newStock;
        }

        emit ItemUpdated(_itemId);
    }

    /// @notice funcion que devuelve el perfil de un jugador valido
    /// @param _playerAddress el address del usuario del que quieres ver el perfil
    /// @return Estructura Jugador con sus datos
    function getPlayerProfile(
        address _playerAddress
    ) external view returns (Jugador memory) {
        if (!players[_playerAddress].isRegistered)
            revert InvalidAddress(_playerAddress);

        return players[_playerAddress];
    }

    /// @notice funcion que devuelve el inventario de un jugador valido
    /// @param _playerAddress el address del usuario del que quieres conseguir el inventario
    /// @return Array con los IDs de los items comprados
    function getPlayerInventory(
        address _playerAddress
    ) external view returns (uint256[] memory) {
        if (!players[_playerAddress].isRegistered)
            revert InvalidAddress(_playerAddress);

        return playersInventory[_playerAddress];
    }

    ///@notice la funcion verifica si se ha llegado al minimo para retirar de el valor del contrato hacia el address del owner
    function _checkAndWithdraw() private {
        uint256 balance = address(this).balance;
        if (balance >= withdrawalThreshold) {
            (bool success, ) = payable(owner()).call{value: balance}("");

            if (!success) revert TransferFailed();
            emit FundsWithdrawn(owner(), balance);
        }
    }
}
