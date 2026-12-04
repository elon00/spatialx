import LeanVerify.Transitions
namespace LeanVerify
def spatialxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= spatialxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
