#!/usr/bin/env python3
"""CREATE2 address computation for contracts deployed through the Nick Factory.

Keccak-256 is computed with Foundry's `cast`, which is already required by the
deployment toolchain (see `solc.py`), so no extra Python dependency is needed.
"""

import shutil
import subprocess
import sys

# Nick Factory (deterministic deployment proxy) used for every registry entry.
# https://github.com/Arachnid/deterministic-deployment-proxy
NICK_FACTORY_ADDRESS = "0x4e59b44847b379578588920cA78FbF26c0B4956C"


def keccak256(data_hex):
    """Return the Keccak-256 hash (lowercase hex, no `0x`) of hex-encoded bytes.

    The data is passed on stdin, as creation bytecodes can be larger than the
    maximum size of a single command line argument.
    """
    cast = shutil.which("cast")
    if cast is None:
        sys.exit("❌ `cast` not found. Install Foundry: https://getfoundry.sh")

    result = subprocess.run(
        [cast, "keccak"],
        input="0x" + data_hex.removeprefix("0x"),
        capture_output=True,
        text=True,
        check=False,
    )
    if result.returncode != 0:
        sys.exit(f"❌ `cast keccak` failed:\n{(result.stderr or result.stdout).strip()[:500]}")

    return result.stdout.strip().removeprefix("0x").lower()


def compute_create2_address(salt, creation_bytecode, deployer=NICK_FACTORY_ADDRESS):
    """Return the CREATE2 address (lowercase hex, with `0x`).

    address = keccak256(0xff ++ deployer ++ salt ++ keccak256(creationBytecode))[12:]
    """
    deployer_hex = deployer.removeprefix("0x").lower()
    salt_hex = salt.removeprefix("0x").lower()

    if len(deployer_hex) != 40:
        sys.exit(f"❌ Invalid deployer address: {deployer}")
    if len(salt_hex) != 64:
        sys.exit(f"❌ Invalid salt (must be 32 bytes): {salt}")

    init_code_hash = keccak256(creation_bytecode)
    digest = keccak256("ff" + deployer_hex + salt_hex + init_code_hash)
    return "0x" + digest[-40:]
