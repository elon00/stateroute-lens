import LeanVerify.Correctness
namespace LeanVerify
def stateroute_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (stateroute_lensMint stateroute_lensInit 2 (2 * stateroute_lensUnitCostWei)).isSome = true := by decide
example : stateroute_lensMint { stateroute_lensInit with locked := 2 } 1 stateroute_lensUnitCostWei = none := by decide
example : stateroute_lensAcceptOwner stateroute_lensInit 0 = none := by decide
end LeanVerify
