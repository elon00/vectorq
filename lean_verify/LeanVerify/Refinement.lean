import LeanVerify.Correctness
namespace LeanVerify
def vectorqInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (vectorqMint vectorqInit 2 (2 * vectorqUnitCostWei)).isSome = true := by decide
example : vectorqMint { vectorqInit with locked := 2 } 1 vectorqUnitCostWei = none := by decide
example : vectorqAcceptOwner vectorqInit 0 = none := by decide
end LeanVerify
