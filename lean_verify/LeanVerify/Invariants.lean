import LeanVerify.Transitions
namespace LeanVerify
def ghostxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ghostxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
