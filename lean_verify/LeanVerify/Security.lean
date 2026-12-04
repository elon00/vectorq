import LeanVerify.Invariants
namespace LeanVerify
theorem vectorq_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : vectorqMint st amt val = none := by
  simp [vectorqMint, hLock]

theorem vectorq_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * vectorqUnitCostWei) : vectorqMint st amt val = none := by
  unfold vectorqMint
  simp [Nat.not_le_of_lt hUnder]

theorem vectorq_zero_owner_rejected (st : ContractState) :
    vectorqAcceptOwner st 0 = none := by
  simp [vectorqAcceptOwner]
end LeanVerify
