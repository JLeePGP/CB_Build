#!/bin/bash

# 1. Create an enterprise-grade .gitignore to show security focus
cat << 'EOF' > .gitignore
.env
.env.local
*.log
node_modules/
.DS_Store
dist/
EOF

# 2. Create the Validation & Privacy Guardrails for Claude Code
cat << 'EOF' > VERIFICATION_GUARDRAILS.md
# Verification & Privacy Guardrails

## 1. Zero-Trust Data Extraction
- Never assume external API or scraped data structures are uniform.
- Prioritize deterministic type-checking and structural validation on all inputs.

## 2. Privacy & Compliance Bounds
- Never log, hardcode, or store PII (Personally Identifiable Information).
- Mock all sensitive financial layers; isolate credentials to environment variables.

## 3. Error Recovery
- All ingestion scripts must contain fallback logic for data parsing failures to avoid breaking the core pipeline.
EOF

# 3. Create a clean folder structure
mkdir -p src/ingestion src/components src/utils

echo "🚀 Sandbox environment initialized with strict verification guardrails."