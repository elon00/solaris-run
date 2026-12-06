import LeanVerify.Correctness
namespace LeanVerify
def solaris_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (solaris_runMint solaris_runInit 2 (2 * solaris_runUnitCostWei)).isSome = true := by decide
example : solaris_runMint { solaris_runInit with locked := 2 } 1 solaris_runUnitCostWei = none := by decide
example : solaris_runAcceptOwner solaris_runInit 0 = none := by decide
end LeanVerify
