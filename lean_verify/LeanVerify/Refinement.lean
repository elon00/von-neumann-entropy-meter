import LeanVerify.Correctness
namespace LeanVerify
def von_neumann_entropy_meterInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (von_neumann_entropy_meterMint von_neumann_entropy_meterInit 2 (2 * von_neumann_entropy_meterUnitCostWei)).isSome = true := by decide
example : von_neumann_entropy_meterMint { von_neumann_entropy_meterInit with locked := 2 } 1 von_neumann_entropy_meterUnitCostWei = none := by decide
example : von_neumann_entropy_meterAcceptOwner von_neumann_entropy_meterInit 0 = none := by decide
end LeanVerify
