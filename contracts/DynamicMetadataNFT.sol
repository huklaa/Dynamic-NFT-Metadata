// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract DynamicMetadataNFT is ERC721, Ownable {
    uint256 public counter = 0;

    constructor() ERC721("DynamicMetadataNFT", "DMNFT") {}

    function mintNFT() external onlyOwner {
        _safeMint(msg.sender, counter);
        counter++;
    }

    function tokenURI(uint256 tokenId) public view override returns (string memory) {
        require(_exists(tokenId), "Nonexistent token");
        string memory color = (tokenId % 2 == 0) ? "Red" : "Blue";
        return string(
            abi.encodePacked(
                "https://api.dynamicbase.com/metadata/",
                uint2str(tokenId),
                "?color=", color,
                "&ts=", uint2str(block.timestamp)
            )
        );
    }

    function uint2str(uint256 _i) internal pure returns (string memory _uintAsString) {
        if (_i == 0) return "0";
        uint256 j = _i;
        uint256 len;
        while (j != 0) { len++; j /= 10; }
        bytes memory bstr = new bytes(len);
        uint256 k = len;
        j = _i;
        while (j != 0) { bstr[--k] = bytes1(uint8(48 + j % 10)); j /= 10; }
        return string(bstr);
    }
}
