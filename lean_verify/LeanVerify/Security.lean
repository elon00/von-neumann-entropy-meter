import LeanVerify.Invariants
namespace LeanVerify
theorem von_neumann_entropy_meter_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : von_neumann_entropy_meterMint st amt val = none := by
  simp [von_neumann_entropy_meterMint, hLock]

theorem von_neumann_entropy_meter_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * von_neumann_entropy_meterUnitCostWei) : von_neumann_entropy_meterMint st amt val = none := by
  unfold von_neumann_entropy_meterMint
  simp [Nat.not_le_of_lt hUnder]

theorem von_neumann_entropy_meter_zero_owner_rejected (st : ContractState) :
    von_neumann_entropy_meterAcceptOwner st 0 = none := by
  simp [von_neumann_entropy_meterAcceptOwner]
end LeanVerify
