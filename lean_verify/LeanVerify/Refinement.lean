import LeanVerify.Correctness
namespace LeanVerify
def bloomInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bloomMint bloomInit 2 (2 * bloomUnitCostWei)).isSome = true := by decide
example : bloomMint { bloomInit with locked := 2 } 1 bloomUnitCostWei = none := by decide
example : bloomAcceptOwner bloomInit 0 = none := by decide
end LeanVerify
