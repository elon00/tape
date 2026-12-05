import LeanVerify.Transitions
namespace LeanVerify
def tapeSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tapeMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
