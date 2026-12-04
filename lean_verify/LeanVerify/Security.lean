import LeanVerify.Invariants
namespace LeanVerify
theorem ghostx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ghostxMint st amt val = none := by
  simp [ghostxMint, hLock]

theorem ghostx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ghostxUnitCostWei) : ghostxMint st amt val = none := by
  unfold ghostxMint
  simp [Nat.not_le_of_lt hUnder]

theorem ghostx_zero_owner_rejected (st : ContractState) :
    ghostxAcceptOwner st 0 = none := by
  simp [ghostxAcceptOwner]
end LeanVerify
