// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import {EIP712} from "@openzeppelin/contracts/utils/cryptography/EIP712.sol";
import {ECDSA} from "@openzeppelin/contracts/utils/cryptography/ECDSA.sol";
contract AuthorizationToken is ERC20,EIP712 {
    bytes32 public constant TRANSFER_WITH_AUTHORIZATION_TYPEHASH=keccak256("TransferWithAuthorization(address from,address to,uint256 value,uint256 validAfter,uint256 validBefore,bytes32 nonce)");
    mapping(address=>mapping(bytes32=>bool)) public authorizationState;
    event AuthorizationUsed(address indexed authorizer,bytes32 indexed nonce);
    constructor() ERC20("Authorization Token","AUTH") EIP712("Authorization Token","1"){_mint(msg.sender,100_000 ether);}
    function digest(address from,address to,uint256 value,uint256 validAfter,uint256 validBefore,bytes32 nonce) public view returns(bytes32){return _hashTypedDataV4(keccak256(abi.encode(TRANSFER_WITH_AUTHORIZATION_TYPEHASH,from,to,value,validAfter,validBefore,nonce)));}
    function transferWithAuthorization(address from,address to,uint256 value,uint256 validAfter,uint256 validBefore,bytes32 nonce,uint8 v,bytes32 r,bytes32 s) external {
        require(block.timestamp>validAfter&&block.timestamp<validBefore,"outside window"); require(!authorizationState[from][nonce],"used");
        require(ECDSA.recover(digest(from,to,value,validAfter,validBefore,nonce),v,r,s)==from,"bad signer");
        authorizationState[from][nonce]=true; emit AuthorizationUsed(from,nonce); _transfer(from,to,value);
    }
}
