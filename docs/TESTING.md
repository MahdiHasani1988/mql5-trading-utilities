# Testing in MetaTrader 5

This repository does not include a MetaEditor compiler or a broker simulator. The maintainer must validate the library locally.

1. Copy `include/TradingUtils.mqh` into `MQL5/Include/TradingUtils/`.
2. Copy `examples/TradingUtilsExample.mq5` into `MQL5/Scripts/`.
3. Update the include to `#include <TradingUtils/TradingUtils.mqh>`.
4. Compile in MetaEditor and resolve any compiler diagnostics.
5. Run on a demo account and inspect the Experts log.
6. Compare `TU_RiskVolume` with a manually calculated loss estimate using the symbol's tick size, tick value, contract specification, and volume step.

Test at least:
- 5-digit and 3-digit FX symbols.
- 2-digit and 3-digit metals, where broker conventions differ.
- Symbols with non-FX tick sizes and contract specifications.
- Minimum/maximum volume boundaries and unusual volume steps.
- Long and short examples with the same absolute stop distance.

The helper estimates price-movement loss only. It does not model commission, swap, slippage, gaps, currency conversion changes, or execution failures.
