import LeanVerify.Security
namespace LeanVerify
theorem clupea_schooling_nodes_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : clupea_schooling_nodesMint st amt val = some st') :
    st'.totalSupply <= clupea_schooling_nodesMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold clupea_schooling_nodesMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem clupea_schooling_nodes_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : clupea_schooling_nodesMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold clupea_schooling_nodesMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
