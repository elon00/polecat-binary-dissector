import LeanVerify.Security
namespace LeanVerify
theorem polecat_binary_dissector_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : polecat_binary_dissectorMint st amt val = some st') :
    st'.totalSupply <= polecat_binary_dissectorMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold polecat_binary_dissectorMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem polecat_binary_dissector_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : polecat_binary_dissectorMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold polecat_binary_dissectorMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
