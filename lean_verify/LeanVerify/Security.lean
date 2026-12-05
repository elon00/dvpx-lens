import LeanVerify.Invariants
namespace LeanVerify
theorem dvpx_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : dvpx_lensMint st amt val = none := by
  simp [dvpx_lensMint, hLock]

theorem dvpx_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * dvpx_lensUnitCostWei) : dvpx_lensMint st amt val = none := by
  unfold dvpx_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem dvpx_lens_zero_owner_rejected (st : ContractState) :
    dvpx_lensAcceptOwner st 0 = none := by
  simp [dvpx_lensAcceptOwner]
end LeanVerify
