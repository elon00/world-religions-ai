import LeanVerify.Correctness
namespace LeanVerify
def world_religions_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (world_religions_aiMint world_religions_aiInit 2 (2 * world_religions_aiUnitCostWei)).isSome = true := by decide
example : world_religions_aiMint { world_religions_aiInit with locked := 2 } 1 world_religions_aiUnitCostWei = none := by decide
example : world_religions_aiAcceptOwner world_religions_aiInit 0 = none := by decide
end LeanVerify
