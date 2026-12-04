import LeanVerify.Invariants
namespace LeanVerify
theorem plattr_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : plattrMint st amt val = none := by
  simp [plattrMint, hLock]

theorem plattr_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * plattrUnitCostWei) : plattrMint st amt val = none := by
  unfold plattrMint
  simp [Nat.not_le_of_lt hUnder]

theorem plattr_zero_owner_rejected (st : ContractState) :
    plattrAcceptOwner st 0 = none := by
  simp [plattrAcceptOwner]
end LeanVerify
