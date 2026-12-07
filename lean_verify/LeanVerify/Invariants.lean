import LeanVerify.Transitions
namespace LeanVerify
def behemoth_block_accumulatorSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= behemoth_block_accumulatorMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
