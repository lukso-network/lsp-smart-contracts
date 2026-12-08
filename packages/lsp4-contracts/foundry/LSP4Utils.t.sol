// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.24;

import "forge-std/Test.sol";

import {
    Link,
    Attribute,
    Verification,
    Image,
    Asset,
    LSP7Asset,
    LSP8Asset,
    Icons,
    GroupImageField,
    Images,
    Assets,
    LSP4Utils
} from "../contracts/LSP4Utils.sol";
import {_KECCAK256_BYTES} from "@lukso/lsp2-contracts/contracts/LSP2Constants.sol";

/// @dev JSON / base64 cheatcodes supported by forge but missing from the
/// forge-std version pinned in this repository.
interface VmJson {
    function parseJsonString(
        string calldata json,
        string calldata key
    ) external pure returns (string memory);

    function parseJsonKeys(
        string calldata json,
        string calldata key
    ) external pure returns (string[] memory);

    function keyExistsJson(
        string calldata json,
        string calldata key
    ) external view returns (bool);

    function toBase64(
        bytes calldata data
    ) external pure returns (string memory);
}

/// @dev Tests for audit finding SC-27: `LSP4Utils` built JSON and data URIs without escaping.
contract LSP4UtilsTest is Test {
    VmJson internal constant JSON =
        VmJson(address(uint160(uint256(keccak256("hevm cheat code")))));

    bytes32 internal constant _SAMPLE_HASH = keccak256("sample");

    // ------------------------------------------------------------------
    // escapeJSONString
    // ------------------------------------------------------------------

    function test_escapeJSONString_leavesSafeStringsUnchanged() public {
        string memory input = "Hello, LUKSO! https://example.com/?a=1&b=2#x";
        assertEq(LSP4Utils.escapeJSONString(input), input);
        assertEq(LSP4Utils.escapeJSONString(""), "");
    }

    function test_escapeJSONString_escapesQuotesAndBackslashes() public {
        assertEq(LSP4Utils.escapeJSONString('say "hi"'), 'say \\"hi\\"');
        assertEq(LSP4Utils.escapeJSONString("C:\\path"), "C:\\\\path");
        assertEq(LSP4Utils.escapeJSONString('\\"'), '\\\\\\"');
    }

    function test_escapeJSONString_escapesControlCharacters() public {
        assertEq(LSP4Utils.escapeJSONString("\x08"), "\\b");
        assertEq(LSP4Utils.escapeJSONString("\t"), "\\t");
        assertEq(LSP4Utils.escapeJSONString("\n"), "\\n");
        assertEq(LSP4Utils.escapeJSONString("\x0c"), "\\f");
        assertEq(LSP4Utils.escapeJSONString("\r"), "\\r");
        assertEq(LSP4Utils.escapeJSONString("\x00"), "\\u0000");
        assertEq(LSP4Utils.escapeJSONString("\x0b"), "\\u000b");
        assertEq(LSP4Utils.escapeJSONString("\x1f"), "\\u001f");
        assertEq(LSP4Utils.escapeJSONString("a\x01b\nc"), "a\\u0001b\\nc");
    }

    function test_escapeJSONString_doesNotEscapeDelOrUTF8() public {
        // DEL (0x7f) and multi-byte UTF-8 are valid unescaped in JSON strings
        assertEq(LSP4Utils.escapeJSONString("\x7f"), "\x7f");
        assertEq(
            LSP4Utils.escapeJSONString(unicode"Ünïcödé 🆙"),
            unicode"Ünïcödé 🆙"
        );
    }

    /// @dev Any ASCII string (including quotes, backslashes and control characters)
    /// must decode back to itself once escaped and placed in a JSON string.
    function testFuzz_escapeJSONString_roundTripsAnyASCII(
        bytes memory raw
    ) public {
        string memory input = _toASCII(raw);
        string memory json = string.concat(
            '{"v":"',
            LSP4Utils.escapeJSONString(input),
            '"}'
        );
        assertEq(JSON.parseJsonString(json, ".v"), input);
        assertEq(JSON.parseJsonKeys(json, "$").length, 1);
    }

    // ------------------------------------------------------------------
    // JSON injection (finding SC-27, part 1)
    // ------------------------------------------------------------------

    function test_toJSON_Attribute_cannotInjectExtraAttribute() public {
        // before the fix this produced 2 attributes, the 2nd one fully attacker controlled:
        // [{"key":"rarity","value":"common","type":"string"},{"key":"verified","value":"true","type":"boolean"}]
        string
            memory payload = 'string"},{"key":"verified","value":"true","type":"boolean';
        Attribute memory attribute = Attribute("rarity", "common", payload);

        string memory json = string.concat(
            "[",
            LSP4Utils.toJSON(attribute),
            "]"
        );

        assertFalse(JSON.keyExistsJson(json, "$[1]"), "attribute injected");
        assertEq(JSON.parseJsonString(json, "$[0].key"), "rarity");
        assertEq(JSON.parseJsonString(json, "$[0].value"), "common");
        assertEq(JSON.parseJsonString(json, "$[0].type"), payload);
    }

    function test_toJSON_Link_quotesProduceValidJSON() public {
        // before the fix: {"title":"say "hi"","url":"https://x"} -> invalid JSON
        Link memory link = Link('say "hi"', 'https://x"}');
        string memory json = LSP4Utils.toJSON(link);

        assertEq(JSON.parseJsonKeys(json, "$").length, 2);
        assertEq(JSON.parseJsonString(json, ".title"), link.title);
        assertEq(JSON.parseJsonString(json, ".url"), link.url);
    }

    function test_toJSON_Image_cannotOverrideFields() public {
        Image memory image = Image(
            100,
            200,
            'https://evil.com/a.png","verification":{"method":"none","data":"0x00"},"x":"',
            Verification('keccak256(bytes)","injected":"1', _SAMPLE_HASH)
        );
        string memory json = LSP4Utils.toJSON(image);

        assertEq(JSON.parseJsonKeys(json, "$").length, 4);
        assertEq(JSON.parseJsonKeys(json, ".verification").length, 2);
        assertEq(JSON.parseJsonString(json, ".url"), image.url);
        assertEq(
            JSON.parseJsonString(json, ".verification.method"),
            image.verification.method
        );
    }

    function test_toJSON_Asset_cannotOverrideFields() public {
        Asset memory asset = Asset(
            'ipfs://a","fileType":"text/html',
            'image/png"},{"url":"ipfs://evil',
            Verification("keccak256(bytes)", _SAMPLE_HASH)
        );
        string memory json = string.concat("[", LSP4Utils.toJSON(asset), "]");

        assertFalse(JSON.keyExistsJson(json, "$[1]"), "asset injected");
        assertEq(JSON.parseJsonKeys(json, "$[0]").length, 3);
        assertEq(JSON.parseJsonString(json, "$[0].url"), asset.url);
        assertEq(JSON.parseJsonString(json, "$[0].fileType"), asset.fileType);
    }

    function test_toLSP4MetadataJSONContent_cannotInjectTopLevelKeys() public {
        string
            memory name = 'Token","images":[[{"url":"https://evil.com"}]],"x":"';
        string memory description = 'line1\nline2 "quoted" \\ backslash';

        string memory json = _metadataContent(name, description);

        string[] memory rootKeys = JSON.parseJsonKeys(json, "$");
        assertEq(rootKeys.length, 1);
        assertEq(rootKeys[0], "LSP4Metadata");
        assertEq(JSON.parseJsonKeys(json, ".LSP4Metadata").length, 7);
        assertEq(JSON.parseJsonString(json, ".LSP4Metadata.name"), name);
        assertEq(
            JSON.parseJsonString(json, ".LSP4Metadata.description"),
            description
        );
        assertEq(
            JSON.parseJsonString(json, ".LSP4Metadata.images[0][0].url"),
            "https://example.com/image.png"
        );
    }

    function testFuzz_toLSP4MetadataJSONContent_alwaysValidJSON(
        bytes memory rawName,
        bytes memory rawDescription
    ) public {
        string memory name = _toASCII(rawName);
        string memory description = _toASCII(rawDescription);

        string memory json = _metadataContent(name, description);

        assertEq(JSON.parseJsonKeys(json, ".LSP4Metadata").length, 7);
        assertEq(JSON.parseJsonString(json, ".LSP4Metadata.name"), name);
        assertEq(
            JSON.parseJsonString(json, ".LSP4Metadata.description"),
            description
        );
    }

    // ------------------------------------------------------------------
    // data URI encoding (finding SC-27, part 2)
    // ------------------------------------------------------------------

    function test_toLSP4MetadataJSON_isBase64DataURI() public {
        // `#` and `%` are URI delimiters: unencoded in a data URI they truncate / corrupt the payload
        string memory name = "Token #1 100%";
        string memory json = _metadataContent(name, "description");

        string memory dataURI = LSP4Utils.toLSP4MetadataJSON(
            name,
            "description",
            _links(),
            _attributes(),
            _icons(),
            _images(),
            _assets()
        );

        assertEq(
            dataURI,
            string.concat(
                "data:application/json;base64,",
                JSON.toBase64(bytes(json))
            )
        );
        assertEq(LSP4Utils.toJSONDataURI(json), dataURI);
    }

    // ------------------------------------------------------------------
    // VerifiableURI hash (finding SC-27, part 3)
    // ------------------------------------------------------------------

    function test_toLSP4MetadataVerifiableURI_hashesJSONContentOnly() public {
        string memory json = _metadataContent("Token", "description");
        string memory dataURI = LSP4Utils.toJSONDataURI(json);

        bytes memory verifiableURI = LSP4Utils.toLSP4MetadataVerifiableURI(
            "Token",
            "description",
            _links(),
            _attributes(),
            _icons(),
            _images(),
            _assets()
        );

        assertEq(
            verifiableURI,
            bytes.concat(
                bytes2(0),
                _KECCAK256_BYTES,
                bytes2(0x0020),
                keccak256(bytes(json)),
                bytes(dataURI)
            )
        );

        bytes32 storedHash;
        // solhint-disable-next-line no-inline-assembly
        assembly {
            // skip length (32) + 0x0000 (2) + method id (4) + hash length (2)
            storedHash := mload(add(verifiableURI, 40))
        }
        // clients (e.g. erc725.js) verify the hash against the decoded data URI payload
        assertEq(storedHash, keccak256(bytes(json)));
        assertTrue(storedHash != keccak256(bytes(dataURI)));
    }

    function test_toVerifiableURI_contentAndURL() public {
        bytes memory verifiableURI = LSP4Utils.toVerifiableURI(
            '{"a":1}',
            "ipfs://QmHash"
        );
        assertEq(
            verifiableURI,
            bytes.concat(
                bytes2(0),
                _KECCAK256_BYTES,
                bytes2(0x0020),
                keccak256('{"a":1}'),
                bytes("ipfs://QmHash")
            )
        );
    }

    function test_toVerifiableURI_singleArgumentIsBackwardCompatible() public {
        string memory data = "Some random data";
        assertEq(
            LSP4Utils.toVerifiableURI(data),
            bytes.concat(
                bytes2(0),
                _KECCAK256_BYTES,
                bytes2(0x0020),
                keccak256(bytes(data)),
                bytes(data)
            )
        );
    }

    // ------------------------------------------------------------------
    // helpers
    // ------------------------------------------------------------------

    /// @dev Map arbitrary bytes into the ASCII range (0x00 - 0x7f) so the result is valid UTF-8,
    /// while still covering quotes, backslashes and every control character.
    function _toASCII(bytes memory raw) internal pure returns (string memory) {
        for (uint256 i; i < raw.length; ++i) {
            raw[i] = bytes1(uint8(raw[i]) & 0x7f);
        }
        return string(raw);
    }

    function _metadataContent(
        string memory name,
        string memory description
    ) internal pure returns (string memory) {
        return
            LSP4Utils.toLSP4MetadataJSONContent(
                name,
                description,
                _links(),
                _attributes(),
                _icons(),
                _images(),
                _assets()
            );
    }

    function _links() internal pure returns (Link[] memory links) {
        links = new Link[](1);
        links[0] = Link("Website", "https://example.com");
    }

    function _attributes()
        internal
        pure
        returns (Attribute[] memory attributes)
    {
        attributes = new Attribute[](1);
        attributes[0] = Attribute("rarity", "common", "string");
    }

    function _icons() internal pure returns (Icons memory) {
        return Icons(new Image[](0), new LSP7Asset[](0), new LSP8Asset[](0));
    }

    function _images() internal pure returns (Images memory) {
        Image[] memory imageList = new Image[](1);
        imageList[0] = Image(
            256,
            256,
            "https://example.com/image.png",
            Verification("keccak256(bytes)", _SAMPLE_HASH)
        );
        GroupImageField[] memory fields = new GroupImageField[](1);
        fields[0] = GroupImageField(
            imageList,
            new LSP7Asset[](0),
            new LSP8Asset[](0)
        );
        return Images(fields);
    }

    function _assets() internal pure returns (Assets memory) {
        return Assets(new Asset[](0), new LSP7Asset[](0), new LSP8Asset[](0));
    }
}
