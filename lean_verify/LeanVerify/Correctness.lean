import LeanVerify.Security
namespace LeanVerify
theorem picus_woodpecker_fuzzer_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : picus_woodpecker_fuzzerMint st amt val = some st') :
    st'.totalSupply <= picus_woodpecker_fuzzerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold picus_woodpecker_fuzzerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem picus_woodpecker_fuzzer_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : picus_woodpecker_fuzzerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold picus_woodpecker_fuzzerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
