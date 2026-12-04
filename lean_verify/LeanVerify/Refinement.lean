import LeanVerify.Correctness
namespace LeanVerify
def chainzInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (chainzMint chainzInit 2 (2 * chainzUnitCostWei)).isSome = true := by decide
example : chainzMint { chainzInit with locked := 2 } 1 chainzUnitCostWei = none := by decide
example : chainzAcceptOwner chainzInit 0 = none := by decide
end LeanVerify
