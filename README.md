# Hardhat DeFi: Programmatic Aave Interaction 👻

This repository contains scripts to programmatically interact with the **Aave V2 Protocol** using **Hardhat Mainnet Forking**.

It simulates a complete DeFi lending and borrowing cycle in a local environment without spending real gas fees.

## 🚀 Key Features

The `aaveBorrow.js` script executes the following steps automatically:

1.  **Deposit Collateral:** Swaps ETH for WETH and deposits it into the Aave Lending Pool.
2.  **Borrow Asset:** Borrows **DAI** stablecoin against the WETH collateral (includes Loan-to-Value calculations).
3.  **Repay Loan:** Repays the borrowed DAI back to the Aave protocol.

## 🛠️ Tech Stack

* **Hardhat:** Ethereum development environment.
* **Mainnet Forking:** Simulates interaction with live blockchain state locally.
* **Ethers.js:** Library for interacting with smart contracts.
* **Aave Protocol V2:** Decentralized Liquidity Protocol.

## 📦 How to Run Simplified

### 1. Clone & Install
Clone this repository and install the dependencies:

```bash
git clone <YOUR_REPO_URL>
cd <YOUR_PROJECT_FOLDER>
yarn install
```

### 2. Configure Environment Variables
Create a `.env` file in the root directory and add your private key and Alchemy API key:

```bash
MAINNET_RPC_URL=https://eth-mainnet.alchemyapi.io/v2/your-api-key
PRIVATE_KEY=your-wallet-private-key
```

(Notes: The PRIVATE_KEY is used only for signing local transactions during the fork. No real funds are accessed).

### 3. Run the Script
```bash
yarn hardhat run scripts/aaveBorrow.js
```

📝 Technical Notes
Mainnet Forking: This project uses Hardhat's forking feature to mimic the state of the Ethereum Mainnet. This allows interaction with deployed Aave contracts and real-time liquidity/price feeds locally.

Residual Dust: After the Repay function is executed, a tiny amount of debt (wei) may remain. This is due to interest accruing per block/second between the calculation of the debt and the execution of the repayment transaction.

