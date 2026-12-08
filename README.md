# Web3 Social Platform

> A decentralized social media platform where users own their content and earn tokens for engagement.

## Overview

**Web3 Social Platform** is a Web3 decentralized application built on Ethereum-compatible blockchains. This project leverages smart contracts to provide trustless, transparent, and decentralized functionality.

## Features

- Content ownership via NFTs
- Tokenized engagement
- Censorship resistance
- Profile as NFT

## Architecture

```
web3-social-platform/
├── contracts/           # Solidity smart contracts
│   └── SocialProtocol.sol
├── frontend/            # Web3 frontend (HTML/JS)
│   └── index.html
├── scripts/             # Deployment & interaction scripts
│   └── deploy.js
├── test/                # Smart contract tests
│   └── SocialProtocol.test.js
├── .gitignore
├── hardhat.config.js
├── package.json
└── README.md
```

## Tech Stack

| Layer | Technology |
|-------|-----------|
| Smart Contracts | Solidity ^0.8.20 |
| Development Framework | Hardhat |
| Frontend | HTML5, Ethers.js, Web3.js |
| Testing | Chai, Mocha |
| Network | Ethereum / EVM-compatible |

## Installation

```bash
git clone https://github.com/thrixxy-technologies/web3-social-platform.git
cd web3-social-platform
npm install
npx hardhat compile
npx hardhat test
```

## Smart Contract

The core contract `SocialProtocol` is located in `contracts/SocialProtocol.sol`.

## Deployment

```bash
npx hardhat run scripts/deploy.js --network localhost
npx hardhat run scripts/deploy.js --network goerli
```

## License

MIT License

## Links

- **Organization:** [thrixxy-technologies](https://github.com/thrixxy-technologies)
- **Repository:** [web3-social-platform](https://github.com/thrixxy-technologies/web3-social-platform)

---

Built for the decentralized future.
