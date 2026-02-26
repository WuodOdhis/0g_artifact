// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract AIArtifactAnchor {
    struct Artifact {
        string name;
        string description;
        string storageHash;
        address creator;
        uint256 timestamp;
    }

    uint256 public artifactCount;
    mapping(uint256 => Artifact) private artifacts;

    event ArtifactRegistered(
        uint256 indexed artifactId,
        string name,
        string storageHash,
        address indexed creator
    );

    function registerArtifact(
        string memory name,
        string memory description,
        string memory storageHash
    ) external {
        require(bytes(name).length > 0, "Name cannot be empty");
        require(bytes(storageHash).length > 0, "Storage hash cannot be empty");

        unchecked {
            artifactCount += 1;
        }

        artifacts[artifactCount] = Artifact({
            name: name,
            description: description,
            storageHash: storageHash,
            creator: msg.sender,
            timestamp: block.timestamp
        });

        emit ArtifactRegistered(artifactCount, name, storageHash, msg.sender);
    }

    function getArtifact(uint256 artifactId) external view returns (Artifact memory) {
        require(artifactId > 0 && artifactId <= artifactCount, "Artifact does not exist");
        return artifacts[artifactId];
    }

    function getArtifactCount() external view returns (uint256) {
        return artifactCount;
    }
}
