import LeanVerify.Transitions
namespace LeanVerify
def dvpx_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= dvpx_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
