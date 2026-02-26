const hre = require("hardhat");

async function main() {
  const { RPC_URL, PRIVATE_KEY } = process.env;

  if (!RPC_URL) {
    throw new Error("RPC_URL is not set. Add your 0G testnet RPC URL to .env");
  }

  if (!PRIVATE_KEY) {
    throw new Error("PRIVATE_KEY is not set. Add your deployer private key to .env");
  }

  const artifactAnchor = await hre.ethers.deployContract("AIArtifactAnchor");
  await artifactAnchor.waitForDeployment();

  const address = await artifactAnchor.getAddress();
  console.log(`AIArtifactAnchor deployed to: ${address}`);
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
