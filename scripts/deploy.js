const { ethers } = require("hardhat");

async function main() {
  console.log("Deploying SocialProtocol...");

  const Factory = await ethers.getContractFactory("SocialProtocol");
  const contract = await Factory.deploy();
  await contract.deployed();

  console.log("SocialProtocol deployed to:", contract.address);
}

main().then(() => process.exit(0)).catch((error) => { console.error(error); process.exit(1); });
