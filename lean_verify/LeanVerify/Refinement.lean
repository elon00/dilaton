import LeanVerify.Correctness
namespace LeanVerify
def dilatonInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (dilatonMint dilatonInit 2 (2 * dilatonUnitCostWei)).isSome = true := by decide
example : dilatonMint { dilatonInit with locked := 2 } 1 dilatonUnitCostWei = none := by decide
example : dilatonAcceptOwner dilatonInit 0 = none := by decide
end LeanVerify
