import LeanVerify.Invariants
namespace LeanVerify
theorem stateroute_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : stateroute_lensMint st amt val = none := by
  simp [stateroute_lensMint, hLock]

theorem stateroute_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * stateroute_lensUnitCostWei) : stateroute_lensMint st amt val = none := by
  unfold stateroute_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem stateroute_lens_zero_owner_rejected (st : ContractState) :
    stateroute_lensAcceptOwner st 0 = none := by
  simp [stateroute_lensAcceptOwner]
end LeanVerify
