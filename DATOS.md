# Datos del despliegue

Red testnet: Sepolia
EOA del despliegue (owner): 0x04b92FA643066FbFdd81bfBc46CF93117Dc88B49

| Contrato       | Address                                    | Verificado (enlace)                                                                 |
|----------------|--------------------------------------------|-------------------------------------------------------------------------------------|
| JoyfeToken     | 0x84e0D45D517D0026432Ee725D79b9A1277CCBA9e | https://sepolia.etherscan.io/address/0x84e0D45D517D0026432Ee725D79b9A1277CCBA9e#code |
| JoyfeWhitelist | 0xa524297d80E5953191442B270A5948351E6A816F | https://sepolia.etherscan.io/address/0xa524297d80E5953191442B270A5948351E6A816F#code |
| JoyfeGame      | 0xEf53eD846d4C05A2CB5607855C605dEFe70a65A1 | https://sepolia.etherscan.io/address/0xEf53eD846d4C05A2CB5607855C605dEFe70a65A1#code |

| Requisito | Prueba realizada                                             | TX hash                                                            |
|-----------|--------------------------------------------------------------|--------------------------------------------------------------------|
| F-1       | Mint desde cuenta no autorizada                              | 0xbfe327715be7066ac8a63f09609c87de0c2c53d7afd0d403e0cc62b89f0e85d9 |
| F-2       | Whitelist: permitir, banear y consultar estado               | (consulta view - captura)                                          |
| F-3       | Dar de alta (allowPlayer) desde JoyfeGame                    | 0xd2d3b29159956cc83ce9d63c597d1c087476018220d79253336218e83daaa550 |
| F-4       | Registro de jugador con alias (y rechazo sin permiso)        | 0x28bd1594a47b4e2f732c8c9489d578953f2ff82467a361cb0715512dac382a3b / 0xaf7861cc9bcf28bbd76815c8936161233f23e8da4d55238491bca3dae26d6148 |
| F-5       | Swap ETH→JOY con el tipo de cambio definido                  | 0x7c378468663b883c465096bb66e2bb1440d66e42aebc43e16c99bb88e3103fc4 |
| F-6       | Crear ítem en catálogo y activarlo                           | 0x0029fef9afe99e8018dad4e1963189aeedfe6271cf5e6e22a95ad4c48fe512d7 / 0xef2380a8a3bffd4296eaa77f6179bc7abe0f578640e00a3610f118fcd937cfa6 |
| F-7       | Approve en JoyfeToken + compra de ítem con JOY (buyItem)     | 0x44b7dc3fa6d11b18d25e652c0c6786da567c89bc367aa033d63da3490059f600 / 0x00f035c7580554073cff0b26ef4fb4090699cf3293da2cd55fa406073f4c852b |
| F-8       | Consulta de perfil e inventario del jugador                  | (llamada view - captura)                                           |
| F-9       | Swap que supera el umbral y retira ETH automáticamente       | 0x47e0e067c0154967b5604b9a1268ca06844db46f928bd508d2c5bc3248babb5d |
| F-10      | Edición parcial de ítem (updateItem estilo PATCH)            | 0x0217958296e4fdbe058d047f317949724852f1addabbc55db78dee7ab9c0a3a |
