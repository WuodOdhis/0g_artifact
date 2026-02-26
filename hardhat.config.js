require("dotenv").config();
require("@nomicfoundation/hardhat-ethers");

const { RPC_URL, PRIVATE_KEY } = process.env;

module.exports = {
  solidity: "0.8.20",
  networks: {
    zg_testnet: {
      // Replace RPC_URL in .env with your 0G testnet RPC endpoint.
      url: RPC_URL || "",
      accounts: PRIVATE_KEY ? [PRIVATE_KEY] : []
    }
  }
};
