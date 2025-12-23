// SPDX-License-Identifier: MIT
pragma solidity ^0.6.0;

interface ILendingPool {
    /**
     * @dev Fungsi untuk menyetor (Deposit) aset ke dalam protokol.
     * asset: Alamat token yang mau disetor (misal WETH)
     * amount: Jumlahnya (dalam Wei)
     * onBehalfOf: Atas nama siapa? (biasanya alamat kita sendiri)
     * referralCode: Kosongkan saja (isi 0)
     */
    function deposit(
        address asset, 
        uint256 amount, 
        address onBehalfOf, 
        uint16 referralCode
    ) external;

    /**
     * @dev Fungsi untuk meminjam (Borrow) aset.
     * interestRateMode: 1 untuk Bunga Stabil, 2 untuk Bunga Variabel (biasanya pilih 2)
     */
    function borrow(
        address asset,
        uint256 amount,
        uint256 interestRateMode,
        uint16 referralCode,
        address onBehalfOf
    ) external;

    /**
     * @dev Fungsi untuk membayar kembali (Repay) pinjaman.
     */
    function repay(
        address asset,
        uint256 amount,
        uint256 rateMode,
        address onBehalfOf
    ) external returns (uint256);

    /**
     * @dev Fungsi PENTING untuk mengecek kesehatan akun (Health Factor).
     * Supaya kita tau apakah kita boleh meminjam atau sudah mau dilikuidasi.
     */
    function getUserAccountData(address user)
        external
        view
        returns (
            uint256 totalCollateralETH,
            uint256 totalDebtETH,
            uint256 availableBorrowsETH,
            uint256 currentLiquidationThreshold,
            uint256 ltv,
            uint256 healthFactor
        );
}