import LeanVerify.Correctness
namespace LeanVerify
def ghostxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ghostxMint ghostxInit 2 (2 * ghostxUnitCostWei)).isSome = true := by decide
example : ghostxMint { ghostxInit with locked := 2 } 1 ghostxUnitCostWei = none := by decide
example : ghostxAcceptOwner ghostxInit 0 = none := by decide
end LeanVerify
