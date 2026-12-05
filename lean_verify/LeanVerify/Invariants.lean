import LeanVerify.Transitions
namespace LeanVerify
def mythrilx_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= mythrilx_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
