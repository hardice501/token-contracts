// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;
import { Lucky721 } from "./Lucky721.sol";
import { Test } from "forge-std/Test.sol";

contract Lucky721Test is Test {
  Lucky721 lucky721;
  address owner;
  address user;

  function setUp() public {
    owner = address(this);
    user = makeAddr("user");
    lucky721 = new Lucky721(owner);
  }

  function test_name() public view {
    assertEq(lucky721.name(), "Lucky721");
  }

  function test_symbol() public view {
    assertEq(lucky721.symbol(), "MTK");
  }

  function test_owner() public view {
    assertEq(lucky721.owner(), owner);
  }

  function test_mint() public {
    string memory tokenUri = "https://example.com/1";
    uint256 tokenId = lucky721.safeMint(user, tokenUri);
    assertEq(lucky721.ownerOf(tokenId), user);
    assertEq(lucky721.tokenURI(tokenId), tokenUri);
  }

  function test_mint_onlyOwner() public {
    // 다음 서명자를 user로 변경
    vm.prank(user);
    // 다음 호출이 revert 될 것을 예상
    vm.expectRevert();
    lucky721.safeMint(user, "https://example.com/1");
  }

  function test_pause() public {
    lucky721.pause();
    assertTrue(lucky721.paused());
  }

  function test_unpause() public {
    lucky721.pause();
    lucky721.unpause();
    assertFalse(lucky721.paused());
  }

  function test_pause_onlyOwner() public {
    vm.prank(user);
    vm.expectRevert();
    lucky721.pause();
  }

  function test_burn() public {
    uint256 tokenId = lucky721.safeMint(user, "https://example.com/0");

    vm.prank(user);
    lucky721.burn(tokenId);

    vm.expectRevert();
    lucky721.ownerOf(tokenId);
  }
}
