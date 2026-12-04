import LeanVerify.Transitions
namespace LeanVerify
def helioxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= helioxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
