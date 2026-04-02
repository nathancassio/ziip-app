/**
 * Example Deployment Script for SolarPetrol Token
 *
 * EDUCATIONAL ONLY - This demonstrates how deployment would work
 * DO NOT use this with real funds without proper security audits
 */

// This would be used with Hardhat or similar framework

async function main() {
  console.log("Starting SolarPetrol Token deployment...");

  // Get the contract factory
  const SolarPetrolToken = await ethers.getContractFactory("SolarPetrolToken");

  // Get the deployer's address
  const [deployer] = await ethers.getSigners();
  console.log("Deploying with account:", deployer.address);

  const balance = await ethers.provider.getBalance(deployer.address);
  console.log("Account balance:", ethers.formatEther(balance), "ETH");

  // Deploy the contract
  // Parameter is the initial owner address who will receive all 100 million tokens
  console.log("Deploying SolarPetrolToken contract...");
  const token = await SolarPetrolToken.deploy(deployer.address);

  await token.waitForDeployment();
  const tokenAddress = await token.getAddress();

  console.log("✓ SolarPetrolToken deployed to:", tokenAddress);
  console.log("✓ Total Supply:", await token.totalSupply(), "wei");
  console.log("✓ Decimals:", await token.decimals());
  console.log("✓ Symbol:", await token.symbol());
  console.log("✓ Name:", await token.name());
  console.log("✓ Owner balance:", await token.balanceOf(deployer.address), "wei");

  // Display in human-readable format
  const totalSupply = await token.totalSupply();
  const humanReadable = ethers.formatEther(totalSupply);
  console.log("✓ Total Supply (human-readable):", humanReadable, "SPT");

  console.log("\n=== IMPORTANT NOTES ===");
  console.log("1. This is deployed to a TEST network only");
  console.log("2. Tokens have NO real monetary value");
  console.log("3. To create real value, you need:");
  console.log("   - List on exchanges (costs $50k-$1M+)");
  console.log("   - Provide liquidity (needs real capital)");
  console.log("   - Build real demand and use cases");
  console.log("   - Legal compliance and audits");
  console.log("4. Market cap is NOT created by the contract");
  console.log("5. Price is determined by buyers and sellers");

  return {
    tokenAddress,
    deployer: deployer.address,
    totalSupply: humanReadable
  };
}

// For Hardhat
if (require.main === module) {
  main()
    .then(() => process.exit(0))
    .catch((error) => {
      console.error(error);
      process.exit(1);
    });
}

module.exports = { main };
