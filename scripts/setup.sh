#!/bin/bash
# HeritageLedger setup script — creates repo structure + essential files
# Run this once after cloning your repo

set -e  # exit on error

echo "Setting up HeritageLedger project structure..."

# ===============================
# 1. Create folders
# ===============================
mkdir -p contracts backend/frontend backend/src frontend docs scripts tests .github/workflows

# ===============================
# 2. .gitignore
# ===============================
cat > .gitignore <<'EOF'
# Node.js dependencies
node_modules/
.env
dist/
build/
coverage/

# IDE / Editor
.vscode/
.idea/

# OS
.DS_Store
Thumbs.db

# Logs
logs/
*.log

# Cloud
sa-key.json
EOF
echo ".gitignore created"

# ===============================
# 3. README.md
# ===============================
cat > README.md <<'EOF'
# HeritageLedger

HeritageLedger is a blockchain + cloud solution for artifact provenance, ownership tracking, and secure storage.

## Components
- **Contracts/** → Solidity smart contracts
- **Backend/** → Node.js/Express service (deployed on Cloud Run)
- **Frontend/** → React/HTML UI (MetaMask + ethers.js)
- **Docs/** → architecture diagrams, runbooks
- **Scripts/** → helper scripts (setup, deploy, etc.)

## Quick start
1. `./scripts/setup.sh` to initialize
2. Develop smart contracts in Remix IDE (Sepolia testnet)
3. Backend runs on GCP Cloud Run
4. Frontend connects via ethers.js + MetaMask
EOF
echo "README.md created"

# ===============================
# 4. package.json (backend)
# ===============================
cat > backend/package.json <<'EOF'
{
  "name": "heritageledger-backend",
  "version": "1.0.0",
  "main": "src/server.js",
  "scripts": {
    "start": "node src/server.js",
    "dev": "nodemon src/server.js",
    "test": "echo \"No backend tests yet\""
  },
  "dependencies": {
    "express": "^4.18.2",
    "ethers": "^6.7.0",
    "@google-cloud/storage": "^7.7.0",
    "@google-cloud/firestore": "^7.9.0",
    "multer": "^1.4.5"
  },
  "devDependencies": {
    "nodemon": "^2.0.22"
  }
}
EOF
echo "backend/package.json created"

# ===============================
# 5. Backend starter (server.js)
# ===============================
mkdir -p backend/src
cat > backend/src/server.js <<'EOF'
import express from "express";

const app = express();
app.use(express.json());

app.get("/", (req, res) => {
  res.send("HeritageLedger backend running ");
});

const PORT = process.env.PORT || 8080;
app.listen(PORT, () => {
  console.log(`Backend listening on port ${PORT}`);
});
EOF
echo "backend/src/server.js created"

# ===============================
# 6. Frontend starter (index.html + app.js)
# ===============================
cat > frontend/index.html <<'EOF'
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8" />
  <title>HeritageLedger</title>
  <script src="https://cdn.jsdelivr.net/npm/ethers/dist/ethers.min.js"></script>
  <script src="app.js"></script>
</head>
<body>
  <h1>HeritageLedger UI</h1>
  <button onclick="connectWallet()">Connect MetaMask</button>
</body>
</html>
EOF

cat > frontend/app.js <<'EOF'
async function connectWallet() {
  if (window.ethereum) {
    await window.ethereum.request({ method: "eth_requestAccounts" });
    const provider = new ethers.providers.Web3Provider(window.ethereum);
    const signer = provider.getSigner();
    alert("Connected: " + await signer.getAddress());
  } else {
    alert("MetaMask not found!");
  }
}
EOF
echo "frontend files created"

# ===============================
# 7. Docs placeholder
# ===============================
cat > docs/architecture.md <<'EOF'
# HeritageLedger Architecture

- Blockchain (Sepolia via Remix + MetaMask)
- Backend (Node.js on Cloud Run)
- Cloud (GCS, Firestore, IAM)
- Frontend (React/HTML with ethers.js)

Flows:
1. Upload artifact → GCS → hash → stored on-chain
2. Verify ownership → blockchain events → Firestore index
EOF
echo "docs/architecture.md created"

# ===============================
# 8. GitHub workflow (optional)
# ===============================
cat > .github/workflows/backend-ci.yml <<'EOF'
name: Backend CI

on:
  push:
    paths:
      - "backend/**"
    branches: [ main ]

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - name: Setup Node.js
        uses: actions/setup-node@v3
        with:
          node-version: 18
      - run: cd backend && npm ci && npm test
EOF
echo ".github/workflows/backend-ci.yml created"

echo "Setup complete! Repo structure is ready."
