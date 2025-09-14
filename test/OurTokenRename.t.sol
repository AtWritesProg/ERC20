//SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

import {Test} from "forge-std/Test.sol";
import {DeployOurToken} from "../script/DeployOurToken.s.sol";
import {OurToken} from "../src/OurToken.sol";

contract OurTokenTest is Test {
    OurToken public ourToken;
    DeployOurToken public deployer;

    address leo = makeAddr("leo");
    address ron = makeAddr("ron");

    uint256 public constant STARTING_BALANCE = 100 ether;

    function setUp() public {
        deployer = new DeployOurToken();
        ourToken = deployer.run();

        vm.prank(msg.sender);
        ourToken.transfer(leo, STARTING_BALANCE);
    }

    function testBobBalance() public {
        assertEq(ourToken.balanceOf(leo), 100 ether);
    }

    function testTransfer() public {
        vm.prank(leo);
        ourToken.transfer(ron, 10 ether);

        assertEq(ourToken.balanceOf(ron), 10 ether);
        assertEq(ourToken.balanceOf(leo), 90 ether);
    }

    function testAllowances() public {
        uint256 initialAllowance = 1000;

        vm.prank(leo);
        ourToken.approve(ron, initialAllowance);

        uint256 transferAmount = 500;

        vm.prank(ron);
        ourToken.transferFrom(leo, ron, transferAmount);

        assertEq(ourToken.balanceOf(ron), transferAmount);
        assertEq(ourToken.balanceOf(leo), STARTING_BALANCE - transferAmount);
    }
}
