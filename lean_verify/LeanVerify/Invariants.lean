import LeanVerify.Transitions
namespace LeanVerify
def bloomSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bloomMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
