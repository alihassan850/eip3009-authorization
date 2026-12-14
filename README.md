# EIP-3009 Transfer With Authorization

Assignment 13 | Solidity 0.8.24 | Foundry

## Objective
Use a signed validity window and nonce to authorize a gas-sponsored one-time transfer.

## Project layout
- `src/Assignment.sol` — implementation
- `test/Assignment.t.sol` — local Foundry tests
- `script/Deploy.s.sol` — deployment entry point
- `setup.sh` — pinned library installation
- `.github/workflows/ci.yml` — build/test workflow

## Getting started
Install Foundry from https://getfoundry.sh/introduction/installation/ and Git. From this repository:

```bash
bash setup.sh
forge build
forge test -vvv
```

## Deploy
Start `anvil` in a separate terminal. Import a dedicated test-only signer with `cast wallet import test-deployer --interactive` (never commit keys). Set any variables documented below; use `cp .env.example .env`, edit, then `set -a; source .env; set +a`.

```bash
forge script script/Deploy.s.sol:Deploy --rpc-url http://127.0.0.1:8545 --account test-deployer --sender YOUR_SIGNER_ADDRESS --broadcast
```

Replace the RPC URL with a configured testnet URL for live testing. Fund the signer with test ETH. Do not use mainnet or real funds.

## Demonstration and design notes
Implements the assignment’s transferWithAuthorization flow, not the complete EIP-3009 surface (receiveWithAuthorization and cancelAuthorization are omitted). Nonces are per authorizer, time boundaries are exclusive, and any relayer may submit the signed authorization. Relayer pays native gas; transfer debits the signer. https://eips.ethereum.org/EIPS/eip-3009

## Verification status
Educational starter project. Source and tests supplied; not independently compiled or executed in the generation environment. Run the commands above and record actual output before claiming passing tests or deployed addresses. Not audited or production-ready.
