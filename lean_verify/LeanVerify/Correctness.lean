import LeanVerify.Security
namespace LeanVerify
theorem dram_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : dramMint st amt val = some st') :
    st'.totalSupply <= dramMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold dramMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem dram_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : dramMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold dramMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
