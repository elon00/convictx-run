import LeanVerify.Correctness
namespace LeanVerify
def convictx_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (convictx_runMint convictx_runInit 2 (2 * convictx_runUnitCostWei)).isSome = true := by decide
example : convictx_runMint { convictx_runInit with locked := 2 } 1 convictx_runUnitCostWei = none := by decide
example : convictx_runAcceptOwner convictx_runInit 0 = none := by decide
end LeanVerify
