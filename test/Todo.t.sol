// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

import {Test} from "forge-std/Test.sol";
import {Todo} from "../src/Todo.sol";

contract TodoTest is Test {
    Todo public counter;

    function setUp() public {
        todo = new Todo();
        todo.setNumber(0);
    }

    function test_Increment() public {
        todo.increment();
        assertEq(counter.number(), 1);
    }

    function testFuzz_SetNumber(uint256 x) public {
        todo.setNumber(x);
        assertEq(todo.number(), x);
    }
}
