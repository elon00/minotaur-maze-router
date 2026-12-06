import LeanVerify.Transitions
namespace LeanVerify
def minotaur_maze_routerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= minotaur_maze_routerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
