import LeanVerify.Correctness
namespace LeanVerify
def helioxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (helioxMint helioxInit 2 (2 * helioxUnitCostWei)).isSome = true := by decide
example : helioxMint { helioxInit with locked := 2 } 1 helioxUnitCostWei = none := by decide
example : helioxAcceptOwner helioxInit 0 = none := by decide
end LeanVerify
