// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/**
 * [Advanced String Manipulation and Hashing]
 * [Jude Santiago // NW-301]
 */
contract StringHashingQuiz {

    string public constant studentName = "Jude Santiago";

    struct HashResults {
        string extractedBrgy;
        string extractedCity;
        string extractedProvince;
        string extractedCountry;
        string combinedString;
        bytes32 encodedHash;
        bytes32 encodedPackedHash;
    }

    function processStrings(
        string memory _barangay,
        string memory _city,
        string memory _province,
        string memory _country
    ) public pure returns (HashResults memory) {
        
        // Convert strings to bytes for manipulation
        bytes memory bBrgy = bytes(_barangay);
        bytes memory bCity = bytes(_city);
        bytes memory bProv = bytes(_province);
        bytes memory bCoun = bytes(_country);

        // Ensuring strings have at least 2 characters in order to avoid any out-of-bounds errors
        require(bBrgy.length >= 2 && bCity.length >= 2 && bProv.length >= 2 && bCoun.length >= 2, "All strings must be at least 2 characters long");

        // 1. Extraction logic
        string memory exBrgy = string(abi.encodePacked(bBrgy[0], bBrgy[1]));
        string memory exCity = string(abi.encodePacked(bCity[0], bCity[1]));
        
        // Extract last two: length-2 and length-1
        string memory exProv = string(abi.encodePacked(bProv[bProv.length - 2], bProv[bProv.length - 1]));
        string memory exCoun = string(abi.encodePacked(bCoun[bCoun.length - 2], bCoun[bCoun.length - 1]));

        // 2. Concatenate the result
        string memory combined = string(abi.encodePacked(exBrgy, exCity, exProv, exCoun));

        // 3. Generate Keccak-256 hashes
        bytes32 hashStandard = keccak256(abi.encode(combined));
        bytes32 hashPacked = keccak256(abi.encodePacked(combined));

        return HashResults({
            extractedBrgy: exBrgy,
            extractedCity: exCity,
            extractedProvince: exProv,
            extractedCountry: exCoun,
            combinedString: combined,
            encodedHash: hashStandard,
            encodedPackedHash: hashPacked
        });
    }
}