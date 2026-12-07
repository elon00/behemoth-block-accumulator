import LeanVerify.Correctness
namespace LeanVerify
def behemoth_block_accumulatorInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (behemoth_block_accumulatorMint behemoth_block_accumulatorInit 2 (2 * behemoth_block_accumulatorUnitCostWei)).isSome = true := by decide
example : behemoth_block_accumulatorMint { behemoth_block_accumulatorInit with locked := 2 } 1 behemoth_block_accumulatorUnitCostWei = none := by decide
example : behemoth_block_accumulatorAcceptOwner behemoth_block_accumulatorInit 0 = none := by decide
end LeanVerify
