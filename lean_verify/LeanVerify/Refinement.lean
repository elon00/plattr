import LeanVerify.Correctness
namespace LeanVerify
def plattrInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (plattrMint plattrInit 2 (2 * plattrUnitCostWei)).isSome = true := by decide
example : plattrMint { plattrInit with locked := 2 } 1 plattrUnitCostWei = none := by decide
example : plattrAcceptOwner plattrInit 0 = none := by decide
end LeanVerify
