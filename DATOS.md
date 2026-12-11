# Datos del despliegue

Red testnet: Sepolia
EOA del despliegue (owner): 0x04b92FA643066FbFdd81bfBc46CF93117Dc88B49

| Contrato       | Address                                    | Verificado (enlace)                                                                 |
|----------------|--------------------------------------------|-------------------------------------------------------------------------------------|
| JoyfeToken     | 0xc4c753412E48575B855b6b8CE7f90308C2f803ea | https://sepolia.etherscan.io/address/0xc4c753412E48575B855b6b8CE7f90308C2f803ea#code |
| JoyfeWhitelist | 0xCB44A868db16A5e2F82F32F01c577B2F6315d82D | https://sepolia.etherscan.io/address/0xCB44A868db16A5e2F82F32F01c577B2F6315d82D#code |
| JoyfeGame      | 0x453641e91443F9eC54e3E4FF126172143289F924 | https://sepolia.etherscan.io/address/0x453641e91443F9eC54e3E4FF126172143289F924#code |

| Requisito | Prueba realizada                                             | TX hash |
|-----------|--------------------------------------------------------------|---------|
| F-1       | Mint desde cuenta no autorizada                              | 0x01c68d8fbaa5ac3beb4c552e936e2811dfab38b1d4634442f10493b58179619c |
| F-2       | Whitelist: permitir, banear y consultar estado               | 0x6332f7414e45a042530bd50831344feb995be0a9c43a5a21ef1a49218f85176a / 0x1de7eae218e0cd33aa6de5c0fc9ff215ba71f896dd1420a447b22d6900142730 |
| F-3       | Dar de alta (allowPlayer) y banear (banPlayer) en JoyfeGame  | 0x6332f7414e45a042530bd50831344feb995be0a9c43a5a21ef1a49218f85176a / 0x1de7eae218e0cd33aa6de5c0fc9ff215ba71f896dd1420a447b22d6900142730 |
| F-4       | Registro de jugador con alias (y rechazo sin permiso)        | 0xbee5e1d2f91ba34d4392a0828fca4dd4bb5d8e34bf9665118a284ea8220b89c1 / 0xd5394aa2656f16ae7ff8bdad8bdbb16397326ddb705bed7d22008cb3dc514196 |
| F-5       | Swap ETH→JOY con el tipo de cambio definido                  | 0x4aec4c66506360ed839b01832f51330e6f2061782d501bd9ef87ef80760dc0a1 / 0x6308b3d5c773203cafc32761bc40c1af5f0086007d49e6f5c076fbd3bb338dd |
| F-6       | Crear ítem en catálogo y activarlo                           | 0x2742096c53f976987c6cdcbc6d5ef597eb8c5f6cdca9e09d6d9a042a45261651 / 0x2aeb5d62f782e9b1e99c78f3d30f6e75f715f44e400169d2a09ce00321bd9e0d |
| F-7       | Approve en JoyfeToken + compra de ítem con JOY (buyItem)     | 0x6ce3243c1300d3422b9b88e00bb314a7219bc92a748794a5bd285aeb750e1acf / 0x38a4efc2a56256df45fd1a0d61e5d19f7610cd02e2beac01057d447d5b6ec8f7 |
| F-8       | Consulta de perfil e inventario del jugador                  | (llamada view - captura) |
| F-9       | Swap que supera el umbral y retira ETH automáticamente       | 0x674cc3b975f1eeae59f95156c6798863e6c136940aa16cde5048510aa028c3b0 |
| F-10      | Edición parcial de ítem (updateItem estilo PATCH)            | 0xe924a1513d9b9adef1b954499d89cadf4b0f2b648e714c30feba7a2371aa4927 |
