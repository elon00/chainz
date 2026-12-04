import LeanVerify.Transitions
namespace LeanVerify
def chainzSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= chainzMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
