import LeanVerify.Transitions
namespace LeanVerify
def plattrSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= plattrMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
