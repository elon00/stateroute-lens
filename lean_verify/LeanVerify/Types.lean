-- Grounded in stateroute-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def stateroute_lensUnitCostWei : Nat := 100000
def stateroute_lensMaxCap : Nat := 10000
def stateroute_lensDecimals : Nat := 18
inductive StaterouteLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
