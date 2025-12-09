# Midnight Testnet-02 Validator Node

A complete Midnight network validator node setup integrated with Cardano Preview testnet using Docker. This stack runs everything you need to participate in Midnight testnet-02 as a validator.

## 🚀 Quick Start

### Prerequisites

- [Docker Engine](https://docs.docker.com/engine/install/)
- [Docker Compose](https://docs.docker.com/compose/install/)
- [direnv](https://direnv.net/docs/installation.html) (recommended)
- At least 100GB free disk space (for blockchain data)
- 8GB+ RAM recommended

### One-Command Setup

```bash
# Clone this repository
git clone https://github.com/Island-Ghost/Stephanies-Cardano-and-Midnight-preview-nodes.git
cd Stephanies-Cardano-and-Midnight-preview-nodes

# Clone the Midnight node docker setup
git clone https://github.com/midnightntwrk/midnight-node-docker.git

# Navigate to midnight-node-docker and start the full stack
cd midnight-node-docker
direnv allow
docker compose -f ./compose-partner-chains.yml -f ./compose.yml up -d
```

That's it! All services will start and begin syncing.

## 📦 What's Included

This repository sets up a complete Midnight validator infrastructure:

- **Midnight Node** (testnet-02) - The core Midnight blockchain node
- **Cardano Node** (Preview testnet) - Partner chain dependency
- **PostgreSQL** - Database for Cardano DB Sync
- **Cardano DB Sync** - Indexes Cardano blockchain data
- **Cardano Ogmios** - WebSocket API for Cardano queries
- **Proof Server** (optional) - For local proof generation

## 🔌 Services & Ports

| Service | Port(s) | Description |
|---------|---------|-------------|
| **Midnight Node** | 9944 (RPC), 9615 (metrics), 30333 (P2P) | Main Midnight validator node |
| **Cardano Node** | 3001 (P2P), 12798 (metrics) | Cardano Preview testnet node |
| **Cardano Ogmios** | 1337 | WebSocket API for Cardano |
| **PostgreSQL** | 5432 | Database for DB Sync |
| **Proof Server** | 6300 | Local proof generation (optional) |

## 📊 Monitoring Your Node

Check the status of all services:
```bash
cd midnight-node-docker
docker ps
```

View logs for a specific service:
```bash
# Midnight node logs
docker logs -f midnight-node

# Cardano node logs
docker logs -f cardano-node

# All logs
docker compose -f ./compose-partner-chains.yml -f ./compose.yml logs -f
```

Check sync status:
```bash
# Run the check-chain script
./check-chain.sh
```

## 🛠️ Configuration

The configuration is set for **testnet-02** by default in `midnight-node-docker/.envrc`:
- Network: `testnet-02`
- Cardano Network: `preview`
- Node keys are auto-generated on first run

To customize:
1. Edit `midnight-node-docker/.envrc`
2. Run `direnv allow` to reload environment variables
3. Restart services: `docker compose down && docker compose up -d`

## 🔄 Syncing

**Initial sync times:**
- Cardano Preview: ~4-6 hours (depends on hardware)
- Midnight testnet-02: ~1-2 hours (smaller chain)

Both nodes sync in parallel. Your node will be fully operational once both are synced.

## 🛑 Stopping Services

```bash
cd midnight-node-docker
docker compose -f ./compose-partner-chains.yml -f ./compose.yml down
```

To remove all data and start fresh:
```bash
docker compose -f ./compose-partner-chains.yml -f ./compose.yml down -v
```

## 📝 Optional: Proof Server

To run the local proof server (port 6300):
```bash
cd midnight-node-docker
docker compose -f ./compose-partner-chains.yml -f ./compose.yml -f ./proof-server.yml up -d
```

## 🐛 Troubleshooting

**Node keeps restarting?**
- Check logs: `docker logs midnight-node`
- Ensure config files are correct
- Verify you have enough disk space

**Slow sync?**
- This is normal - blockchain syncing takes time
- Check your internet connection
- Ensure sufficient RAM and disk I/O

**Port already in use?**
- Check if services are already running: `docker ps`
- Stop conflicting containers

## 🤝 Contributing

Contributions welcome! This setup is designed to be simple and reliable for anyone wanting to run a Midnight validator node.

## 📄 License

See [LICENSE](LICENSE) file for details.

## 🔗 Resources

- [Midnight Documentation](https://docs.midnight.network/)
- [Midnight Validator Guide](https://docs.midnight.network/validate/run-a-validator)
- [Midnight Node Docker Repo](https://github.com/midnightntwrk/midnight-node-docker)
- [Cardano Node Documentation](https://docs.cardano.org/)
