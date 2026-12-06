-- Grounded in world-religions-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def world_religions_aiUnitCostWei : Nat := 1
def world_religions_aiMaxCap : Nat := 10000
def world_religions_aiDecimals : Nat := 9
inductive WorldReligionsAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
