import LeanVerify.Transitions
namespace LeanVerify
def ethmumbai_l2_state_sync_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ethmumbai_l2_state_sync_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
