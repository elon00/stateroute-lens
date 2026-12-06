import LeanVerify.Transitions
namespace LeanVerify
def stateroute_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= stateroute_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
