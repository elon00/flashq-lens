import LeanVerify.Correctness
namespace LeanVerify
def flashq_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (flashq_lensMint flashq_lensInit 2 (2 * flashq_lensUnitCostWei)).isSome = true := by decide
example : flashq_lensMint { flashq_lensInit with locked := 2 } 1 flashq_lensUnitCostWei = none := by decide
example : flashq_lensAcceptOwner flashq_lensInit 0 = none := by decide
end LeanVerify
