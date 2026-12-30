#ifndef TRADING_UTILS_MQH
#define TRADING_UTILS_MQH

// Returns the pip size for the current symbol (5/3-digit FX symbols use 10 points).
double TU_PipSize(const string symbol)
{
   const int digits = (int)SymbolInfoInteger(symbol, SYMBOL_DIGITS);
   const double point = SymbolInfoDouble(symbol, SYMBOL_POINT);
   if(point <= 0.0) return 0.0;
   return ((digits == 3 || digits == 5) ? 10.0 : 1.0) * point;
}

// Calculates volume from account-currency risk and stop distance in price units.
// Uses tick size/value and rounds DOWN to the broker's volume step.
double TU_RiskVolume(const string symbol,
                     const double risk_money,
                     const double stop_distance_price)
{
   if(risk_money <= 0.0 || stop_distance_price <= 0.0) return 0.0;

   const double tick_size = SymbolInfoDouble(symbol, SYMBOL_TRADE_TICK_SIZE);
   const double tick_value = SymbolInfoDouble(symbol, SYMBOL_TRADE_TICK_VALUE_LOSS);
   const double min_volume = SymbolInfoDouble(symbol, SYMBOL_VOLUME_MIN);
   const double max_volume = SymbolInfoDouble(symbol, SYMBOL_VOLUME_MAX);
   const double step = SymbolInfoDouble(symbol, SYMBOL_VOLUME_STEP);

   if(tick_size <= 0.0 || tick_value <= 0.0 || step <= 0.0) return 0.0;

   const double loss_per_lot = (stop_distance_price / tick_size) * tick_value;
   if(loss_per_lot <= 0.0) return 0.0;

   double volume = risk_money / loss_per_lot;
   volume = MathFloor(volume / step) * step;
   volume = MathMin(volume, max_volume);
   if(volume < min_volume) return 0.0;

   int precision = 0;
   double scaled = step;
   while(precision < 8 && MathAbs(scaled - MathRound(scaled)) > 1e-8)
   {
      scaled *= 10.0;
      precision++;
   }
   return NormalizeDouble(volume, precision);
}

// Returns reward/risk ratio from entry, stop-loss and take-profit prices.
double TU_RewardRisk(const double entry,
                     const double stop_loss,
                     const double take_profit)
{
   const double risk = MathAbs(entry - stop_loss);
   if(risk <= 0.0) return 0.0;
   return MathAbs(take_profit - entry) / risk;
}

// Converts a distance in price units to pips.
double TU_PriceDistanceToPips(const string symbol, const double distance)
{
   const double pip = TU_PipSize(symbol);
   if(pip <= 0.0) return 0.0;
   return MathAbs(distance) / pip;
}

#endif // TRADING_UTILS_MQH
