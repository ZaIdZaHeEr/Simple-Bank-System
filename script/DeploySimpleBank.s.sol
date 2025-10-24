// SODX-License-Identifier: MIT
pragma solidity ^0.8.19;

import {Script} from "forge-std/Script.sol";
import {SimpleBank} from "../src/SimpleBank.sol";

contract DeploySimpleBank is Script {
    function run() public {
        vm.startBroadcast();
        new SimpleBank();
        vm.stopBroadcast();
    }
}
// 0x0165878A594ca255338adfa4d48449f69242Eb8F
