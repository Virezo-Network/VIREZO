# VIREZO (VZO)

**Repository status: engineering starter / non-production reference implementation.** This repository is not a production-ready decentralized Layer-1 blockchain. The current node exposes a minimal HTTP status API and the `internal/chain` package contains a deterministic fixed-supply ledger prototype. It does not yet implement P2P networking, distributed consensus, validator rotation, mempool/gossip, persistent state recovery, production transaction RPC, multisig execution, staking, slashing, IBC, or a production block indexer. Do not use it to custody value or launch a public mainnet.

## Network parameters

- Name: VIREZO
- Symbol: VZO
- Chain IDs: `virezo-testnet-1` and proposed `virezo-1`
- Maximum supply: 1,000,000,000 VZO (100,000,000,000,000,000 `uvzo`)
- Precision: 8 decimal places; 1 VZO = 100,000,000 uvzo
- Premine: 200,000,000 VZO (20%)
- Additional minting: forbidden by the ledger supply invariant
- Premine custody: foundation multisig; actual address must be configured in the mainnet genesis before launch

The proposed allocation table is documented in `docs/TOKENOMICS.md`. Allocations are not activated by this code until a real genesis builder and verified addresses are supplied.

## Requirements

- Go 1.23+
- Node.js 20+ and npm (explorer)
- Git

## Build and test

```bash
go test ./...
go vet ./...
./scripts/build.sh
```

## Run the development HTTP node

```bash
./scripts/start-testnet.sh
curl http://127.0.0.1:26657/health
curl http://127.0.0.1:26657/status
```

This is a local API bootstrap only. It does not produce distributed blocks or accept signed transactions through HTTP. `-state` is reserved and is not yet used for durable storage.

## Run explorer UI

```bash
cd explorer
npm install
npm run dev
```

Open `http://localhost:5173`. Set the node URL in the explorer. The starter explorer displays network metadata and offers an account lookup interface; the current bootstrap node does not yet expose live indexed chain data.

## Docker

```bash
docker compose up --build
```

## Mainnet launch gate

Mainnet is intentionally disabled. Do not edit `launch_enabled` to true to bypass the gate. Before a real launch, replace this prototype with a reviewed consensus implementation (recommended: Cosmos SDK + CometBFT), implement and test multisig genesis custody, create a reproducible genesis ceremony, run multiple independent validators, implement state persistence and snapshots, audit the full codebase, test recovery/fork handling, and obtain independent security/legal reviews. See `docs/MAINNET_CHECKLIST.md`.

## Security

Never commit private keys, mnemonics, validator secrets, or treasury signing material. Use hardware-backed or offline multisig signing for treasury operations. Report vulnerabilities privately to the maintainers; see `SECURITY.md`.

## License

Apache-2.0. See `LICENSE`.
