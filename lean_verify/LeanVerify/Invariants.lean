import LeanVerify.Transitions
namespace LeanVerify
def world_religions_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= world_religions_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
