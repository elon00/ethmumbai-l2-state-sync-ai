import LeanVerify.Invariants
namespace LeanVerify
theorem ethmumbai_l2_state_sync_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ethmumbai_l2_state_sync_aiMint st amt val = none := by
  simp [ethmumbai_l2_state_sync_aiMint, hLock]

theorem ethmumbai_l2_state_sync_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ethmumbai_l2_state_sync_aiUnitCostWei) : ethmumbai_l2_state_sync_aiMint st amt val = none := by
  unfold ethmumbai_l2_state_sync_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem ethmumbai_l2_state_sync_ai_zero_owner_rejected (st : ContractState) :
    ethmumbai_l2_state_sync_aiAcceptOwner st 0 = none := by
  simp [ethmumbai_l2_state_sync_aiAcceptOwner]
end LeanVerify
