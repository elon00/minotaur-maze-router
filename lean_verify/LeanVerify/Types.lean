-- Grounded in minotaur-maze-router (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def minotaur_maze_routerUnitCostWei : Nat := 100000
def minotaur_maze_routerMaxCap : Nat := 10000
def minotaur_maze_routerDecimals : Nat := 18
inductive MinotaurMazeRouterErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
