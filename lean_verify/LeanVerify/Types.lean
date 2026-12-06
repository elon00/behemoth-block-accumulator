-- Grounded in behemoth-block-accumulator (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def behemoth_block_accumulatorUnitCostWei : Nat := 100000
def behemoth_block_accumulatorMaxCap : Nat := 10000
def behemoth_block_accumulatorDecimals : Nat := 18
inductive BehemothBlockAccumulatorErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
