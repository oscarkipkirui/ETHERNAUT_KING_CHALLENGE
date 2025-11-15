# King — Notes

## 📝 Summary

This document explains the key concepts behind the King exploit, why the refund mechanic is vulnerable, and what happens during the hack execution.

---

## 🧠 Understanding the Core Bug

The King contract forces the previous king to receive ETH every time a new king is crowned:

```solidity
(bool sent, ) = king.call{value: msg.value}("");
require(sent);

Problems with this design:

call() forwards all gas, and if the receiver reverts, the transaction fails.

If the previous king is a contract without a payable fallback, it cannot receive ETH.

This makes the King game lockable.

So the viable attack strategy is:

Become king by paying the prize.

Ensure your contract cannot receive ETH → forcing future calls to revert.

The King contract becomes permanently locked.
```
