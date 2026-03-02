// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@chainlink/contracts/src/v0.8/interfaces/AggregatorV3Interface.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract PriceConsumer is Ownable {
    mapping(string => address) public priceFeeds;

    constructor() Ownable(msg.sender) {
        // Default: ETH/USD on Sepolia
        priceFeeds["ETH"] = 0x694AA1769357215DE4FAC081bf1f309aDC325306;
    }

    function addFeed(string memory _symbol, address _feedAddress) external onlyOwner {
        priceFeeds[_symbol] = _feedAddress;
    }

    /**
     * @dev Returns the latest price with safety checks
     */
    function getLatestPrice(string memory _symbol) public view returns (int256) {
        address feedAddr = priceFeeds[_symbol];
        require(feedAddr != address(0), "Feed not found");

        AggregatorV3Interface priceFeed = AggregatorV3Interface(feedAddr);
        (
            uint80 roundID,
            int256 price,
            uint256 startedAt,
            uint256 timeStamp,
            uint80 answeredInRound
        ) = priceFeed.latestRoundData();

        require(price > 0, "Negative price");
        require(timeStamp != 0, "Round not complete");
        require(answeredInRound >= roundID, "Stale price");

        return price;
    }
}
