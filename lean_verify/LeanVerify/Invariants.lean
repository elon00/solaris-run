import LeanVerify.Transitions
namespace LeanVerify
def solaris_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= solaris_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
