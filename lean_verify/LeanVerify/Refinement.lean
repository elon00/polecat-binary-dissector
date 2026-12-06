import LeanVerify.Correctness
namespace LeanVerify
def polecat_binary_dissectorInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (polecat_binary_dissectorMint polecat_binary_dissectorInit 2 (2 * polecat_binary_dissectorUnitCostWei)).isSome = true := by decide
example : polecat_binary_dissectorMint { polecat_binary_dissectorInit with locked := 2 } 1 polecat_binary_dissectorUnitCostWei = none := by decide
example : polecat_binary_dissectorAcceptOwner polecat_binary_dissectorInit 0 = none := by decide
end LeanVerify
