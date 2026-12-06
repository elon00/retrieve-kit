import LeanVerify.Correctness
namespace LeanVerify
def retrieve_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (retrieve_kitMint retrieve_kitInit 2 (2 * retrieve_kitUnitCostWei)).isSome = true := by decide
example : retrieve_kitMint { retrieve_kitInit with locked := 2 } 1 retrieve_kitUnitCostWei = none := by decide
example : retrieve_kitAcceptOwner retrieve_kitInit 0 = none := by decide
end LeanVerify
