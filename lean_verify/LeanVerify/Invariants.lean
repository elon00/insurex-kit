import LeanVerify.Transitions
namespace LeanVerify
def insurex_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= insurex_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
