# 🔗 ProofTrack  
### Blockchain-Based Anti-Counterfeit Product Verification System

ProofTrack is a decentralized supply chain authenticity platform built on Ethereum using Solidity smart contracts, Hardhat, Ethers.js and MetaMask.

It enables:
- Product registration on blockchain  
- Ownership transfer tracking  
- QR-based authenticity verification  
- Manufacturer approval and supply-chain role management  

---

## 🚀 Features

### Product Registration
Approved manufacturers can register products with:
- Product ID
- Name
- Category
- Origin

All records are stored immutably on-chain.

---

## Supply Chain Traceability
Tracks ownership across:

```text
Manufacturer → Distributor → Retailer
```

Each transfer is recorded on blockchain for full provenance.

---

## Product Verification
Consumers can:

- Verify products by Product ID  
- View ownership history  
- Detect counterfeit products  
- Use QR-based validation

---

## Role-Based Access Control
Supported roles:

- Admin  
- Manufacturer  
- Distributor  
- Retailer  

Admin can:
- Approve manufacturers  
- Assign supply-chain roles  
- Manage permissions

---

## 🛠 Tech Stack

**Blockchain**
- Solidity
- Ethereum Sepolia Testnet
- Hardhat

**Frontend**
- HTML
- CSS
- JavaScript
- Ethers.js
- MetaMask

**Tools**
- Hardhat
- Node.js
- QRCode.js

---

## 📂 Project Structure

```bash

ProofTrack/
├── contracts/
│   └── ProofTrack.sol
├── scripts/
│   └── deploy.js
├── frontend/
│   └── index.html
├── .env.example
├── .gitignore
├── hardhat.config.ts
├── package.json
├── package-lock.json
├── tsconfig.json
└── README.md
```


---

## ⚙️ Setup

### Clone repo
```bash
git clone https://github.com/yourusername/prooftrack.git
cd prooftrack
```

### Install dependencies
```bash
npm install
```

---

## Configure Environment
Create `.env`

```bash
RPC_URL=
ADMIN_PRIVATE_KEY=
MANUFACTURER_ADDRESS=
DISTRIBUTOR_ADDRESS=
RETAILER_ADDRESS=
```

---

## Compile Contract
```bash
npx hardhat compile
```

---

## Deploy Contract
```bash
npx hardhat run scripts/deploy.js --network sepolia
```

Update deployed contract address in:

```javascript
frontend/index.html
```

---

## Run Frontend
Open:

```bash
frontend/index.html
```

Or deploy frontend using Vercel.

---

## 🌐 Live Deployment
Hosted on:
- Vercel  
- Ethereum Sepolia Testnet

(Insert live demo link here)

---

## 🔒 Security Features
- Immutable product registration  
- Manufacturer whitelist  
- Role-based transfer validation  
- Tamper-proof ownership chain  
- Decentralized verification

---

## Future Enhancements
- QR Scanner integration  
- IPFS metadata storage  
- Layer-2 scaling  
- IoT product sensors  
- AI counterfeit anomaly detection

---

## Example Use Cases
- Pharmaceutical traceability  
- Luxury goods authentication  
- Electronics verification  
- Food supply chain provenance  
- E-commerce anti-counterfeiting

---

## Demo Workflow
```text
Admin approves manufacturer
↓
Manufacturer registers product
↓
Distributor receives transfer
↓
Retailer receives transfer
↓
Consumer verifies authenticity
```

---

## 📸 Screenshots
Add screenshots here:

- Dashboard  
- Product Verification  
- Supply Chain Tracking  
- Smart Contract Deployment

---

## Author
Built as a blockchain mini project exploring decentralized trust and supply-chain innovation.

---

## License
MIT
