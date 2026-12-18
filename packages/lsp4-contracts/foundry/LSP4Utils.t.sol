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
import {
    _LSP4_CREATORS_ARRAY_KEY,
    _LSP4_CREATORS_MAP_KEY_PREFIX
} from "../contracts/LSP4Constants.sol";
import {LSP4CreatorsAndInterfaceIdsLengthMismatch} from "../contracts/LSP4Errors.sol";

// Solidity 0.8.13 file-level binding. `global` is not available: it only applies
// to a user-defined value type, in the file that defines that type.
using {LSP4Utils.generateLSP4CreatorsElementKey} for uint128;
using {LSP4Utils.generateLSP4CreatorsMapKey} for address;
using {LSP4Utils.generateLSP4CreatorsMapValue} for bytes4;
using {LSP4Utils.generateLSP4CreatorsArrayAndMap} for address[];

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

/// @dev LSP4Creators[] and LSP4CreatorsMap encoding.
/// Expected bytes are rebuilt from the LSP2/LSP4 formulas, not from the library.
contract LSP4CreatorsEncodingTest is Test {
    address internal constant _CREATOR_A =
        0xCAfEcAfeCAfECaFeCaFecaFecaFECafECafeCaFe;
    bytes4 internal constant _INTERFACE_CONTRACT = 0x24871b3d;
    bytes4 internal constant _INTERFACE_NONE = 0xffffffff;

    function test_creatorsConstantsMatchSchemaNames() public {
        assertEq(_LSP4_CREATORS_ARRAY_KEY, keccak256("LSP4Creators[]"));
        assertEq(
            _LSP4_CREATORS_MAP_KEY_PREFIX,
            bytes10(keccak256("LSP4CreatorsMap"))
        );
        // The published prefix is 10 bytes, not the full keccak256 digest.
        assertTrue(
            bytes32(_LSP4_CREATORS_MAP_KEY_PREFIX) !=
                keccak256("LSP4CreatorsMap")
        );
    }

    function test_generateLSP4CreatorsElementKey_indexZeroAndMax() public {
        assertEq(
            uint128(0).generateLSP4CreatorsElementKey(),
            hex"114bd03b3a46d48759680d81ebb2b41400000000000000000000000000000000"
        );
        assertEq(
            uint128(1).generateLSP4CreatorsElementKey(),
            hex"114bd03b3a46d48759680d81ebb2b41400000000000000000000000000000001"
        );
        assertEq(
            type(uint128).max.generateLSP4CreatorsElementKey(),
            hex"114bd03b3a46d48759680d81ebb2b414ffffffffffffffffffffffffffffffff"
        );
    }

    function test_generateLSP4CreatorsMapKey_knownAddresses() public {
        assertEq(
            address(0).generateLSP4CreatorsMapKey(),
            hex"6de85eaf5d982b4e5da000000000000000000000000000000000000000000000"
        );
        assertEq(
            _CREATOR_A.generateLSP4CreatorsMapKey(),
            hex"6de85eaf5d982b4e5da00000cafecafecafecafecafecafecafecafecafecafe"
        );
        assertEq(
            address(type(uint160).max).generateLSP4CreatorsMapKey(),
            hex"6de85eaf5d982b4e5da00000ffffffffffffffffffffffffffffffffffffffff"
        );
    }

    function test_creatorElementKeyAndMapKeyUseDifferentFormulas() public {
        uint128 index = 0;
        address creator = address(type(uint160).max);

        bytes32 elementKey = index.generateLSP4CreatorsElementKey();
        bytes32 mapKey = creator.generateLSP4CreatorsMapKey();

        assertEq(elementKey, _expectedElementKey(index));
        assertEq(mapKey, _expectedMapKey(creator));
        assertTrue(elementKey != mapKey);

        // Map key is the raw 10-byte prefix, two zero bytes, then the address.
        assertEq(bytes10(mapKey), bytes10(keccak256("LSP4CreatorsMap")));
        assertEq(bytes2(mapKey << 80), bytes2(0));
        assertEq(bytes20(mapKey << 96), bytes20(creator));

        // Element key is the first 16 bytes of the array key, then the index.
        assertEq(bytes16(elementKey), bytes16(keccak256("LSP4Creators[]")));
        assertEq(bytes16(elementKey << 128), bytes16(index));
        assertTrue(
            bytes10(elementKey) != bytes10(keccak256("LSP4CreatorsMap"))
        );

        // Not keccak256(bytes20(creator) ++ bytes12(0) ++ arrayKey).
        bytes32 hashedMapping = keccak256(
            abi.encodePacked(
                bytes20(creator),
                bytes12(0),
                keccak256("LSP4Creators[]")
            )
        );
        assertTrue(mapKey != hashedMapping);
        assertTrue(elementKey != hashedMapping);
    }

    function test_generateLSP4CreatorsMapValue_packedInterfaceAndIndex()
        public
    {
        bytes memory value = _INTERFACE_NONE.generateLSP4CreatorsMapValue(0);
        assertEq(value, hex"ffffffff00000000000000000000000000000000");
        assertEq(value.length, 20);

        value = _INTERFACE_CONTRACT.generateLSP4CreatorsMapValue(
            type(uint128).max
        );
        assertEq(value, hex"24871b3dffffffffffffffffffffffffffffffff");
        assertEq(value.length, 20);

        // abi.encode would pad each field to 32 bytes.
        assertEq(abi.encode(_INTERFACE_NONE, uint128(0)).length, 64);
    }

    function test_generateLSP4CreatorsArrayAndMap_empty() public {
        address[] memory creators = new address[](0);
        bytes4[] memory interfaceIds = new bytes4[](0);

        (bytes32[] memory dataKeys, bytes[] memory dataValues) = creators
            .generateLSP4CreatorsArrayAndMap(interfaceIds);

        assertEq(dataKeys.length, 1);
        assertEq(dataValues.length, 1);
        assertEq(dataKeys[0], keccak256("LSP4Creators[]"));
        assertEq(dataValues[0], hex"00000000000000000000000000000000");
        assertEq(dataValues[0].length, 16);
    }

    function test_generateLSP4CreatorsArrayAndMap_oneCreatorAddressZero()
        public
    {
        address[] memory creators = new address[](1);
        bytes4[] memory interfaceIds = new bytes4[](1);
        creators[0] = address(0);
        interfaceIds[0] = _INTERFACE_NONE;

        (bytes32[] memory dataKeys, bytes[] memory dataValues) = creators
            .generateLSP4CreatorsArrayAndMap(interfaceIds);

        assertEq(dataKeys.length, 3);
        assertEq(dataKeys[0], keccak256("LSP4Creators[]"));
        assertEq(dataValues[0], hex"00000000000000000000000000000001");
        assertEq(dataValues[0].length, 16);

        assertEq(dataKeys[1], uint128(0).generateLSP4CreatorsElementKey());
        assertEq(dataValues[1], hex"0000000000000000000000000000000000000000");
        assertEq(dataValues[1].length, 20);

        assertEq(dataKeys[2], address(0).generateLSP4CreatorsMapKey());
        assertEq(
            dataValues[2],
            _INTERFACE_NONE.generateLSP4CreatorsMapValue(0)
        );
        assertTrue(dataKeys[1] != dataKeys[2]);
    }

    function test_generateLSP4CreatorsArrayAndMap_severalCreatorsIncludingExtremes()
        public
    {
        address[] memory creators = new address[](3);
        bytes4[] memory interfaceIds = new bytes4[](3);
        creators[0] = address(0);
        creators[1] = _CREATOR_A;
        creators[2] = address(type(uint160).max);
        interfaceIds[0] = _INTERFACE_NONE;
        interfaceIds[1] = _INTERFACE_CONTRACT;
        interfaceIds[2] = bytes4(0);

        (bytes32[] memory dataKeys, bytes[] memory dataValues) = creators
            .generateLSP4CreatorsArrayAndMap(interfaceIds);

        _assertCreatorsEncoding(creators, interfaceIds, dataKeys, dataValues);

        // Index 0 and the last index are different keys, and neither is a map key.
        assertEq(
            dataKeys[1],
            hex"114bd03b3a46d48759680d81ebb2b41400000000000000000000000000000000"
        );
        assertEq(
            dataKeys[5],
            hex"114bd03b3a46d48759680d81ebb2b41400000000000000000000000000000002"
        );
        assertTrue(dataKeys[1] != dataKeys[5]);
        assertTrue(dataKeys[1] != dataKeys[2]);
        assertTrue(dataKeys[5] != dataKeys[6]);
    }

    /// @dev Duplicate addresses are encoded at every index. The map key collides;
    /// the map values stay distinct. Nothing is dropped.
    function test_generateLSP4CreatorsArrayAndMap_keepsDuplicateAddresses()
        public
    {
        address[] memory creators = new address[](2);
        bytes4[] memory interfaceIds = new bytes4[](2);
        creators[0] = _CREATOR_A;
        creators[1] = _CREATOR_A;
        interfaceIds[0] = _INTERFACE_CONTRACT;
        interfaceIds[1] = _INTERFACE_NONE;

        (bytes32[] memory dataKeys, bytes[] memory dataValues) = creators
            .generateLSP4CreatorsArrayAndMap(interfaceIds);

        assertEq(dataKeys.length, 5);
        _assertCreatorsEncoding(creators, interfaceIds, dataKeys, dataValues);

        assertEq(dataKeys[2], dataKeys[4]);
        assertTrue(keccak256(dataValues[2]) != keccak256(dataValues[4]));
        assertEq(dataValues[1], dataValues[3]);
        assertTrue(dataKeys[1] != dataKeys[3]);
    }

    /// forge-config: default.allow_internal_expect_revert = true
    /// forge-config: lsp4.allow_internal_expect_revert = true
    function test_generateLSP4CreatorsArrayAndMap_revertsOnLengthMismatch()
        public
    {
        address[] memory oneCreator = new address[](1);
        bytes4[] memory twoInterfaces = new bytes4[](2);
        oneCreator[0] = _CREATOR_A;

        vm.expectRevert(LSP4CreatorsAndInterfaceIdsLengthMismatch.selector);
        oneCreator.generateLSP4CreatorsArrayAndMap(twoInterfaces);

        address[] memory twoCreators = new address[](2);
        bytes4[] memory noInterfaces = new bytes4[](0);
        vm.expectRevert(LSP4CreatorsAndInterfaceIdsLengthMismatch.selector);
        twoCreators.generateLSP4CreatorsArrayAndMap(noInterfaces);
    }

    function testFuzz_creatorKeysMatchSpec(
        address creator,
        uint128 index
    ) public {
        bytes32 elementKey = index.generateLSP4CreatorsElementKey();
        bytes32 mapKey = creator.generateLSP4CreatorsMapKey();

        assertEq(elementKey, _expectedElementKey(index));
        assertEq(mapKey, _expectedMapKey(creator));
        assertEq(bytes10(mapKey), bytes10(keccak256("LSP4CreatorsMap")));
        assertEq(bytes2(mapKey << 80), bytes2(0));
        assertEq(bytes20(mapKey << 96), bytes20(creator));
        assertEq(bytes16(elementKey), bytes16(keccak256("LSP4Creators[]")));
        assertEq(bytes16(elementKey << 128), bytes16(index));
        assertTrue(bytes10(elementKey) != bytes10(mapKey));
    }

    function testFuzz_generateLSP4CreatorsArrayAndMap_matchesSpec(
        address[] memory creators,
        bytes4[] memory interfaceIds
    ) public {
        uint256 count = creators.length < interfaceIds.length
            ? creators.length
            : interfaceIds.length;
        if (count > 8) count = 8;

        address[] memory boundedCreators = new address[](count);
        bytes4[] memory boundedInterfaceIds = new bytes4[](count);
        for (uint256 index; index < count; ++index) {
            boundedCreators[index] = creators[index];
            boundedInterfaceIds[index] = interfaceIds[index];
        }

        (bytes32[] memory dataKeys, bytes[] memory dataValues) = boundedCreators
            .generateLSP4CreatorsArrayAndMap(boundedInterfaceIds);

        _assertCreatorsEncoding(
            boundedCreators,
            boundedInterfaceIds,
            dataKeys,
            dataValues
        );
    }

    function _assertCreatorsEncoding(
        address[] memory creators,
        bytes4[] memory interfaceIds,
        bytes32[] memory dataKeys,
        bytes[] memory dataValues
    ) private {
        assertEq(creators.length, interfaceIds.length);
        assertEq(dataKeys.length, 1 + creators.length * 2);
        assertEq(dataValues.length, dataKeys.length);

        assertEq(dataKeys[0], keccak256("LSP4Creators[]"));
        assertEq(dataValues[0].length, 16);
        assertEq(
            _loadBytes16(dataValues[0], 0),
            bytes16(uint128(creators.length))
        );

        for (uint256 index; index < creators.length; ++index) {
            uint256 elementSlot = 1 + index * 2;
            uint128 creatorIndex = uint128(index);

            assertEq(dataKeys[elementSlot], _expectedElementKey(creatorIndex));
            assertEq(
                dataValues[elementSlot],
                abi.encodePacked(creators[index])
            );
            assertEq(dataValues[elementSlot].length, 20);

            assertEq(
                dataKeys[elementSlot + 1],
                _expectedMapKey(creators[index])
            );
            assertEq(
                dataValues[elementSlot + 1],
                abi.encodePacked(interfaceIds[index], creatorIndex)
            );
            assertEq(dataValues[elementSlot + 1].length, 20);
            assertTrue(dataKeys[elementSlot] != dataKeys[elementSlot + 1]);
        }
    }

    function _expectedElementKey(uint128 index) private pure returns (bytes32) {
        return
            bytes32(
                abi.encodePacked(
                    bytes16(keccak256("LSP4Creators[]")),
                    bytes16(index)
                )
            );
    }

    function _expectedMapKey(address creator) private pure returns (bytes32) {
        return
            bytes32(
                abi.encodePacked(
                    bytes10(keccak256("LSP4CreatorsMap")),
                    bytes2(0),
                    bytes20(creator)
                )
            );
    }

    function _loadBytes16(
        bytes memory data,
        uint256 offset
    ) private pure returns (bytes16 value) {
        // solhint-disable-next-line no-inline-assembly
        assembly {
            value := mload(add(add(data, 32), offset))
        }
    }
}
