import LeanVerify.Correctness
namespace LeanVerify
def minotaur_maze_routerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (minotaur_maze_routerMint minotaur_maze_routerInit 2 (2 * minotaur_maze_routerUnitCostWei)).isSome = true := by decide
example : minotaur_maze_routerMint { minotaur_maze_routerInit with locked := 2 } 1 minotaur_maze_routerUnitCostWei = none := by decide
example : minotaur_maze_routerAcceptOwner minotaur_maze_routerInit 0 = none := by decide
end LeanVerify
