// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import "@chainlink/contracts/src/v0.8/interfaces/AggregatorV3Interface.sol";

contract pesoToETH {
    AggregatorV3Interface internal ethUsdFeed;
    AggregatorV3Interface internal usdPhpFeed;

    constructor() {
        ethUsdFeed = AggregatorV3Interface(
            0x694AA1769357215DE4FAC081bf1f309aDC325306
        );

        usdPhpFeed = AggregatorV3Interface(
            0x218231089Bebb2A31970c3b77E96eCfb3BA006D1  
        );
    }

    function getEthUsdPrice() public view returns (int256) {
        (, int256 price, , , ) = ethUsdFeed.latestRoundData();
        return price; 
    }

    function getUsdPhpPrice() public view returns (int256) {
        (, int256 price, , , ) = usdPhpFeed.latestRoundData();
        return price;
    }

    function computeUSDToETH(uint256 usdAmount) public view returns (int256) {
        int256 ethUsd = getEthUsdPrice();
        return int256(usdAmount) * 1e8 / ethUsd;  
    }

    function ethToPeso(uint256 ethAmount) public view returns (int256) {
        int256 ethUsd = getEthUsdPrice();
        int256 usdPhp = getUsdPhpPrice();
        int256 amountInPhp = int256(ethAmount) * ethUsd * usdPhp;
        return amountInPhp;
    }
}
