import LeanVerify.Transitions
namespace LeanVerify
def latticeSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= latticeMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
