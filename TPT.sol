// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";

/**
 * @title TPT Token
 * @notice ERC20 token with fixed supply of 500 million tokens
 * @dev All tokens are minted to treasury at deployment. No mint/burn capability.
 */
contract TPT is ERC20 {
    constructor(address treasury) ERC20("TPT", "TPT") {
        require(treasury != address(0), "TPT: treasury is zero address");
        _mint(treasury, 500_000_000 * 10 ** 18);
    }
}
