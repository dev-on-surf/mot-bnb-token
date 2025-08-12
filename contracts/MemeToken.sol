// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.28;

import {ERC20Upgradeable} from "@openzeppelin-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol";
import {OwnableUpgradeable} from "@openzeppelin-upgradeable/contracts/access/OwnableUpgradeable.sol";
import {ERC20CappedUpgradeable} from
    "@openzeppelin-upgradeable/contracts/token/ERC20/extensions/ERC20CappedUpgradeable.sol";
import {Initializable} from "@openzeppelin-upgradeable/contracts/proxy/utils/Initializable.sol";
import {IMemeToken} from "../interfaces/IMemeToken.sol";

contract MemeToken is Initializable, ERC20CappedUpgradeable, OwnableUpgradeable, IMemeToken {
    /// @custom:oz-upgrades-unsafe-allow constructor
    constructor() {
        _disableInitializers();
    }

    function initialize(
        string memory name,
        string memory symbol,
        uint256 initialSupply,
        uint256 maxTotalSupply,
        address receiver
    ) public initializer {
        __ERC20_init(name, symbol);
        __ERC20Capped_init(maxTotalSupply);
        __Ownable_init(msg.sender);

        if (initialSupply > 0) {
            _mint(receiver, initialSupply);
        }
    }

    function mint(address to, uint256 amount) public onlyOwner {
        _mint(to, amount);
    }

    function cap() public view override(ERC20CappedUpgradeable, IMemeToken) returns (uint256) {
        return super.cap();
    }
}