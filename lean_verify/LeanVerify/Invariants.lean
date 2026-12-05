import LeanVerify.Transitions
namespace LeanVerify
def convictx_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= convictx_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
