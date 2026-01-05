// SPDX-License-Identifier: MIT
pragma solidity 0.8.26;

import {SimpleStorage} from "./SimpleStorage.sol";


// is -> bảo rằng hợp đồng AddFiveStorage thừa kế hợp đồng SimpleStorage
contract AddFiveStorage is SimpleStorage {
    // đảm bảo hợp đồng cha với hàm 'store' có gán từ khóa 'virtual' thì hàm 'store' override mới có thể ghi đè được
    function store(uint256 _number) public override {
        number = _number + 5;
    }
}