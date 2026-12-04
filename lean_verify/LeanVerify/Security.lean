import LeanVerify.Invariants
namespace LeanVerify
theorem torrx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : torrxMint st amt val = none := by
  simp [torrxMint, hLock]

theorem torrx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * torrxUnitCostWei) : torrxMint st amt val = none := by
  unfold torrxMint
  simp [Nat.not_le_of_lt hUnder]

theorem torrx_zero_owner_rejected (st : ContractState) :
    torrxAcceptOwner st 0 = none := by
  simp [torrxAcceptOwner]
end LeanVerify
