import LeanVerify.Invariants
namespace LeanVerify
theorem dilaton_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : dilatonMint st amt val = none := by
  simp [dilatonMint, hLock]

theorem dilaton_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * dilatonUnitCostWei) : dilatonMint st amt val = none := by
  unfold dilatonMint
  simp [Nat.not_le_of_lt hUnder]

theorem dilaton_zero_owner_rejected (st : ContractState) :
    dilatonAcceptOwner st 0 = none := by
  simp [dilatonAcceptOwner]
end LeanVerify
