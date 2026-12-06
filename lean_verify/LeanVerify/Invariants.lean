import LeanVerify.Transitions
namespace LeanVerify
def clupea_schooling_nodesSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= clupea_schooling_nodesMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
