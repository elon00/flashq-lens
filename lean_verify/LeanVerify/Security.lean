import LeanVerify.Invariants
namespace LeanVerify
theorem flashq_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : flashq_lensMint st amt val = none := by
  simp [flashq_lensMint, hLock]

theorem flashq_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * flashq_lensUnitCostWei) : flashq_lensMint st amt val = none := by
  unfold flashq_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem flashq_lens_zero_owner_rejected (st : ContractState) :
    flashq_lensAcceptOwner st 0 = none := by
  simp [flashq_lensAcceptOwner]
end LeanVerify
