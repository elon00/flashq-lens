import LeanVerify.Transitions
namespace LeanVerify
def flashq_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= flashq_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
