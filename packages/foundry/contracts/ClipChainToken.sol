// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

/**
 * @title ClipChainToken (CCT)
 * @notice ERC20 token for rewarding creators on the ClipChain platform.
 * @dev Minted and managed by the owner (the platform or reward contract).
 */
contract ClipChainToken is ERC20, Ownable {
    uint8 private constant DECIMALS = 18;
    uint256 public constant INITIAL_SUPPLY = 100_000_000 * (10 ** uint256(DECIMALS)); // 100M tokens

    constructor(address initialOwner) ERC20("ClipChain Token", "CCT") Ownable(initialOwner) {
        _mint(initialOwner, INITIAL_SUPPLY);
    }

    /**
     * @notice Mint new tokens for rewards or incentives.
     * @param to Recipient address.
     * @param amount Number of tokens to mint (in wei units).
     */
    function mint(address to, uint256 amount) external onlyOwner {
        _mint(to, amount);
    }

    /**
     * @notice Burn tokens from caller's balance.
     * @param amount Number of tokens to burn.
     */
    function burn(uint256 amount) external {
        _burn(msg.sender, amount);
    }
}

