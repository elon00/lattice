import LeanVerify.Correctness
namespace LeanVerify
def latticeInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (latticeMint latticeInit 2 (2 * latticeUnitCostWei)).isSome = true := by decide
example : latticeMint { latticeInit with locked := 2 } 1 latticeUnitCostWei = none := by decide
example : latticeAcceptOwner latticeInit 0 = none := by decide
end LeanVerify
