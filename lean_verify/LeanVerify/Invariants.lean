import LeanVerify.Transitions
namespace LeanVerify
def plonky_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= plonky_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
