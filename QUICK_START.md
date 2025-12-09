# ⚡ Quick Start Guide

## One-Line Install

```bash
git clone https://github.com/Island-Ghost/Stephanies-Cardano-and-Midnight-preview-nodes.git && cd Stephanies-Cardano-and-Midnight-preview-nodes && ./setup.sh
```

## Manual Setup (3 commands)

```bash
# 1. Clone midnight-node-docker
git clone https://github.com/midnightntwrk/midnight-node-docker.git

# 2. Navigate and allow environment
cd midnight-node-docker && direnv allow

# 3. Start all services
docker compose -f ./compose-partner-chains.yml -f ./compose.yml up -d
```

## Common Commands

```bash
# Check status
docker ps

# View logs
docker logs -f midnight-node        # Midnight node
docker logs -f cardano-node         # Cardano node

# Check sync progress
cd midnight-node-docker && ./check-chain.sh

# Stop everything
cd midnight-node-docker
docker compose -f ./compose-partner-chains.yml -f ./compose.yml down

# Stop and remove all data (fresh start)
docker compose -f ./compose-partner-chains.yml -f ./compose.yml down -v
```

## Ports Reference

| Port | Service |
|------|---------|
| 9944 | Midnight RPC |
| 9615 | Midnight Metrics |
| 30333 | Midnight P2P |
| 3001 | Cardano P2P |
| 12798 | Cardano Metrics |
| 1337 | Ogmios WebSocket |
| 5432 | PostgreSQL |
| 6300 | Proof Server (optional) |

## What's Running?

✅ **Midnight Node** - Your validator node on testnet-02  
✅ **Cardano Node** - Preview testnet (partner chain)  
✅ **PostgreSQL** - Database for blockchain indexing  
✅ **Cardano DB Sync** - Indexes Cardano data  
✅ **Ogmios** - WebSocket API for Cardano queries  

## Sync Times

- **Midnight**: 1-2 hours (smaller chain)
- **Cardano Preview**: 4-6 hours (larger chain)

Both sync in parallel automatically.

## Need Help?

See the full [README.md](README.md) for detailed documentation.
