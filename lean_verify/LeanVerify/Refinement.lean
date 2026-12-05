import LeanVerify.Correctness
namespace LeanVerify
def torrxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (torrxMint torrxInit 2 (2 * torrxUnitCostWei)).isSome = true := by decide
example : torrxMint { torrxInit with locked := 2 } 1 torrxUnitCostWei = none := by decide
example : torrxAcceptOwner torrxInit 0 = none := by decide
end LeanVerify
