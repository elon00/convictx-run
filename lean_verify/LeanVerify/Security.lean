import LeanVerify.Invariants
namespace LeanVerify
theorem convictx_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : convictx_runMint st amt val = none := by
  simp [convictx_runMint, hLock]

theorem convictx_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * convictx_runUnitCostWei) : convictx_runMint st amt val = none := by
  unfold convictx_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem convictx_run_zero_owner_rejected (st : ContractState) :
    convictx_runAcceptOwner st 0 = none := by
  simp [convictx_runAcceptOwner]
end LeanVerify
