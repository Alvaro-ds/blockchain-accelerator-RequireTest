// SPDX-License-Identifier: LGPL-3.0-only

pragma solidity 0.8.24;

error SenderNotAdmin(address);

contract RequireTest {

    address public admin;

    constructor(address admin_){
        admin = admin_;
    }

    // Function + if check: msg.sender sea igual a admin
    function checkAdmin() public view {
        if (msg.sender != admin) revert();
    }

    // Function + require check
    function checkAdminRequire() public view {
        require(msg.sender == admin, "Msg.sender is not admin");
    }

    // Function + if + custom error
    function checkAdminCustomErrors() public view {
        if (msg.sender != admin) revert SenderNotAdmin(msg.sender);
    }
}