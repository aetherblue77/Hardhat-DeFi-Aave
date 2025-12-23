// SPDX-License-Identifier: MIT
pragma solidity ^0.6.0;

interface ILendingPoolAddressesProvider {
    /**
     * @dev Mengembalikan alamat LendingPool proxy.
     * @return Alamat dari LendingPool contract
     **/
    function getLendingPool() external view returns (address);
}