import LeanVerify.Transitions
namespace LeanVerify
def orbitaSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= orbitaMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
