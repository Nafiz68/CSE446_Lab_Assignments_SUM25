// SPDX-License-Identifier: MIT
pragma solidity >=0.8.2 <0.9.0;

contract StringSlicer {
    string private storedString;

    // Function to store a string
    function storeString(string calldata _input) external {
        storedString = _input;
    }

    // Function to get a substring from start (inclusive) to end (exclusive)
    function getSlicedString(uint start, uint end) external view returns (string memory) {
        bytes memory strBytes = bytes(storedString);
        require(start <= end && end <= strBytes.length, "Invalid indices");

        bytes memory result = new bytes(end - start+1);
        for (uint i = start; i <= end; i++) {
            result[i - start] = strBytes[i];
        }

        return string(result);
    }
}
