import "dotenv/config";
import { ethers } from "ethers";
import fs from "fs";

const sleep = (ms) => new Promise(r => setTimeout(r, ms));

async function main() {
  // Provider
  const provider = new ethers.JsonRpcProvider(
    process.env.RPC_URL || "http://127.0.0.1:8545"
  );

  // Admin deployer wallet from env
  const adminWallet = new ethers.Wallet(
    process.env.ADMIN_PRIVATE_KEY,
    provider
  );

  // Demo supply-chain addresses (PUBLIC demo addresses only)
  const MANUFACTURER = process.env.MANUFACTURER_ADDRESS || "0xYourManufacturerAddress";
  const DISTRIBUTOR  = process.env.DISTRIBUTOR_ADDRESS  || "0xYourDistributorAddress";
  const RETAILER     = process.env.RETAILER_ADDRESS     || "0xYourRetailerAddress";

  // Load contract artifact
  const artifact = JSON.parse(
    fs.readFileSync(
      "./artifacts/contracts/ProofTrack.sol/ProofTrack.json",
      "utf8"
    )
  );

  // Deploy
  console.log("Deploying ProofTrack...");
  const factory = new ethers.ContractFactory(
    artifact.abi,
    artifact.bytecode,
    adminWallet
  );

  const contract = await factory.deploy();
  await contract.waitForDeployment();

  const contractAddress = await contract.getAddress();
  console.log("Contract deployed:", contractAddress);

  await sleep(500);

  const adminContract = new ethers.Contract(
    contractAddress,
    artifact.abi,
    adminWallet
  );

  // Approve Manufacturer
  console.log("Approving manufacturer...");
  const tx1 = await adminContract.approveManufacturer(MANUFACTURER);
  await tx1.wait();

  await sleep(300);

  // Assign Distributor Role (2)
  console.log("Assigning distributor...");
  const tx2 = await adminContract.assignRole(DISTRIBUTOR, 2);
  await tx2.wait();

  await sleep(300);

  // Assign Retailer Role (3)
  console.log("Assigning retailer...");
  const tx3 = await adminContract.assignRole(RETAILER, 3);
  await tx3.wait();

  // Save deployment info
  const deploymentInfo = {
    contractAddress,
    admin: adminWallet.address,
    manufacturer: MANUFACTURER,
    distributor: DISTRIBUTOR,
    retailer: RETAILER,
    deployedAt: new Date().toISOString()
  };

  fs.writeFileSync(
    "./frontend/deployment.json",
    JSON.stringify(deploymentInfo, null, 2)
  );

  console.log("\n=== Deployment Complete ===");
  console.log("Contract:", contractAddress);
  console.log("Manufacturer:", MANUFACTURER);
  console.log("Distributor :", DISTRIBUTOR);
  console.log("Retailer    :", RETAILER);
  console.log("\nUpdate CONTRACT_ADDRESS in frontend/index.html");
}

main().catch((err) => {
  console.error("Deployment failed:", err);
  process.exit(1);
});