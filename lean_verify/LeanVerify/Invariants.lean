import LeanVerify.Transitions
namespace LeanVerify
def retrieve_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= retrieve_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
