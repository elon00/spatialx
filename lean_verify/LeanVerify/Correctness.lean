import LeanVerify.Security
namespace LeanVerify
theorem spatialx_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : spatialxMint st amt val = some st') :
    st'.totalSupply <= spatialxMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold spatialxMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem spatialx_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : spatialxMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold spatialxMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
