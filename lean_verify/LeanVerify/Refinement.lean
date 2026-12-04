import LeanVerify.Correctness
namespace LeanVerify
def axionInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (axionMint axionInit 2 (2 * axionUnitCostWei)).isSome = true := by decide
example : axionMint { axionInit with locked := 2 } 1 axionUnitCostWei = none := by decide
example : axionAcceptOwner axionInit 0 = none := by decide
end LeanVerify
