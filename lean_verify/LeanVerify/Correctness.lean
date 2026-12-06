import LeanVerify.Security
namespace LeanVerify
theorem von_neumann_entropy_meter_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : von_neumann_entropy_meterMint st amt val = some st') :
    st'.totalSupply <= von_neumann_entropy_meterMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold von_neumann_entropy_meterMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem von_neumann_entropy_meter_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : von_neumann_entropy_meterMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold von_neumann_entropy_meterMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
