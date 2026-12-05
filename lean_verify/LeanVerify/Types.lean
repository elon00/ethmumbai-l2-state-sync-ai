-- Grounded in ethmumbai-l2-state-sync-ai (contracts/EMSYNCProtocol.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def ethmumbai_l2_state_sync_aiUnitCostWei : Nat := 100000
def ethmumbai_l2_state_sync_aiMaxCap : Nat := 10000
def ethmumbai_l2_state_sync_aiDecimals : Nat := 9
inductive EthmumbaiL2StateSyncAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
