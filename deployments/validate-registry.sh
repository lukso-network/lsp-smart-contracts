#!/usr/bin/env bash
set -euo pipefail

# Validate every entry of `deployments/contracts.json`.
#
# For each entry, checks that:
# 1. the CREATE2 address computed from `salt` and `creationBytecode` (deployed
#    through the Nick Factory) equals the recorded `address`;
# 2. the archived Standard JSON input in `deployments/std-json-inputs/`
#    recompiles to exactly the recorded `creationBytecode` and `bytecode`.
#    A partial match (only the metadata hash differs) is a failure.
# 3. `sourceCommit` is a full commit hash that exists in the repository
#    (requires a clone with full history).
#
# Check 2 is skipped only for the older entries that have no archived Standard
# JSON input (see `ENTRIES_WITHOUT_STD_JSON_INPUT` in `python/contracts.py`).
# Any other entry without one fails the validation.
#
# Exits with a non-zero code if any entry fails. Run by the
# `.github/workflows/validate-deployments-registry.yml` workflow.
#
# Requirements: python3 and Foundry (`cast`, and `forge` to install solc).

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
python3 "$SCRIPT_DIR/python/contracts.py" "validate-registry"
