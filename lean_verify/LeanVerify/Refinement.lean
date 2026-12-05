import LeanVerify.Correctness
namespace LeanVerify
def ethmumbai_l2_state_sync_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ethmumbai_l2_state_sync_aiMint ethmumbai_l2_state_sync_aiInit 2 (2 * ethmumbai_l2_state_sync_aiUnitCostWei)).isSome = true := by decide
example : ethmumbai_l2_state_sync_aiMint { ethmumbai_l2_state_sync_aiInit with locked := 2 } 1 ethmumbai_l2_state_sync_aiUnitCostWei = none := by decide
example : ethmumbai_l2_state_sync_aiAcceptOwner ethmumbai_l2_state_sync_aiInit 0 = none := by decide
end LeanVerify
