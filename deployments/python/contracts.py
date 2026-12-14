from pathlib import Path
import json
import re
import subprocess
import sys
import argparse

from create2 import compute_create2_address
from solc import (
    compile_contract,
    compile_creation_bytecode,
    strip_cbor_metadata
)

DEPLOYMENTS_DIR = Path(__file__).resolve().parent.parent
REPO_ROOT = DEPLOYMENTS_DIR.parent
CONTRACTS_JSON_FILE = DEPLOYMENTS_DIR / "contracts.json"

VERIFICATION_FIELDS = ("standardJsonInputFilePath", "compilerVersion", "contractId")

# Older registry entries deployed before Standard JSON inputs were archived in
# `deployments/std-json-inputs/`. They cannot be recompiled from the repository
# yet, so `validate-registry` only checks their CREATE2 address.
# Every other entry MUST have an archived Standard JSON input.
# Remove an entry from this list once its Standard JSON input is archived.
ENTRIES_WITHOUT_STD_JSON_INPUT = frozenset({
    "UniversalProfileInit-v0.12.1",
    "LSP6KeyManagerInit-v0.12.1",
    "LSP1UniversalReceiverDelegateUP-v0.12.1",
    "LSP7MintableInit-v0.14.0",
    "LSP7MintableInit-v0.17.3",
    "LSP8MintableInit-v0.14.0",
    "LSP8MintableInit-v0.17.3",
})

class ContractRegistry:
    def __init__(self):
        self.contracts = json.loads(CONTRACTS_JSON_FILE.read_text())

    @staticmethod
    def list_all_contract_options():
        # Since this is a static method, reads the JSON itself via the module-level 
        # CONTRACTS_JSON_FILE constant rather than self.contracts
        contracts_json = json.loads(CONTRACTS_JSON_FILE.read_text())
        all_contract_option_names = [
            ContractRegistry._contract_option_name(name, entry)
            for name, entry in ContractRegistry._get_flat_entry_list(contracts_json)
            if entry.get("standardJsonInputFilePath") is not None
        ]
        return sorted(all_contract_option_names)

    def get_contract_address(self, contract_option_name):
        _, entry = self._find_entry_from_contract_option_name(contract_option_name)

        address = entry.get("address")
        if not address:
            sys.exit(f"❌ No address set for contract option name: {contract_option_name}")

        return address

    def get_contract_verification_data(self, address):
        """Load the contract verification data for a given address.

        Args:
            address: The deployed contract address

        Returns:
            A object containing the contract verification data with the following structure
            e.g: '{ "stdJsonInput": { ... }, "compilerVersion": "v0.8.17+commit.8df45f5f, "contractId": "contracts/UniversalProfileInit.sol:UniversalProfileInit" }'
        """
        name, entry = self._find_entry_from_address(address)
        if entry is None:
            sys.exit(f"❌ Unknown contract address: {address}")

        self._validate_verification_metadata(entry, name)

        # Resolve the repo-root-relative path to an absolute one so the lookup
        # (and the shell `curl ...@<path>` submissions that consume it) work
        # regardless of the current working directory.
        stdJsonInputFilePath = self._resolve_std_json_input_path(entry)

        # close the file after loading the content
        with open(stdJsonInputFilePath) as file:
            # save as JSON string
            stdJsonInput = json.load(file)

        compilerVersion = entry["compilerVersion"]
        contractIdentifier = entry["contractId"]

        return {
            "stdJsonInput": stdJsonInput,
            "stdJsonInputFilePath": str(stdJsonInputFilePath), # for blockscout
            "compilerVersion": compilerVersion,
            "contractName": name,
            "contractIdentifier": contractIdentifier
        }

    def validate_contract_verification_metadata(self, contract_option_name):
        name, entry = self._find_entry_from_contract_option_name(contract_option_name)

        self._validate_verification_metadata(entry, contract_option_name)

        std_json_input_file = self._resolve_std_json_input_path(entry)
        solc_version = entry["compilerSettings"]["solcVersion"]
        
        expected_bytecode = entry["creationBytecode"].removeprefix("0x")
        compiled_bytecode = compile_creation_bytecode(solc_version, std_json_input_file, name)
        
        print(f"🔍 Verifying creationBytecode for {contract_option_name}")
        print(f"- solc  : {solc_version}")
        print(f"- Input : {std_json_input_file}")
        
        if compiled_bytecode == expected_bytecode:
            print("Result : ✅ EXACT MATCH"); sys.exit(0)
        if strip_cbor_metadata(compiled_bytecode) == strip_cbor_metadata(expected_bytecode):
            # The executable code is identical, but the metadata hash is part of the
            # creation bytecode, and therefore of the CREATE2 address. The archived
            # input does not prove which sources produced the recorded bytecode.
            print("Result : ❌ PARTIAL MATCH (metadata hash differs)")
            print("         The Standard JSON input does not reproduce the recorded creationBytecode exactly.")
            sys.exit(1)
        
        print(f"Result : ❌ MISMATCH (compiled={len(compiled_bytecode)} bytes, expected={len(expected_bytecode)} bytes)")
        sys.exit(1)

    def validate_registry(self):
        """Validate every entry of contracts.json. Return the number of failed entries.

        For each entry, check that:
        1. the CREATE2 address computed from `salt` and `creationBytecode` equals `address`;
        2. the archived Standard JSON input recompiles to exactly `creationBytecode`
           and `bytecode` (no partial match accepted);
        3. `sourceCommit` is a full commit hash that exists in the repository.

        Check 2 is skipped only for the entries listed in ENTRIES_WITHOUT_STD_JSON_INPUT.
        """
        failures = []
        entries = list(self._get_flat_entry_list(self.contracts))

        for name, entry in entries:
            option_name = self._contract_option_name(name, entry)
            print(f"🔍 {option_name}")
            errors = []

            # 1. CREATE2 address
            missing = [field for field in ("address", "salt", "creationBytecode", "bytecode") if not entry.get(field)]
            if missing:
                errors.append(f"missing fields: {', '.join(missing)}")
            else:
                computed_address = compute_create2_address(entry["salt"], entry["creationBytecode"])
                if computed_address == entry["address"].lower():
                    print(f"   ✅ CREATE2 address     : {entry['address']}")
                else:
                    errors.append(
                        f"CREATE2 address mismatch: recorded {entry['address']}, computed {computed_address}"
                    )

            # 2. Recompile the archived Standard JSON input
            has_std_json_input = entry.get("standardJsonInputFilePath") is not None
            if not has_std_json_input and option_name in ENTRIES_WITHOUT_STD_JSON_INPUT:
                print("   ⏭️  Recompilation       : skipped (no archived Standard JSON input)")
            elif not has_std_json_input:
                errors.append(
                    "no archived Standard JSON input (`standardJsonInputFilePath`). "
                    "Every new registry entry must have one."
                )
            elif missing:
                pass
            else:
                errors.extend(self._validate_recompilation(entry))

            # 3. Source commit
            errors.extend(self._validate_source_commit(entry))

            if errors:
                failures.append(option_name)
                for error in errors:
                    print(f"   ❌ {error}")

        print()
        print(f"Checked {len(entries)} entries: {len(entries) - len(failures)} passed, {len(failures)} failed.")
        for option_name in failures:
            print(f"   ❌ {option_name}")

        return len(failures)

    # Private methods
    # ------------------

    @staticmethod
    def _contract_option_name(name, entry):
        return f"{name}-v{version}" if (version := entry.get("version")) else name

    @staticmethod
    def _validate_source_commit(entry):
        """Check that `sourceCommit` names a commit of the repository. Return a list of errors."""
        source_commit = entry.get("sourceCommit")
        if not source_commit:
            return ["missing field: sourceCommit"]
        if not re.fullmatch(r"[0-9a-f]{40}", source_commit):
            return [f"sourceCommit must be a full 40 characters lowercase commit hash: {source_commit}"]

        result = subprocess.run(
            ["git", "-C", str(REPO_ROOT), "cat-file", "-e", f"{source_commit}^{{commit}}"],
            capture_output=True,
            check=False,
        )
        if result.returncode != 0:
            return [
                f"sourceCommit {source_commit} not found in the repository "
                "(it must be pushed, and the clone must not be shallow)"
            ]

        print(f"   ✅ sourceCommit        : {source_commit}")
        return []

    @classmethod
    def _validate_recompilation(cls, entry):
        """Recompile the archived Standard JSON input of an entry. Return a list of errors."""
        missing = [
            field for field in VERIFICATION_FIELDS + ("compilerSettings",) if entry.get(field) is None
        ]
        if missing:
            return [f"missing verification fields: {', '.join(missing)}"]

        std_json_input_file = cls._resolve_std_json_input_path(entry)
        if not std_json_input_file.is_file():
            return [f"Standard JSON input file not found: {entry['standardJsonInputFilePath']}"]

        solc_version = entry["compilerSettings"]["solcVersion"]
        if not entry["compilerVersion"].startswith(f"v{solc_version}+"):
            return [
                f"compiler version mismatch: compilerSettings.solcVersion is {solc_version}, "
                f"compilerVersion is {entry['compilerVersion']}"
            ]

        creation_bytecode, runtime_bytecode = compile_contract(
            solc_version, std_json_input_file, entry["contractId"]
        )

        errors = []
        for label, field, compiled in (
            ("creationBytecode", "creationBytecode", creation_bytecode),
            ("bytecode (runtime)", "bytecode", runtime_bytecode),
        ):
            expected = entry[field].removeprefix("0x").lower()
            if compiled == expected:
                print(f"   ✅ {label:<20}: exact match (solc {solc_version})")
            elif strip_cbor_metadata(compiled) == strip_cbor_metadata(expected):
                errors.append(f"{label}: partial match only (metadata hash differs)")
            else:
                errors.append(
                    f"{label}: mismatch (compiled {len(compiled) // 2} bytes, recorded {len(expected) // 2} bytes)"
                )
        return errors

    @staticmethod
    def _resolve_std_json_input_path(entry):
        """Resolve the repo-root-relative `standardJsonInputFilePath` to an absolute path.

        Paths in contracts.json are stored relative to the repository root
        (e.g. `deployments/std-json-inputs/...`), so they must be resolved against
        REPO_ROOT to work from any current working directory.
        """
        return REPO_ROOT / entry["standardJsonInputFilePath"]

    @staticmethod
    def _validate_verification_metadata(entry, contract_name):
        missing = [field for field in VERIFICATION_FIELDS if entry.get(field) is None]
        if missing:
            sys.exit(
                f"❌ No verification metadata for {contract_name}. "
                f"Missing fields in contracts.json: {', '.join(missing)}"
            )

        if not ContractRegistry._resolve_std_json_input_path(entry).is_file():
            sys.exit(f"❌ Standard JSON input file not found: {entry['standardJsonInputFilePath']}")

    @staticmethod
    def _get_flat_entry_list(contracts_with_versions):
        """Some contracts include multiple versions. This method returns a single array
        of all contracts, so that we can iterate through them easily
        """

        for name, entry in contracts_with_versions.items():
            if "versions" in entry:
                yield from ((name, version_entry) for version_entry in entry["versions"])
            else:
                yield name, entry
    
    @staticmethod
    def _parse_contract_option_name(contract_option_name):
        if "-v" in contract_option_name:
            name, version = contract_option_name.split("-v", 1)
            return name, version
        return contract_option_name, None

    def _find_entry_from_address(self, address):
        target = address.lower()
        for name, entry in self._get_flat_entry_list(self.contracts):
            entry_address = entry.get("address")
            if entry_address and entry_address.lower() == target:
                return name, entry
        return None, None

    def _find_entry_from_contract_option_name(self, contract_option_name):
        target_name, target_version = self._parse_contract_option_name(contract_option_name)
        all_contracts = self._get_flat_entry_list(self.contracts)
        for name, entry in all_contracts:
            if name == target_name and entry.get("version") == target_version:
                return name, entry
        sys.exit(f"❌ Contract option name not found: {contract_option_name}")

def main():
    contract_option_help = (
        "Contract name options available:\n"
        + "\n".join(ContractRegistry.list_all_contract_options())
    )

    parser = argparse.ArgumentParser(
        description="Get verification metadata for a contract + validate if this metadata is valid (reproduce the expected creation bytecode)."
    )
    sub_parser = parser.add_subparsers(dest="command", required=True)

    parser_get_metadata = sub_parser.add_parser("get-verification-metadata")
    parser_get_metadata.add_argument("--address", required=True, help="Deployed contract address")

    parser_get_address = sub_parser.add_parser("get-address")
    parser_get_address.add_argument("--contract", required=True, help=contract_option_help)

    parser_validate = sub_parser.add_parser("validate-verification-metadata")
    parser_validate.add_argument("--contract", required=True, help=contract_option_help)

    sub_parser.add_parser(
        "validate-registry",
        help="Validate the CREATE2 address and the exact recompilation of every entry in contracts.json",
    )

    args = parser.parse_args()
    contract_registry = ContractRegistry()

    if args.command == "get-verification-metadata":
        contract_verification_data = contract_registry.get_contract_verification_data(args.address)
        print(json.dumps(contract_verification_data))
    elif args.command == "validate-verification-metadata":
        contract_registry.validate_contract_verification_metadata(args.contract)
    elif args.command == "validate-registry":
        sys.exit(1 if contract_registry.validate_registry() else 0)
    elif args.command == "get-address":
        contract_address = contract_registry.get_contract_address(args.contract)
        print(contract_address)

if __name__ == "__main__":
    main()
