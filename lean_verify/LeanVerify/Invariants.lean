import LeanVerify.Transitions
namespace LeanVerify
def polecat_binary_dissectorSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= polecat_binary_dissectorMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
