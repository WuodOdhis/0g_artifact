# 0g-ai-artifact-anchor

Minimal Hardhat project that deploys `AIArtifactAnchor` to an EVM-compatible network (0G testnet) to anchor AI artifact metadata and a 0G Storage hash commitment.

## Purpose

AI artifacts (datasets, model files, checkpoints, inference bundles) are usually too large and expensive to store directly on-chain. This project stores the full artifact off-chain in 0G Storage and anchors only a hash + metadata on the execution layer.

## Why Off-Chain + On-Chain Anchor

- On-chain storage is expensive and limited.
- 0G Storage is designed for large data blobs (AI datasets/models/artifacts).
- A hash commitment on-chain gives tamper-evident provenance:
  - If off-chain content changes, the hash changes.
  - The anchored hash and creator/timestamp provide verifiable history.

## Architecture Flow

1. User uploads AI artifact to 0G Storage.
2. 0G Storage returns a content hash/reference (`storageHash`).
3. User calls `registerArtifact(name, description, storageHash)`.
4. `AIArtifactAnchor` stores metadata + hash + creator + timestamp.
5. Anyone can read anchored records from the contract.

Flow: `User -> 0G Storage -> Hash -> AIArtifactAnchor (execution layer)`

## Contract

- File: `contracts/AIArtifactAnchor.sol`
- Solidity: `^0.8.20`
- Features:
  - `Artifact` struct
  - `artifactCount` counter
  - `mapping(uint256 => Artifact)` storage
  - `ArtifactRegistered` event
  - Input validation (`name` and `storageHash` must be non-empty)
  - Read functions: `getArtifact`, `getArtifactCount`

## Setup

1. Install dependencies:
   ```bash
   npm install
   ```
2. Configure environment:
   ```bash
   cp .env.example .env
   ```
3. Edit `.env`:
   - `RPC_URL`: replace with your 0G testnet RPC endpoint.
   - `PRIVATE_KEY`: deployer wallet private key (0x-prefixed).

## Compile

```bash
npm run compile
```

## Deploy to 0G Testnet

```bash
npm run deploy
```

This runs:

```bash
hardhat run scripts/deploy.js --network zg_testnet
```

## Deployment Details

- Network: 0G Testnet
- Contract Address: `0x3603D76407906cE658D6f7151716D6d636738bc9`
- Transaction: `0x368a9c44a5054223286fd36fbcc47db11c0d3ccc1df8dc3a70e6f71e11671608`

## Call `registerArtifact`

Use Hardhat console on `zg_testnet`:

```bash
npx hardhat console --network zg_testnet
```

Then:

```javascript
const anchor = await ethers.getContractAt("AIArtifactAnchor", "<DEPLOYED_CONTRACT_ADDRESS>");
await anchor.registerArtifact(
  "Model v1",
  "Image classifier checkpoint",
  "0g://bafy..."
);
```

Read back:

```javascript
await anchor.getArtifactCount();
await anchor.getArtifact(1);
```
