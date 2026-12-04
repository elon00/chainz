import LeanVerify.Invariants
namespace LeanVerify
theorem chainz_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : chainzMint st amt val = none := by
  simp [chainzMint, hLock]

theorem chainz_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * chainzUnitCostWei) : chainzMint st amt val = none := by
  unfold chainzMint
  simp [Nat.not_le_of_lt hUnder]

theorem chainz_zero_owner_rejected (st : ContractState) :
    chainzAcceptOwner st 0 = none := by
  simp [chainzAcceptOwner]
end LeanVerify
