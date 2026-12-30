<div align="center">

<img src="assets/logo.svg" width="112" alt="MQL5 Trading Utilities logo">

# MQL5 Trading Utilities

**A compact, header-only collection of reusable calculation helpers for MetaTrader 5.**

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Platform](https://img.shields.io/badge/Platform-MetaTrader%205-1f6feb.svg)](https://www.metatrader5.com/)

</div>

## Features

- `TU_PipSize`: pip size for common FX digit conventions.
- `TU_RiskVolume`: estimate lot volume from account-currency risk and stop distance using broker symbol properties.
- `TU_RewardRisk`: calculate absolute reward/risk ratio.
- `TU_PriceDistanceToPips`: convert price distance to pips.
- No order placement, trade management, network access, or external dependencies.

## Installation

Copy `include/TradingUtils.mqh` into your MQL5 project's include directory. For example:

```text
MQL5/
└── Include/
    └── TradingUtils.mqh
```

Then include it in an EA or script:

```mql5
#include <TradingUtils.mqh>
```

## Example

See [`examples/TradingUtilsExample.mq5`](examples/TradingUtilsExample.mq5).

```mql5
double pip = TU_PipSize(_Symbol);
double rr = TU_RewardRisk(1.10000, 1.09800, 1.10400);
double volume = TU_RiskVolume(_Symbol, 50.0, 0.00200);
```

The numbers above are illustrative only. Price precision and tick specifications vary by symbol and broker.

## Risk calculation limitations

`TU_RiskVolume` uses `SYMBOL_TRADE_TICK_SIZE`, `SYMBOL_TRADE_TICK_VALUE_LOSS`, `SYMBOL_VOLUME_MIN`, `SYMBOL_VOLUME_MAX`, and `SYMBOL_VOLUME_STEP`.

It estimates price-movement loss and does **not** include commissions, swaps, slippage, gaps, conversion-rate changes, or execution risk. Broker-provided symbol properties can be incomplete or unusual. Validate results against the target broker and a demo account before live use.

The pip helper implements a common FX convention (10 points for 3/5-digit quotes). It is not a universal definition for metals, indices, futures, or CFDs.

## Validation

This source has not been compiled by MetaEditor in the build environment. Compile the example locally and follow [docs/TESTING.md](docs/TESTING.md) before relying on it.

## Contributing and security

See [CONTRIBUTING.md](CONTRIBUTING.md) and [SECURITY.md](SECURITY.md). Do not publish broker credentials, account identifiers, or private trading history.

## License

MIT. See [LICENSE](LICENSE).
