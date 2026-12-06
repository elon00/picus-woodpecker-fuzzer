import LeanVerify.Transitions
namespace LeanVerify
def picus_woodpecker_fuzzerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= picus_woodpecker_fuzzerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
