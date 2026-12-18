// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.13;

import "forge-std/Test.sol";

import {BytesLib} from "solidity-bytes-utils/contracts/BytesLib.sol";

import {LSP2Utils} from "../contracts/LSP2Utils.sol";

// Solidity 0.8.13 file-level `using { ... } for Type` (not `global`: that keyword
// only applies to a user-defined value type in the file that defines it).
using {LSP2Utils.generateArrayLengthValue} for uint128;
using {LSP2Utils.generateKeccak256UTF8VerifiableURI} for bytes32;

contract LSP2UtilsTests is Test {
    using BytesLib for bytes;
    /// @dev Prevent error "FAIL: call didn't revert at a lower depth than cheatcode call depth;"
    /// This is due to the new behaviour of Foundry
    /// forge-config: default.allow_internal_expect_revert = true
    function testRevertsOnWrongLastBracket(string memory x) public {
        bytes memory dataKey = bytes(x);
        // check if x last char is not ]
        if (dataKey.length > 1 && dataKey[dataKey.length - 1] != 0x5d) {
            vm.expectRevert();
            LSP2Utils.generateArrayKey(x);
            //
        }
    }

    /// forge-config: default.allow_internal_expect_revert = true
    function testRevertsOnWrongSecondToLastBracket(string memory x) public {
        bytes memory dataKey = bytes(x);
        // check if x sencond to last char is not [
        if (dataKey.length > 1 && dataKey[dataKey.length - 2] != 0x5b) {
            vm.expectRevert();
            LSP2Utils.generateArrayKey(x);
        }
    }

    function testArrayElementKeyAtIndexShouldAllowedOverwrite(
        uint128 index
    ) public pure {
        bytes32 arrayKey = keccak256(abi.encodePacked("test"));
        uint256 uniqueIndex = 1;
        if (index == uniqueIndex) {
            return;
        }
        bytes32 key = LSP2Utils.generateArrayElementKeyAtIndex(arrayKey, index);
        assert(key != bytes32(0));
    }

    function testIsCompactBytesArray(
        uint8 firstBytesLength,
        uint8 secondBytesLength,
        uint16 thirdBytesLength
    ) public view {
        // check if thirdBytesLength is not too big to speed up test
        if (thirdBytesLength > 750) return;

        // store firstBytes length
        bytes memory firstBytes = _generateRandomBytes(firstBytesLength);
        // store secondBytes length
        bytes memory secondBytes = _generateRandomBytes(secondBytesLength);

        bytes memory thirdBytes = _generateRandomBytes(thirdBytesLength);

        uint16 firstBytesLength16 = uint16(firstBytesLength);
        uint16 secondBytesLength16 = uint16(secondBytesLength);

        // store thirdBytes length
        bytes memory data = abi.encodePacked(
            firstBytesLength16,
            firstBytes,
            secondBytesLength16,
            secondBytes,
            thirdBytesLength,
            thirdBytes
        );
        assert(LSP2Utils.isCompactBytesArray(data));
    }

    function testShouldNotRevertWithLowerLengthElement(
        bytes memory firstBytes,
        bytes memory secondBytes,
        uint16 reducer
    ) public pure {
        // store firstBytes length
        uint16 firstBytesLength = uint16(firstBytes.length);
        // store secondBytes length
        uint16 secondBytesLength = uint16(secondBytes.length);

        if (reducer > secondBytesLength) {
            secondBytesLength = 0;
        } else {
            secondBytesLength -= reducer;
        }

        bytes memory data = abi.encodePacked(
            firstBytesLength,
            firstBytes,
            secondBytesLength,
            secondBytes
        );

        LSP2Utils.isCompactBytesArray(data);
    }

    function testShouldNotRevertWithBiggerLengthElement(
        bytes memory firstBytes,
        bytes memory secondBytes,
        uint16 adder
    ) public pure {
        // store firstBytes length
        uint16 firstBytesLength = uint16(firstBytes.length);
        // store secondBytes length
        uint16 secondBytesLength = uint16(secondBytes.length);

        if (adder > type(uint16).max - secondBytesLength) {
            secondBytesLength = adder;
        } else {
            secondBytesLength += adder;
        }

        bytes memory data = abi.encodePacked(
            firstBytesLength,
            firstBytes,
            secondBytesLength,
            secondBytes
        );

        LSP2Utils.isCompactBytesArray(data);
    }

    function testShouldConcatenateMappingWithGroupingKey(
        bytes6 keyPrefix,
        bytes4 mapPrefix,
        bytes20 subMapKey
    ) public {
        bytes32 lsp2Generated = LSP2Utils.generateMappingWithGroupingKey(
            keyPrefix,
            mapPrefix,
            subMapKey
        );

        assertEq32(
            bytes32(
                abi.encodePacked(keyPrefix, mapPrefix, bytes2(0), subMapKey)
            ),
            lsp2Generated
        );
    }

    // ------------------------------------------------------------------
    // LSP2 array length (uint128 -> exactly 16 bytes)
    // ------------------------------------------------------------------

    /// @dev The encoder is bound to `uint128` only. A `uint256` does not type-check,
    /// and there is no overload that accepts one and truncates it.
    function test_generateArrayLengthValue_signatureIsUint128() public {
        function(
            uint128
        ) internal pure returns (bytes memory) encoder = LSP2Utils
                .generateArrayLengthValue;

        assertEq(
            encoder(type(uint128).max),
            hex"ffffffffffffffffffffffffffffffff"
        );
        assertEq(encoder(type(uint128).max).length, 16);
    }

    function test_generateArrayLengthValue_knownVectors() public {
        assertEq(
            uint128(0).generateArrayLengthValue(),
            hex"00000000000000000000000000000000"
        );
        assertEq(uint128(0).generateArrayLengthValue().length, 16);

        assertEq(
            uint128(1).generateArrayLengthValue(),
            hex"00000000000000000000000000000001"
        );

        // 300 = 0x012c. High bytes stay zero; the value is big-endian, not a 32-byte word.
        assertEq(
            uint128(300).generateArrayLengthValue(),
            hex"0000000000000000000000000000012c"
        );

        // High byte is non-zero, so a truncation to uint64 or a little-endian encoding fails.
        uint128 length = 0x0123456789abcdef0123456789abcdef;
        assertEq(
            length.generateArrayLengthValue(),
            hex"0123456789abcdef0123456789abcdef"
        );

        assertEq(
            type(uint128).max.generateArrayLengthValue(),
            hex"ffffffffffffffffffffffffffffffff"
        );
        assertEq(type(uint128).max.generateArrayLengthValue().length, 16);
    }

    function test_generateArrayLengthValue_isNotAbiWordPadded() public {
        uint128 length = 1;
        bytes memory packed = length.generateArrayLengthValue();
        bytes memory padded = abi.encode(length);

        assertEq(packed.length, 16);
        assertEq(padded.length, 32);
        assertTrue(keccak256(packed) != keccak256(padded));
        assertTrue(LSP2Utils.isValidLSP2ArrayLengthValue(packed));
        assertFalse(LSP2Utils.isValidLSP2ArrayLengthValue(padded));
    }

    /// @dev An explicit narrowing cast is the only way to pass a wider integer.
    /// `uint256(type(uint128).max) + 1` becomes `0` as a `uint128`; the library then
    /// encodes that `uint128`, not the original 256-bit value.
    function test_generateArrayLengthValue_widerIntegerTruncatesOnlyAtCallSite()
        public
    {
        uint256 wider = uint256(type(uint128).max) + 1;
        uint128 narrowed = uint128(wider);

        assertEq(narrowed, 0);
        assertEq(
            narrowed.generateArrayLengthValue(),
            hex"00000000000000000000000000000000"
        );
        assertEq(narrowed.generateArrayLengthValue().length, 16);
    }

    function testFuzz_generateArrayLengthValue_is16ByteBigEndian(
        uint128 length
    ) public {
        bytes memory encoded = length.generateArrayLengthValue();

        assertEq(encoded.length, 16);
        assertEq(_loadBytes16(encoded, 0), bytes16(length));
        assertEq(abi.encode(length).length, 32);
        assertTrue(LSP2Utils.isValidLSP2ArrayLengthValue(encoded));
    }

    // ------------------------------------------------------------------
    // VerifiableURI, keccak256(utf8)
    // ------------------------------------------------------------------

    /// @dev Known vector from LSP2: verification method, length, hash and the
    /// `ifps://...` URL published in the LIP (the "ifps" spelling is the spec example).
    function test_generateKeccak256UTF8VerifiableURI_specVector() public {
        bytes32 verificationDataHash = 0x820464ddfac1bec070cc14a8daf04129871d458f2ca94368aae8391311af6361;
        string
            memory uri = "ifps://QmYr1VJLwerg6pEoscdhVGugo39pa6rycEZLjtRPDfW84UAx";

        bytes memory encoded = verificationDataHash
            .generateKeccak256UTF8VerifiableURI(uri);

        assertEq(
            bytes(uri),
            hex"696670733a2f2f516d597231564a4c776572673670456f73636468564775676f3339706136727963455a4c6a7452504466573834554178"
        );
        assertEq(
            encoded,
            hex"00006f357c6a0020820464ddfac1bec070cc14a8daf04129871d458f2ca94368aae8391311af6361696670733a2f2f516d597231564a4c776572673670456f73636468564775676f3339706136727963455a4c6a7452504466573834554178"
        );
        _assertVerifiableURILayout(encoded, verificationDataHash, bytes(uri));
    }

    function test_generateKeccak256UTF8VerifiableURI_emptyUriAndZeroHash()
        public
    {
        bytes32 verificationDataHash = bytes32(0);
        string memory uri = "";
        bytes memory encoded = verificationDataHash
            .generateKeccak256UTF8VerifiableURI(uri);

        assertEq(encoded.length, 40);
        assertEq(
            encoded,
            hex"00006f357c6a00200000000000000000000000000000000000000000000000000000000000000000"
        );
        _assertVerifiableURILayout(encoded, verificationDataHash, bytes(uri));
    }

    function test_generateKeccak256UTF8VerifiableURI_spacesQueryAndNonAscii()
        public
    {
        bytes32 verificationDataHash = keccak256("known-content");
        string memory uri = unicode"https://example.com/a b?q=1&x=2#ü";
        bytes memory encoded = verificationDataHash
            .generateKeccak256UTF8VerifiableURI(uri);

        assertEq(encoded.length, 40 + bytes(uri).length);
        _assertVerifiableURILayout(encoded, verificationDataHash, bytes(uri));
        // ' ' (0x20), '?' and '&' are stored raw, not percent-encoded.
        assertEq(encoded.slice(40, bytes(uri).length), bytes(uri));
    }

    /// @dev A URI that itself starts with the VerifiableURI identifier must be recovered
    /// by skipping the fixed 40-byte header, not by scanning for `0x0000`.
    function test_generateKeccak256UTF8VerifiableURI_uriMayStartWithHeaderBytes()
        public
    {
        bytes32 verificationDataHash = bytes32(uint256(0x11223344));
        bytes memory rawUri = bytes.concat(
            hex"0000",
            bytes(" https://example.com/a b?q=1&x="),
            hex"c3bc"
        );
        string memory uri = string(rawUri);
        bytes memory encoded = verificationDataHash
            .generateKeccak256UTF8VerifiableURI(uri);

        assertEq(encoded.length, 40 + rawUri.length);
        assertEq(encoded.slice(0, 2), hex"0000");
        assertEq(encoded.slice(40, 2), hex"0000");
        assertEq(encoded.slice(40, rawUri.length), rawUri);
        _assertVerifiableURILayout(encoded, verificationDataHash, rawUri);
    }

    /// @dev The URI byte sits in the next byte after a 32-byte hash of `0xff`,
    /// so a 32-byte ABI pad between fields would push it further out.
    function test_generateKeccak256UTF8VerifiableURI_noAbiPaddingBetweenFields()
        public
    {
        bytes32 verificationDataHash = bytes32(type(uint256).max);
        string memory uri = "a";
        bytes memory encoded = verificationDataHash
            .generateKeccak256UTF8VerifiableURI(uri);

        assertEq(encoded.length, 41);
        assertEq(uint8(encoded[39]), 0xff);
        assertEq(uint8(encoded[40]), 0x61);
        assertEq(encoded.slice(6, 2), hex"0020");
        assertTrue(encoded.slice(6, 2).length != 32);
    }

    function testFuzz_generateKeccak256UTF8VerifiableURI_roundTrip(
        bytes32 verificationDataHash,
        bytes memory rawUri
    ) public {
        if (rawUri.length > 128) {
            // solhint-disable-next-line no-inline-assembly
            assembly {
                mstore(rawUri, 128)
            }
        }

        string memory uri = string(rawUri);
        bytes memory encoded = verificationDataHash
            .generateKeccak256UTF8VerifiableURI(uri);

        assertEq(encoded.length, 40 + bytes(uri).length);
        _assertVerifiableURILayout(encoded, verificationDataHash, bytes(uri));
    }

    function _assertVerifiableURILayout(
        bytes memory encoded,
        bytes32 verificationDataHash,
        bytes memory uri
    ) private {
        assertEq(encoded.length, 2 + 4 + 2 + 32 + uri.length);
        assertEq(encoded.slice(0, 2), hex"0000");
        assertEq(
            encoded.slice(2, 4),
            bytes.concat(bytes4(keccak256("keccak256(utf8)")))
        );
        assertEq(encoded.slice(2, 4), hex"6f357c6a");
        // Length of the verification data (the hash), not the length of the URI.
        assertEq(encoded.slice(6, 2), hex"0020");
        assertEq(encoded.slice(8, 32), abi.encodePacked(verificationDataHash));
        assertEq(encoded.slice(40, uri.length), uri);
    }

    function _loadBytes16(
        bytes memory data,
        uint256 offset
    ) private pure returns (bytes16 value) {
        require(offset + 16 <= data.length, "slice out of bounds");
        // solhint-disable-next-line no-inline-assembly
        assembly {
            value := mload(add(add(data, 32), offset))
        }
    }

    function _generateRandomBytes(
        uint256 length
    ) private view returns (bytes memory) {
        bytes memory b = new bytes(length);
        for (uint256 i = 0; i < length; i++) {
            b[i] = bytes1(
                uint8(uint256(keccak256(abi.encodePacked(block.timestamp, i))))
            );
        }
        return b;
    }
}
