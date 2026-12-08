// SPDX-License-Identifier: Apache-2.0
pragma solidity ^0.8.4;

import {Strings} from "@openzeppelin/contracts/utils/Strings.sol";
import {Base64} from "@openzeppelin/contracts/utils/Base64.sol";
import {_KECCAK256_BYTES} from "@lukso/lsp2-contracts/contracts/LSP2Constants.sol";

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
}
