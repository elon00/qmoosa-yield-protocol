import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_yield_protocolSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_yield_protocolMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
