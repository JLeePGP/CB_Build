# Verification & Privacy Guardrails

## 1. Zero-Trust Data Extraction
- Never assume external API or scraped data structures are uniform.
- Prioritize deterministic type-checking and structural validation on all inputs.

## 2. Privacy & Compliance Bounds
- Never log, hardcode, or store PII (Personally Identifiable Information).
- Mock all sensitive financial layers; isolate credentials to environment variables.

## 3. Error Recovery
- All ingestion scripts must contain fallback logic for data parsing failures to avoid breaking the core pipeline.
