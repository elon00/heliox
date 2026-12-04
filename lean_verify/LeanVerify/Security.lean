import LeanVerify.Invariants
namespace LeanVerify
theorem heliox_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : helioxMint st amt val = none := by
  simp [helioxMint, hLock]

theorem heliox_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * helioxUnitCostWei) : helioxMint st amt val = none := by
  unfold helioxMint
  simp [Nat.not_le_of_lt hUnder]

theorem heliox_zero_owner_rejected (st : ContractState) :
    helioxAcceptOwner st 0 = none := by
  simp [helioxAcceptOwner]
end LeanVerify
