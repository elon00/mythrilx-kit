import LeanVerify.Correctness
namespace LeanVerify
def mythrilx_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (mythrilx_kitMint mythrilx_kitInit 2 (2 * mythrilx_kitUnitCostWei)).isSome = true := by decide
example : mythrilx_kitMint { mythrilx_kitInit with locked := 2 } 1 mythrilx_kitUnitCostWei = none := by decide
example : mythrilx_kitAcceptOwner mythrilx_kitInit 0 = none := by decide
end LeanVerify
