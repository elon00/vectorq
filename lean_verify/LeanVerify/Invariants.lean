import LeanVerify.Transitions
namespace LeanVerify
def vectorqSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= vectorqMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
