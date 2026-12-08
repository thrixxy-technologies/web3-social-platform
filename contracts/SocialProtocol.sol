// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title Web3 Social Platform
/// @notice Decentralized social platform with content ownership and tokenized engagement
contract SocialProtocol {
    struct Post { uint256 id; address author; string contentHash; uint256 timestamp; uint256 tipAmount; bool deleted; }
    struct Profile { string username; string bioHash; uint256 postCount; uint256 totalTipsEarned; bool registered; }

    mapping(address => Profile) public profiles;
    mapping(uint256 => Post) public posts;
    mapping(address => mapping(uint256 => bool)) public hasTipped;

    uint256 public postCount;
    uint256 public tipAmount = 0.001 ether;

    event ProfileCreated(address indexed user, string username);
    event PostCreated(uint256 indexed id, address indexed author, string contentHash);
    event Tipped(uint256 indexed postId, address indexed tipper, uint256 amount);

    function createProfile(string memory username, string memory bioHash) external {
        require(!profiles[msg.sender].registered, "Profile exists");
        require(bytes(username).length > 0, "Empty username");
        profiles[msg.sender] = Profile(username, bioHash, 0, 0, true);
        emit ProfileCreated(msg.sender, username);
    }

    function createPost(string memory contentHash) external {
        require(profiles[msg.sender].registered, "No profile");
        require(bytes(contentHash).length > 0, "Empty content");
        postCount++;
        posts[postCount] = Post(postCount, msg.sender, contentHash, block.timestamp, 0, false);
        profiles[msg.sender].postCount++;
        emit PostCreated(postCount, msg.sender, contentHash);
    }

    function tipPost(uint256 postId) external payable {
        require(postId > 0 && postId <= postCount, "Invalid post");
        require(!posts[postId].deleted, "Post deleted");
        require(msg.value >= tipAmount, "Insufficient tip");
        require(!hasTipped[msg.sender][postId], "Already tipped");
        hasTipped[msg.sender][postId] = true;
        posts[postId].tipAmount += msg.value;
        profiles[posts[postId].author].totalTipsEarned += msg.value;
        payable(posts[postId].author).transfer(msg.value);
        emit Tipped(postId, msg.sender, msg.value);
    }

    function deletePost(uint256 postId) external {
        require(posts[postId].author == msg.sender, "Not author");
        posts[postId].deleted = true;
    }
}
