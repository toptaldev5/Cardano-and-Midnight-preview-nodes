#!/bin/bash
# Quick setup script for Midnight Testnet-02 Validator Node

set -e

echo "🌙 Midnight Testnet-02 Validator Setup"
echo "======================================="
echo ""

# Check for required tools
echo "Checking prerequisites..."

if ! command -v docker &> /dev/null; then
    echo "❌ Docker is not installed. Please install Docker first:"
    echo "   https://docs.docker.com/engine/install/"
    exit 1
fi

if ! command -v docker-compose &> /dev/null && ! docker compose version &> /dev/null; then
    echo "❌ Docker Compose is not installed. Please install Docker Compose first:"
    echo "   https://docs.docker.com/compose/install/"
    exit 1
fi

echo "✅ Docker found"

if ! command -v direnv &> /dev/null; then
    echo "⚠️  direnv is not installed (recommended but optional)"
    echo "   Install: https://direnv.net/docs/installation.html"
    echo ""
fi

# Clone midnight-node-docker if it doesn't exist
if [ ! -d "midnight-node-docker" ]; then
    echo "📦 Cloning midnight-node-docker repository..."
    git clone https://github.com/midnightntwrk/midnight-node-docker.git
    echo "✅ midnight-node-docker cloned"
else
    echo "✅ midnight-node-docker already exists"
fi

# Navigate to midnight-node-docker
cd midnight-node-docker

# Check if direnv is available
if command -v direnv &> /dev/null; then
    echo "🔧 Loading environment with direnv..."
    direnv allow
    eval "$(direnv export bash)"
fi

echo ""
echo "🚀 Starting Midnight validator stack..."
echo "   This includes:"
echo "   - Midnight Node (testnet-02)"
echo "   - Cardano Node (preview)"
echo "   - PostgreSQL + DB Sync"
echo "   - Ogmios WebSocket API"
echo ""

# Start the full stack
docker compose -f ./compose-partner-chains.yml -f ./compose.yml up -d

echo ""
echo "✅ Setup complete!"
echo ""
echo "📊 Monitor your node:"
echo "   docker ps                           # Check status"
echo "   docker logs -f midnight-node        # View Midnight logs"
echo "   docker logs -f cardano-node         # View Cardano logs"
echo "   ./check-chain.sh                    # Check sync status"
echo ""
echo "🛑 To stop:"
echo "   cd midnight-node-docker"
echo "   docker compose -f ./compose-partner-chains.yml -f ./compose.yml down"
echo ""
echo "⏳ Initial sync will take several hours. Your node is now syncing!"
echo ""
