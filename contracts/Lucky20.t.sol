// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;
import { Lucky20 } from "./Lucky20.sol";
import { Test } from "forge-std/Test.sol";

contract Lucky20Test is Test {
  Lucky20 lucky20;
  address owner;
  address user;

  function setUp() public {
    owner = address(this);
    user = makeAddr("user");
    lucky20 = new Lucky20(owner);
  }

  function test_name() public view {
    assertEq(lucky20.name(), "Lucky20");
  }

  function test_symbol() public view {
    assertEq(lucky20.symbol(), "MTK");
  }

  function test_owner() public view {
    assertEq(lucky20.owner(), owner);
  }

  function test_mint() public {
    uint256 amount = 1000 * 10**18;
    lucky20.mint(user, amount);
    assertEq(lucky20.balanceOf(user), amount);
  }

  function test_mint_onlyOwner() public {
    // 다음 서명자를 user로 변경
    vm.prank(user);
    // 다음 호출이 revert 될 것을 예상
    vm.expectRevert();
    lucky20.mint(user, 1000 * 10**18);
  }

  function test_pause() public {
    lucky20.pause();
    assertTrue(lucky20.paused());
  }

  function test_unpause() public {
    lucky20.pause();
    lucky20.unpause();
    assertFalse(lucky20.paused());
  }

  function test_pause_onlyOwner() public {
    vm.prank(user);
    vm.expectRevert();
    lucky20.pause();
  }

  function test_burn() public {
    uint256 amount = 1000 * 10**18;
    lucky20.mint(user, amount);

    vm.prank(user);
    lucky20.burn(amount / 2);
    assertEq(lucky20.balanceOf(user), amount / 2);
  }
}
