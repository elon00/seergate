import LeanVerify.Transitions
namespace LeanVerify
def seergateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= seergateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
