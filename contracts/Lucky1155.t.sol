// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;
import { Lucky1155 } from "./Lucky1155.sol";
import { Test } from "forge-std/Test.sol";

contract Lucky1155Test is Test {
  Lucky1155 lucky1155;
  address owner;
  address user;

  function setUp() public {
    owner = address(this);
    user = makeAddr("user");
    lucky1155 = new Lucky1155(owner);
  }

  function test_setURI() public {
    string memory newUri = "https://example.com/metadata/{id}.json";
    lucky1155.setURI(newUri);
    assertEq(lucky1155.uri(0), newUri);
  }

  function test_owner() public view {
    assertEq(lucky1155.owner(), owner);
  }

  function test_mint() public {
    uint256 tokenId = 1;
    uint256 amount = 1000;

    lucky1155.mint(user, tokenId, amount, "");
    assertEq(lucky1155.balanceOf(user, tokenId), amount);
    assertEq(lucky1155.totalSupply(tokenId), amount);
  }

  function test_mint_onlyOwner() public {
    // 다음 서명자를 user로 변경
    vm.prank(user);
    // 다음 호출이 revert 될 것을 예상
    vm.expectRevert();
    lucky1155.mint(user, 1, 1000, "");
  }

  function test_pause() public {
    lucky1155.pause();
    assertTrue(lucky1155.paused());
  }

  function test_unpause() public {
    lucky1155.pause();
    lucky1155.unpause();
    assertFalse(lucky1155.paused());
  }

  function test_pause_onlyOwner() public {
    vm.prank(user);
    vm.expectRevert();
    lucky1155.pause();
  }

  function test_burn() public {
    uint256 tokenId = 1;
    uint256 amount = 1000;
    uint256 burnAmount = 500;

    lucky1155.mint(user, tokenId, amount, "");

    vm.prank(user);
    lucky1155.burn(user, tokenId, burnAmount);

    assertEq(lucky1155.balanceOf(user, tokenId), amount - burnAmount);
    assertEq(lucky1155.totalSupply(tokenId), amount - burnAmount);
  }
}
