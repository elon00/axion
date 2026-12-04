import LeanVerify.Transitions
namespace LeanVerify
def axionSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= axionMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
