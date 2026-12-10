### JOYFEGAME

Este proyecto se basa en una version muy basica de un juego con jugadores y objetos.

## RESUMEN CONTRATOS

Funciona de forma en la que tiene su propio token ERC-20, el JoyfeToken que se usa como divisa en el juego, en este caso solo vale para comprar objetos.

Luego esta la whitelist, que dice quien esta admitido para jugar al juego, esto lo elige el owner que es el que despliega el contrato del JoyfeGame. Los jugadores pueden estar sin registrar, permitidos y baneados, esto esta en un enum de JoyfeWhitelist, por defecto estan sin registrar, se tienen que registrar ellos llamando a una funcion externa de JoyfeGame pasando el nick que quieren usar.

Y por ultimo esta el JoyfeGame, que contiene la logica de negocio del juego como las estructuras de los jugadores y los objetos al igual que todas las funciones con las que se interactua con el propio juego, como comprar objetos, conseguir informacion de su perfil o inventario.

## Comunicacion entre contratos

Primero es importante saber el orden de despliegue de los contratos:

1. Primero se despliega el token con el address del owner que quieras (no lo saca automaticamente del address que lo despliega)

2. Ahora hay que hacer el mismo proceso con la whitelist

3. Y ahora en el juego hay que pasar el address del contrato del token y de la whitelist junto al minimo de retirada automatica que quieras en wei. (Ahora si en este el owner sale de quien haya hecho el despliegue)

4. Y por ultimo tenemos que irnos tanto al token como a la whitelist para decirles el address del contrato que tiene el juego

Con esto ya estarian desplegados y listos para comunicarse.

Ahora, la comunicacion viene principalmente del juego a los otros 2 contratos.

Con el token interactua cuando pasas de ETH a JOY porque tiene que mintearte a tu cuenta el JOY recibiendo el ETH y guardandoselo al address del juego. Tambien interactua cuando compras un objeto y transfiere ese JOY que te has gastado en el objeto al owner en este caso.

Con la whitelist la comunicacion proviene principalmente cuando se tiene que trabajar con el estado de la cuenta de un jugador, ya sea para permitir a un usuario en el juego o banearlo o consultar si esta una cosa o la otra.

### Retirada automatica de ETH

Como he dicho antes, una vez que le dices al contrato del juego la cantidad minima de retirada, una vez que llegue a lo indicado se lo dara a la cuenta de owner.

Esto sucede porque cada vez que se llama a la funcion de pasar de ETH a JOY, se recibe el ETH por el payable y se mintea el cambio equivalente (que eso lo declaras en una variable del contrato del juego) y ademas se comprueba con la funcion _checkAndWithdraw(), que es una funcion privada que comprueba si el value actual del contrato es igual o mayor al que esta ya definido, si esto se cumple se saca el balance del contrato y se le pasa a la direccion del owner con .call() y se emite el evento de que se ha retirado el ETH.

Por cierto, en la testnet (sepolia) en la que he desplegado todo esta el minimo de retiro bastante bajo porque google cloud da 0.05 ETH y ese ha sido mi faucet.

Pero en produccion seria de 10 ETH

## Funcion extra

Pense que para el juego le vendria bien una forma de poder actualizar los objetos una vez creados, entonces, inspirandome del tipico metodo patch de una api cualquiera, hice algo parecido.

La funcion updateItem() recibe todos los campos que recibiria por defecto para ser creados con la diferencia de que aqui si le pasas 0 o "" a los campos correspondientes seran ignorados.

Por ejemplo:

Le pasas todos los campos con "" o 0 menos el stock y le pones 100, en este caso, se ignoraran todos los campos del objeto menos el stock que se actualizara a 100.

## Comentario personal

Para el proyecto he usado muy poca IA, sobre todo para guiarme un poco y que me explicase ciertas cosas.

Todos los comentarios de natspec los he puesto yo, he picado la mayoria del programa a mano. Las unicas excepciones siendo la funcion de _checkAndWithdraw() y algunos errores y eventos del juego cuando ya estaba un poco cansado de crear un error por cada if. Hice las comprobaciones, le puse un error y evento que no existia y luego le pedi que los declarase arriba.

Eso si, los nombres de las capturas y el archivo de DATOS.md, ha sido todo IA.

(Entregue esto pero luego me di cuenta de que algunas funciones y variables no estaban en el orden oficial de solidity y lo volvi a montar todo)