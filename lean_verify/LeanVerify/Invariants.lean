import LeanVerify.Transitions
namespace LeanVerify
def von_neumann_entropy_meterSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= von_neumann_entropy_meterMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
