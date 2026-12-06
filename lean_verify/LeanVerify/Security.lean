import LeanVerify.Invariants
namespace LeanVerify
theorem solaris_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : solaris_runMint st amt val = none := by
  simp [solaris_runMint, hLock]

theorem solaris_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * solaris_runUnitCostWei) : solaris_runMint st amt val = none := by
  unfold solaris_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem solaris_run_zero_owner_rejected (st : ContractState) :
    solaris_runAcceptOwner st 0 = none := by
  simp [solaris_runAcceptOwner]
end LeanVerify
