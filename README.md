# Chainlink Price Oracle

This repository provides a standardized way to fetch real-time, tamper-proof asset prices from the Chainlink Network. 

### Features
* **Multi-Asset Support:** easily switch between BTC, ETH, and Stablecoin feeds.
* **Safety Checks:** Includes logic to detect stale prices and negative values.
* **Decimal Normalization:** Automatically handles different token decimal counts for DeFi calculations.
* **Flat Structure:** Ready for immediate deployment to Ethereum, Polygon, or Base.

### Implementation
1. Locate the Price Feed address for your specific network from Chainlink docs.
2. Pass the address into the `getLatestPrice` function.
3. Use the returned value for liquidations, minting, or trading logic.
