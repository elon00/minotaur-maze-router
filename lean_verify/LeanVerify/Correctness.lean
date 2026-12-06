import LeanVerify.Security
namespace LeanVerify
theorem minotaur_maze_router_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : minotaur_maze_routerMint st amt val = some st') :
    st'.totalSupply <= minotaur_maze_routerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold minotaur_maze_routerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem minotaur_maze_router_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : minotaur_maze_routerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold minotaur_maze_routerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
