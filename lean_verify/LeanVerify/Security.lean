import LeanVerify.Invariants
namespace LeanVerify
theorem anvilx_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : anvilx_runMint st amt val = none := by
  simp [anvilx_runMint, hLock]

theorem anvilx_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * anvilx_runUnitCostWei) : anvilx_runMint st amt val = none := by
  unfold anvilx_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem anvilx_run_zero_owner_rejected (st : ContractState) :
    anvilx_runAcceptOwner st 0 = none := by
  simp [anvilx_runAcceptOwner]
end LeanVerify
