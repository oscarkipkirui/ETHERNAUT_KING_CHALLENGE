# King — Ethernaut Challenge

## 📝 Description

This level revolves around a simple “King of the Hill” contract.  
Whoever sends more ETH than the current prize becomes the new king.  
But the catch: **when a new king enters, the contract tries to send ETH back to the old king**.

If that refund fails → the whole transaction reverts.  
This is the weakness we exploit.

---

## 🧠 Understanding the Vulnerability

The `King` contract uses:

```solidity
(king).call{value: msg.value}("");

If the previous king is a contract without a payable fallback, the refund fails.
This makes the contract FOREVER LOCKED, because no new king can be crowned.

So the trick is simple:

✔ Become king
✔ Block future refunds by refusing to accept ETH
✔ Break the game

🛠️ Hack Contract

We deploy our own malicious contract:

It sends enough ETH to become the new king.

It intentionally has no payable fallback, so receiving ETH reverts.

Once we are king, the level becomes unsolvable for anyone else.

The constructor sends the required prize to the vulnerable contract.
After deployment → we permanently lock the level.
```
