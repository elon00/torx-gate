import LeanVerify.Transitions
namespace LeanVerify
def torx_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= torx_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
