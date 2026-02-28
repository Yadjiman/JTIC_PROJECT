// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract AteAuthenticityRegistry {
    struct Certificate {
        address issuer;
        string metadataURI;
        uint256 registeredAt;
        bool exists;
    }

    mapping(bytes32 => Certificate) private certificates;

    event CertificateRegistered(bytes32 indexed certHash, address indexed issuer, uint256 timestamp);

    function registerCertificate(bytes32 certHash, string calldata metadataURI) external {
        require(certHash != bytes32(0), "Invalid hash");
        require(!certificates[certHash].exists, "Already registered");

        certificates[certHash] = Certificate({
            issuer: msg.sender,
            metadataURI: metadataURI,
            registeredAt: block.timestamp,
            exists: true
        });

        emit CertificateRegistered(certHash, msg.sender, block.timestamp);
    }

    function verifyCertificate(bytes32 certHash) external view returns (bool) {
        return certificates[certHash].exists;
    }

    function getCertificate(bytes32 certHash)
        external
        view
        returns (address issuer, string memory metadataURI, uint256 registeredAt, bool exists)
    {
        Certificate memory c = certificates[certHash];
        return (c.issuer, c.metadataURI, c.registeredAt, c.exists);
    }
}
