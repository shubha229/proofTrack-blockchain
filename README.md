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

## Smart Contract
Core logic includes:
- Product registration
- Ownership transfers
- Manufacturer whitelisting
- Role-based access control
- Authenticity verification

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

proofTrack-blockchain/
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
git clone https://github.com/shubha229/proofTrack-blockchain.git
cd proofTrack-blockchain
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

## 🌐 Live Demo

Frontend: [Live Demo](https://proof-track-blockchain.vercel.app/)

Network:
Smart contract tested locally using Hardhat network.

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

<img width="1919" height="950" alt="image" src="https://github.com/user-attachments/assets/ffdc69be-7ca7-4dda-a6d3-4800d7bcc7b4" />

<img width="875" height="904" alt="image" src="https://github.com/user-attachments/assets/5531b889-583c-47d8-b9b7-45119edf1c81" />

<img width="881" height="775" alt="image" src="https://github.com/user-attachments/assets/55e5e0c6-bfb1-401a-a7b8-04a437dd2f6c" />

<img width="745" height="924" alt="image" src="https://github.com/user-attachments/assets/2d506568-9fc0-4c13-b0ee-a65a5cdc8ef1" />

---

## Author
Built as a blockchain mini project exploring decentralized trust and supply-chain innovation.

---
