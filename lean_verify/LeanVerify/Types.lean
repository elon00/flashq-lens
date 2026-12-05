-- Grounded in flashq-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def flashq_lensUnitCostWei : Nat := 100000
def flashq_lensMaxCap : Nat := 10000
def flashq_lensDecimals : Nat := 18
inductive FlashqLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
