import LeanVerify.Invariants
namespace LeanVerify
theorem axion_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : axionMint st amt val = none := by
  simp [axionMint, hLock]

theorem axion_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * axionUnitCostWei) : axionMint st amt val = none := by
  unfold axionMint
  simp [Nat.not_le_of_lt hUnder]

theorem axion_zero_owner_rejected (st : ContractState) :
    axionAcceptOwner st 0 = none := by
  simp [axionAcceptOwner]
end LeanVerify
