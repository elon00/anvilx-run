import LeanVerify.Transitions
namespace LeanVerify
def anvilx_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= anvilx_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
