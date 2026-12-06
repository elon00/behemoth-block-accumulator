import LeanVerify.Security
namespace LeanVerify
theorem behemoth_block_accumulator_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : behemoth_block_accumulatorMint st amt val = some st') :
    st'.totalSupply <= behemoth_block_accumulatorMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold behemoth_block_accumulatorMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem behemoth_block_accumulator_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : behemoth_block_accumulatorMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold behemoth_block_accumulatorMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
