import LeanVerify.Transitions
namespace LeanVerify
def delphi_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= delphi_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
