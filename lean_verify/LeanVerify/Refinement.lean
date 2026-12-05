import LeanVerify.Correctness
namespace LeanVerify
def anvilx_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (anvilx_runMint anvilx_runInit 2 (2 * anvilx_runUnitCostWei)).isSome = true := by decide
example : anvilx_runMint { anvilx_runInit with locked := 2 } 1 anvilx_runUnitCostWei = none := by decide
example : anvilx_runAcceptOwner anvilx_runInit 0 = none := by decide
end LeanVerify
