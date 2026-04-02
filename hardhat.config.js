/**
 * Hardhat Configuration Example
 * This shows how you would configure deployment
 * EDUCATIONAL ONLY
 */

require("@nomicfoundation/hardhat-toolbox");

/** @type import('hardhat/config').HardhatUserConfig */
module.exports = {
  solidity: {
    version: "0.8.20",
    settings: {
      optimizer: {
        enabled: true,
        runs: 200
      }
    }
  },
  networks: {
    // Local development network
    hardhat: {
      chainId: 31337
    },
    localhost: {
      url: "http://127.0.0.1:8545"
    },

    // Testnet examples (FREE - no real money)
    sepolia: {
      url: process.env.SEPOLIA_RPC_URL || "https://rpc.sepolia.org",
      accounts: process.env.PRIVATE_KEY ? [process.env.PRIVATE_KEY] : [],
      chainId: 11155111
    },

    // PRODUCTION (REAL MONEY - USE WITH EXTREME CAUTION)
    // Uncomment only if you understand the risks and costs
    /*
    mainnet: {
      url: process.env.MAINNET_RPC_URL || "",
      accounts: process.env.PRIVATE_KEY ? [process.env.PRIVATE_KEY] : [],
      chainId: 1,
      // Gas settings for mainnet deployment
      gasPrice: "auto"
    }
    */
  },

  // Etherscan verification (optional, for verifying contract code)
  etherscan: {
    apiKey: process.env.ETHERSCAN_API_KEY || ""
  }
};
