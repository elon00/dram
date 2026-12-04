import LeanVerify.Transitions
namespace LeanVerify
def dramSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= dramMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
