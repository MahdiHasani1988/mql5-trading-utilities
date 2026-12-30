#property strict
#include "../include/TradingUtils.mqh"

void OnStart()
{
   const string symbol = _Symbol;
   const double pip_size = TU_PipSize(symbol);
   const double rr = TU_RewardRisk(1.10000, 1.09800, 1.10400);
   const double risk_money = 50.0;
   const double stop_distance = 200.0 * SymbolInfoDouble(symbol, SYMBOL_POINT);
   const double volume = TU_RiskVolume(symbol, risk_money, stop_distance);

   PrintFormat("Symbol=%s pip_size=%g RR=%.2f risk_volume=%.2f",
               symbol, pip_size, rr, volume);
}
