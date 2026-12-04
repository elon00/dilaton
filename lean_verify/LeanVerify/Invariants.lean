import LeanVerify.Transitions
namespace LeanVerify
def dilatonSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= dilatonMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
