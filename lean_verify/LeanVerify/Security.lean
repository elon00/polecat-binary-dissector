import LeanVerify.Invariants
namespace LeanVerify
theorem polecat_binary_dissector_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : polecat_binary_dissectorMint st amt val = none := by
  simp [polecat_binary_dissectorMint, hLock]

theorem polecat_binary_dissector_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * polecat_binary_dissectorUnitCostWei) : polecat_binary_dissectorMint st amt val = none := by
  unfold polecat_binary_dissectorMint
  simp [Nat.not_le_of_lt hUnder]

theorem polecat_binary_dissector_zero_owner_rejected (st : ContractState) :
    polecat_binary_dissectorAcceptOwner st 0 = none := by
  simp [polecat_binary_dissectorAcceptOwner]
end LeanVerify
