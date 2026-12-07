-- Grounded in von-neumann-entropy-meter (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def von_neumann_entropy_meterUnitCostWei : Nat := 100000
def von_neumann_entropy_meterMaxCap : Nat := 10000
def von_neumann_entropy_meterDecimals : Nat := 18
inductive VonNeumannEntropyMeterErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
