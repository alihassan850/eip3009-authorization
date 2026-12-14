// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import "../src/Assignment.sol";

contract AssignmentTest is Test {
    function testRelayedTransferAndReplay() public {
        AuthorizationToken t=new AuthorizationToken(); (address alice,uint256 key)=makeAddrAndKey("alice"); address bob=makeAddr("bob"); address relay=makeAddr("relay");
        t.transfer(alice,10 ether); vm.warp(100); bytes32 nonce=keccak256("once");
        (uint8 v,bytes32 r,bytes32 s)=vm.sign(key,t.digest(alice,bob,3 ether,90,200,nonce));
        vm.prank(relay); t.transferWithAuthorization(alice,bob,3 ether,90,200,nonce,v,r,s); assertEq(t.balanceOf(bob),3 ether); assertTrue(t.authorizationState(alice,nonce));
        vm.prank(relay); vm.expectRevert(); t.transferWithAuthorization(alice,bob,3 ether,90,200,nonce,v,r,s);
    }
    function testExpired() public {
        AuthorizationToken t=new AuthorizationToken(); vm.warp(200); vm.expectRevert(); t.transferWithAuthorization(address(this),address(1),1,90,200,bytes32(0),27,bytes32(0),bytes32(0));
    }
}
