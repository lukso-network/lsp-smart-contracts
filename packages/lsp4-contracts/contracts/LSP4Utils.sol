// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.4;

import {Strings} from "@openzeppelin/contracts/utils/Strings.sol";
import {Base64} from "@openzeppelin/contracts/utils/Base64.sol";
import {LSP2Utils} from "@lukso/lsp2-contracts/contracts/LSP2Utils.sol";
import {_KECCAK256_BYTES} from "@lukso/lsp2-contracts/contracts/LSP2Constants.sol";

import {
    _LSP4_CREATORS_ARRAY_KEY,
    _LSP4_CREATORS_MAP_KEY_PREFIX
} from "./LSP4Constants.sol";
import {
    LSP4CreatorsAndInterfaceIdsLengthMismatch,
    LSP4CreatorsLengthExceedsUint128
} from "./LSP4Errors.sol";

struct Link {
    string title;
    string url;
}

struct Attribute {
    string key;
    string value;
    string valueType;
}

struct Verification {
    string method;
    bytes32 data;
}

struct Image {
    uint256 width;
    uint256 height;
    string url;
    Verification verification;
}

struct Asset {
    string url;
    string fileType;
    Verification verification;
}

struct LSP7Asset {
    address contractAddress;
}

struct LSP8Asset {
    address contractAddress;
    bytes32 tokenId;
}

struct Icons {
    Image[] icons;
    LSP7Asset[] lsp7icons;
    LSP8Asset[] lsp8icons;
}

struct Assets {
    Asset[] assets;
    LSP7Asset[] lsp7assets;
    LSP8Asset[] lsp8assets;
}
struct GroupImageField {
    Image[] images;
    LSP7Asset[] lsp7images;
    LSP8Asset[] lsp8images;
}

struct Images {
    GroupImageField[] imageFields;
}

// solhint-disable quotes

/**
 * @title LSP4Utils
 * @dev Helpers to build LSP4 Metadata JSON on-chain.
 *
 * Every caller-supplied string is escaped with {escapeJSONString} before being placed
 * between quotes, so the strings cannot add, change or break JSON keys. Bytes at or
 * above 0x80 pass through unchanged, so callers must still supply valid UTF-8.
 */
library LSP4Utils {
    using Strings for uint256;
    using Strings for address;

    /// @dev Prefix of the data URI returned by {toLSP4MetadataJSON}.
    /// Must not contain any other `;` parameter (e.g. `charset`), as some clients
    /// (e.g. erc725.js) only detect base64 when it directly follows the first `;`.
    string internal constant _JSON_BASE64_DATA_URI_PREFIX =
        "data:application/json;base64,";

    /**
     * @dev Escape `input` so it can be safely placed between double quotes in a JSON document
     * (RFC 8259, section 7): `"` and `\` are backslash escaped, and control characters
     * (U+0000 to U+001F) are escaped as `\b`, `\t`, `\n`, `\f`, `\r` or `\u00XX`.
     * Returns `input` unchanged (no allocation) when nothing needs escaping.
     */
    function escapeJSONString(
        string memory input
    ) internal pure returns (string memory) {
        bytes memory buffer = bytes(input);

        uint256 extraLength;
        for (uint256 index; index < buffer.length; ++index) {
            uint8 char = uint8(buffer[index]);
            if (_shortEscape(char) != 0) {
                ++extraLength; // `\X`
            } else if (char < 0x20) {
                extraLength += 5; // `\u00XX`
            }
        }

        if (extraLength == 0) return input;

        bytes memory output = new bytes(buffer.length + extraLength);
        uint256 cursor;
        for (uint256 index; index < buffer.length; ++index) {
            uint8 char = uint8(buffer[index]);
            bytes1 shortEscape = _shortEscape(char);

            if (shortEscape != 0) {
                output[cursor] = "\\";
                output[cursor + 1] = shortEscape;
                cursor += 2;
            } else if (char < 0x20) {
                output[cursor] = "\\";
                output[cursor + 1] = "u";
                output[cursor + 2] = "0";
                output[cursor + 3] = "0";
                output[cursor + 4] = char < 0x10 ? bytes1("0") : bytes1("1");
                output[cursor + 5] = bytes("0123456789abcdef")[char & 0x0f];
                cursor += 6;
            } else {
                output[cursor] = bytes1(char);
                ++cursor;
            }
        }

        return string(output);
    }

    /// @dev Return the character following `\` in the two-character escape sequence of `char`
    /// (RFC 8259), or `0x00` when `char` has none.
    function _shortEscape(uint8 char) private pure returns (bytes1) {
        if (char == 0x22) return '"';
        if (char == 0x5c) return "\\";
        if (char == 0x08) return "b";
        if (char == 0x09) return "t";
        if (char == 0x0a) return "n";
        if (char == 0x0c) return "f";
        if (char == 0x0d) return "r";
        return 0;
    }

    function toJSON(Link memory link) internal pure returns (string memory) {
        return
            string.concat(
                '{"title":"',
                escapeJSONString(link.title),
                '","url":"',
                escapeJSONString(link.url),
                '"}'
            );
    }

    function toJSON(
        Link[] memory links
    ) internal pure returns (string memory object) {
        for (uint256 index; index < links.length; ++index) {
            object = string.concat(object, toJSON(links[index]));

            if (index != links.length - 1) {
                object = string.concat(object, ",");
            }
        }
    }

    function toJSON(
        Attribute memory attribute
    ) internal pure returns (string memory) {
        return
            string.concat(
                '{"key":"',
                escapeJSONString(attribute.key),
                '","value":"',
                escapeJSONString(attribute.value),
                '","type":"',
                escapeJSONString(attribute.valueType),
                '"}'
            );
    }

    function toJSON(
        Attribute[] memory attributes
    ) internal pure returns (string memory object) {
        for (uint256 index; index < attributes.length; ++index) {
            object = string.concat(object, toJSON(attributes[index]));

            if (index != attributes.length - 1) {
                object = string.concat(object, ",");
            }
        }
    }

    function toJSON(Image memory image) internal pure returns (string memory) {
        return
            string.concat(
                '{"width":',
                image.width.toString(),
                ',"height":',
                image.height.toString(),
                ',"url":"',
                escapeJSONString(image.url),
                '","verification":{"method":"',
                escapeJSONString(image.verification.method),
                '","data":"',
                uint256(image.verification.data).toHexString(32),
                '"}}'
            );
    }

    function toJSON(
        Image[] memory images
    ) internal pure returns (string memory object) {
        for (uint256 index; index < images.length; ++index) {
            object = string.concat(object, toJSON(images[index]));

            if (index != images.length - 1) {
                object = string.concat(object, ",");
            }
        }
    }

    function toJSON(
        Image[][] memory images
    ) internal pure returns (string memory object) {
        for (uint256 index; index < images.length; ++index) {
            object = string.concat(object, "[", toJSON(images[index]), "]");

            if (index != images.length - 1) {
                object = string.concat(object, ",");
            }
        }
    }

    function toJSON(Asset memory asset) internal pure returns (string memory) {
        return
            string.concat(
                '{"url":"',
                escapeJSONString(asset.url),
                '","fileType":"',
                escapeJSONString(asset.fileType),
                '","verification":{"method":"',
                escapeJSONString(asset.verification.method),
                '","data":"',
                uint256(asset.verification.data).toHexString(32),
                '"}}'
            );
    }

    function toJSON(
        Asset[] memory assets
    ) internal pure returns (string memory object) {
        for (uint256 index; index < assets.length; ++index) {
            object = string.concat(object, toJSON(assets[index]));

            if (index != assets.length - 1) {
                object = string.concat(object, ",");
            }
        }
    }

    function toJSON(
        LSP7Asset memory asset
    ) internal pure returns (string memory) {
        return
            string.concat(
                '{"address":"',
                asset.contractAddress.toHexString(),
                '"}'
            );
    }

    function toJSON(
        LSP7Asset[] memory assets
    ) internal pure returns (string memory object) {
        for (uint256 index; index < assets.length; ++index) {
            object = string.concat(object, toJSON(assets[index]));

            if (index != assets.length - 1) {
                object = string.concat(object, ",");
            }
        }
    }

    function toJSON(
        LSP7Asset[][] memory assets
    ) internal pure returns (string memory object) {
        for (uint256 index; index < assets.length; ++index) {
            object = string.concat(object, "[", toJSON(assets[index]), "]");

            if (index != assets.length - 1) {
                object = string.concat(object, ",");
            }
        }
    }

    function toJSON(
        LSP8Asset memory asset
    ) internal pure returns (string memory) {
        return
            string.concat(
                '{"address":"',
                asset.contractAddress.toHexString(),
                '","tokenId":"',
                uint256(asset.tokenId).toHexString(),
                '"}'
            );
    }

    function toJSON(
        LSP8Asset[] memory assets
    ) internal pure returns (string memory object) {
        for (uint256 index; index < assets.length; ++index) {
            object = string.concat(object, toJSON(assets[index]));

            if (index != assets.length - 1) {
                object = string.concat(object, ",");
            }
        }
    }

    function toJSON(
        LSP8Asset[][] memory assets
    ) internal pure returns (string memory object) {
        for (uint256 index; index < assets.length; ++index) {
            object = string.concat(object, "[", toJSON(assets[index]), "]");

            if (index != assets.length - 1) {
                object = string.concat(object, ",");
            }
        }
    }

    function toJSON(
        Icons memory icons
    ) internal pure returns (string memory object) {
        object = string.concat(
            toJSON(icons.icons),
            icons.icons.length > 0 &&
                (icons.lsp7icons.length > 0 || icons.lsp8icons.length > 0)
                ? ","
                : "",
            toJSON(icons.lsp7icons),
            icons.lsp7icons.length > 0 && icons.lsp8icons.length > 0 ? "," : "",
            toJSON(icons.lsp8icons)
        );
    }

    function toJSON(
        Images memory images
    ) internal pure returns (string memory object) {
        for (uint256 index = 0; index < images.imageFields.length; ++index) {
            GroupImageField memory image = images.imageFields[index];
            object = string.concat(
                object,
                "[",
                toJSON(image.images),
                image.images.length > 0 &&
                    (image.lsp7images.length > 0 || image.lsp8images.length > 0)
                    ? ","
                    : "",
                toJSON(image.lsp7images),
                image.lsp7images.length > 0 && image.lsp8images.length > 0
                    ? ","
                    : "",
                toJSON(image.lsp8images),
                "]"
            );

            if (index != images.imageFields.length - 1) {
                object = string.concat(object, ",");
            }
        }
    }

    function toJSON(
        Assets memory assets
    ) internal pure returns (string memory object) {
        object = string.concat(
            toJSON(assets.assets),
            assets.assets.length > 0 &&
                (assets.lsp7assets.length > 0 || assets.lsp8assets.length > 0)
                ? ","
                : "",
            toJSON(assets.lsp7assets),
            assets.lsp7assets.length > 0 && assets.lsp8assets.length > 0
                ? ","
                : "",
            toJSON(assets.lsp8assets)
        );
    }

    /**
     * @dev Build the LSP4 Metadata JSON document `{"LSP4Metadata":{...}}`.
     * This is the content that must be hashed in a VerifiableURI.
     */
    function toLSP4MetadataJSONContent(
        string memory name,
        string memory description,
        Link[] memory links,
        Attribute[] memory attributes,
        Icons memory icons,
        Images memory images,
        Assets memory assets
    ) internal pure returns (string memory) {
        return
            string.concat(
                '{"LSP4Metadata":{"name":"',
                escapeJSONString(name),
                '","description":"',
                escapeJSONString(description),
                '","links":[',
                toJSON(links),
                '],"attributes":[',
                toJSON(attributes),
                '],"icon":[',
                toJSON(icons),
                '],"images":[',
                toJSON(images),
                '],"assets":[',
                toJSON(assets),
                "]}}"
            );
    }

    /**
     * @dev Build the LSP4 Metadata JSON and return it as a base64 encoded data URI
     * `data:application/json;base64,<base64(JSON)>`.
     *
     * @custom:warning To store it as a VerifiableURI, use {toLSP4MetadataVerifiableURI}:
     * the hash must be computed over the JSON content, not over this data URI.
     */
    function toLSP4MetadataJSON(
        string memory name,
        string memory description,
        Link[] memory links,
        Attribute[] memory attributes,
        Icons memory icons,
        Images memory images,
        Assets memory assets
    ) internal pure returns (string memory) {
        return
            toJSONDataURI(
                toLSP4MetadataJSONContent(
                    name,
                    description,
                    links,
                    attributes,
                    icons,
                    images,
                    assets
                )
            );
    }

    /**
     * @dev Build the LSP4 Metadata JSON and encode it as a VerifiableURI whose hash is
     * `keccak256(JSON)` and whose URL is the base64 data URI of that JSON.
     * The result can be set directly as the value of the `LSP4Metadata` data key.
     */
    function toLSP4MetadataVerifiableURI(
        string memory name,
        string memory description,
        Link[] memory links,
        Attribute[] memory attributes,
        Icons memory icons,
        Images memory images,
        Assets memory assets
    ) internal pure returns (bytes memory) {
        string memory json = toLSP4MetadataJSONContent(
            name,
            description,
            links,
            attributes,
            icons,
            images,
            assets
        );
        return toVerifiableURI(json, toJSONDataURI(json));
    }

    /**
     * @dev Wrap `json` in a base64 encoded data URI `data:application/json;base64,...`.
     */
    function toJSONDataURI(
        string memory json
    ) internal pure returns (string memory) {
        return
            string.concat(
                _JSON_BASE64_DATA_URI_PREFIX,
                Base64.encode(bytes(json))
            );
    }

    /**
     * @dev Encode a VerifiableURI with keccak256 verification, where `data` is used as
     * both the hashed content and the URL.
     *
     * @custom:warning `data` is hashed exactly as given. Clients verify the hash against the
     * content behind the URL (for a data URI: its decoded payload), so do not pass a data URI
     * here. Use {toVerifiableURI(string,string)} or {toLSP4MetadataVerifiableURI} instead.
     */
    function toVerifiableURI(
        string memory data
    ) internal pure returns (bytes memory verifiableURI) {
        return toVerifiableURI(data, data);
    }

    /**
     * @dev Encode a VerifiableURI with keccak256 verification: the hash is computed over
     * `content` (e.g. a JSON file) and `url` is where this content can be retrieved
     * (e.g. `ipfs://...` or a data URI from {toJSONDataURI}).
     */
    function toVerifiableURI(
        string memory content,
        string memory url
    ) internal pure returns (bytes memory verifiableURI) {
        return
            bytes.concat(
                bytes2(0),
                _KECCAK256_BYTES,
                bytes2(0x0020),
                keccak256(bytes(content)),
                bytes(url)
            );
    }

    /**
     * @dev Data key of one `LSP4Creators[]` element.
     *
     * `bytes16(keccak256("LSP4Creators[]")) + bytes16(index)`.
     * The array data key is {_LSP4_CREATORS_ARRAY_KEY}; the caller passes only the index.
     *
     * @param index Position of the creator in `LSP4Creators[]`, starting at 0.
     *
     * @return The `bytes32` array-element data key at `index`.
     */
    function generateLSP4CreatorsElementKey(
        uint128 index
    ) internal pure returns (bytes32) {
        return
            LSP2Utils.generateArrayElementKeyAtIndex(
                _LSP4_CREATORS_ARRAY_KEY,
                index
            );
    }

    /**
     * @dev Data key of `LSP4CreatorsMap:<address>`.
     *
     * `bytes10(keccak256("LSP4CreatorsMap")) + bytes2(0) + bytes20(creator)`.
     * The first 10 bytes are the raw {_LSP4_CREATORS_MAP_KEY_PREFIX}, not
     * `keccak256` of the creator and not a hash of the array data key.
     *
     * @param creator Creator address placed in the last 20 bytes of the key.
     *
     * @return The `bytes32` mapping data key for `creator`.
     */
    function generateLSP4CreatorsMapKey(
        address creator
    ) internal pure returns (bytes32) {
        return
            LSP2Utils.generateMappingKey(
                _LSP4_CREATORS_MAP_KEY_PREFIX,
                bytes20(creator)
            );
    }

    /**
     * @dev Value stored under `LSP4CreatorsMap:<address>`.
     *
     * Packed as `bytes4(interfaceId) + uint128(index)` (20 bytes, no ABI word padding).
     * `interfaceId` is the creator's ERC165 interface id, or `0xffffffff` for an EOA
     * or a contract with no ERC165 id. `index` is that creator's position in `LSP4Creators[]`.
     *
     * @param interfaceId ERC165 interface id of the creator.
     * @param index Position of the creator in `LSP4Creators[]`.
     *
     * @return The packed `(bytes4,uint128)` map value.
     */
    function generateLSP4CreatorsMapValue(
        bytes4 interfaceId,
        uint128 index
    ) internal pure returns (bytes memory) {
        return abi.encodePacked(interfaceId, index);
    }

    /**
     * @dev Generate the ERC725Y data keys and values for a whole `LSP4Creators[]` array
     * and each creator's `LSP4CreatorsMap:<address>` entry.
     *
     * - `[0]` is {_LSP4_CREATORS_ARRAY_KEY}. Its value is the array length as a `uint128` (16 bytes).
     * - For creator `i`, the next pair is the array element key at index `i`
     *   (value: the creator address, 20 bytes) and the mapping key for that address
     *   (value: `bytes4(interfaceId) + uint128(i)`).
     *
     * Indexes are the positions in `creators`, starting at 0. This does not read contract
     * storage, so it encodes the whole array rather than an append.
     *
     * @custom:warning Duplicate addresses are kept. They share one mapping key, so if every
     * returned pair is written, the last duplicate's map value is the one that remains.
     *
     * @param creators Creator addresses, in array order.
     * @param interfaceIds ERC165 interface id of each creator, or `0xffffffff` when the creator
     * is an EOA or has no ERC165 interface. Must have the same length as `creators`.
     *
     * @return dataKeys The array length key, then each element key and mapping key.
     * @return dataValues The values aligned with `dataKeys`.
     */
    function generateLSP4CreatorsArrayAndMap(
        address[] memory creators,
        bytes4[] memory interfaceIds
    )
        internal
        pure
        returns (bytes32[] memory dataKeys, bytes[] memory dataValues)
    {
        if (creators.length != interfaceIds.length) {
            revert LSP4CreatorsAndInterfaceIdsLengthMismatch();
        }
        if (creators.length > type(uint128).max) {
            revert LSP4CreatorsLengthExceedsUint128();
        }

        uint128 arrayLength = uint128(creators.length);
        dataKeys = new bytes32[](1 + creators.length * 2);
        dataValues = new bytes[](dataKeys.length);

        dataKeys[0] = _LSP4_CREATORS_ARRAY_KEY;
        dataValues[0] = LSP2Utils.generateArrayLengthValue(arrayLength);

        for (uint256 index; index < creators.length; ++index) {
            uint128 creatorIndex = uint128(index);
            uint256 elementSlot = 1 + index * 2;

            dataKeys[elementSlot] = generateLSP4CreatorsElementKey(
                creatorIndex
            );
            dataValues[elementSlot] = abi.encodePacked(creators[index]);

            dataKeys[elementSlot + 1] = generateLSP4CreatorsMapKey(
                creators[index]
            );
            dataValues[elementSlot + 1] = generateLSP4CreatorsMapValue(
                interfaceIds[index],
                creatorIndex
            );
        }
    }
}
