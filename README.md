# HeritageLedger

HeritageLedger — blockchain + cloud integration for artifact provenance.

## Overview
- Contracts: written in Solidity and deployed via **Remix IDE** to **Sepolia** (testnet).
- Frontend: React + ethers.js + MetaMask (Sepolia).
- Backend: Node.js (Cloud Run) for secure uploads, hashing (SHA-256), GCS storage, and Sepolia contract calls.
- Cloud: GCP (GCS, Firestore, Secret Manager, Cloud Build, Cloud Run).

## Quickstart
1. Read `docs/architecture.md` and `docs/runbook.md`.
2. Compile & deploy contracts from Remix (Sepolia). Save contract address & ABI in `docs/deployments.md` and `contracts/HeritaLedgerAbi.json`.
3. Fill `.env` from `.env.example` (not committed).
4. Start backend (locally): `cd backend && npm install && npm run dev`
5. Start frontend: `cd frontend && npm install && npm start`

## Contacts
- Project owner: <your name / email>


