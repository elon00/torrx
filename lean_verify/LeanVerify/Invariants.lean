import LeanVerify.Transitions
namespace LeanVerify
def torrxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= torrxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
