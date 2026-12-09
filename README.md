### JOYFEGAME

Este proyecto se basa en una version muy basica de un juego con jugadores y objetos.

Funciona de forma en la que tiene su propio token ERC-20, el JoyfeToken que se usa como divisa en el juego, en este caso solo vale para comprar objetos.

Luego esta la whitelist que dice quien esta admitido a jugar al joyfegame, esto lo elige el owner que es el que desliega el contrato del JoyfeGame.Los jugadores pueden estar sin registrar, permitidos y baneados, esto esta en un enum de JoyfeWhitelist, por defecto estan sin registrar, se tienen que registrar ellos llamando a una funcion externa de JoyfeGame.