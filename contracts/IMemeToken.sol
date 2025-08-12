// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.28;

import {IERC20} from "@openzeppelin/contracts/token/ERC20/IERC20.sol";

interface IMemeToken is IERC20 {
    function mint(address to, uint256 amount) external;
    function initialize(
        string memory name,
        string memory symbol,
        uint256 initialSupply,
        uint256 maxTotalSupply,
        address receiver
    ) external;
    function cap() external view returns (uint256);
}