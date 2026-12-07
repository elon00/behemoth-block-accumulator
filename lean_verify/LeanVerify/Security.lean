import LeanVerify.Invariants
namespace LeanVerify
theorem behemoth_block_accumulator_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : behemoth_block_accumulatorMint st amt val = none := by
  simp [behemoth_block_accumulatorMint, hLock]

theorem behemoth_block_accumulator_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * behemoth_block_accumulatorUnitCostWei) : behemoth_block_accumulatorMint st amt val = none := by
  unfold behemoth_block_accumulatorMint
  simp [Nat.not_le_of_lt hUnder]

theorem behemoth_block_accumulator_zero_owner_rejected (st : ContractState) :
    behemoth_block_accumulatorAcceptOwner st 0 = none := by
  simp [behemoth_block_accumulatorAcceptOwner]
end LeanVerify
