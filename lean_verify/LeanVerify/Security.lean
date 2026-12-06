import LeanVerify.Invariants
namespace LeanVerify
theorem minotaur_maze_router_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : minotaur_maze_routerMint st amt val = none := by
  simp [minotaur_maze_routerMint, hLock]

theorem minotaur_maze_router_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * minotaur_maze_routerUnitCostWei) : minotaur_maze_routerMint st amt val = none := by
  unfold minotaur_maze_routerMint
  simp [Nat.not_le_of_lt hUnder]

theorem minotaur_maze_router_zero_owner_rejected (st : ContractState) :
    minotaur_maze_routerAcceptOwner st 0 = none := by
  simp [minotaur_maze_routerAcceptOwner]
end LeanVerify
