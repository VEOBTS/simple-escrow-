## Escrow on Sui
What is Escrow?
Escrow is a trust mechanism where funds are held by a neutral third party until transaction conditions are met. In traditional systems, banks or escrow companies provide this service. On blockchain, smart contracts automate the entire process trustlessly.

## in this smart contract 

Buyer creates escrow by depositing funds (any token type) with seller's address into a shared object. Funds locked as Balance<T> for space efficiency, can't be touched by either party directly. Buyer releases payment to seller when goods/services delivered, or seller refunds to buyer if deal falls through. Permission checks ensure only buyer can release, only seller can refund. Completion flag prevents double-spending and events log every action for transparency.