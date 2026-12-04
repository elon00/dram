import LeanVerify.Correctness
namespace LeanVerify
def dramInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (dramMint dramInit 2 (2 * dramUnitCostWei)).isSome = true := by decide
example : dramMint { dramInit with locked := 2 } 1 dramUnitCostWei = none := by decide
example : dramAcceptOwner dramInit 0 = none := by decide
end LeanVerify
